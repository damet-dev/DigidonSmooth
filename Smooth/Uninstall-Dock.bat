@echo off
setlocal DisableDelayedExpansion
set "SM_BAT=%~f0"
set "SM_CHECK="
if /i "%~1"=="--check" set "SM_CHECK=1"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$t=[IO.File]::ReadAllText($env:SM_BAT,[Text.Encoding]::UTF8); & ([scriptblock]::Create($t.Substring($t.LastIndexOf('# POWERSHELL START'))))"
set "rc=%errorlevel%"
if not defined SM_CHECK pause
exit /b %rc%
# POWERSHELL START
$ErrorActionPreference='Stop'
function KnownFile($p,$hash) {
    if (!(Test-Path -LiteralPath $p -PathType Leaf)) { return $false }
    $stream=[IO.File]::OpenRead($p)
    $algo=[Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($algo.ComputeHash($stream)).Replace('-','') -eq $hash) }
    finally { $stream.Dispose(); $algo.Dispose() }
}
function RunSmooth($arg) {
    $proc=Start-Process -FilePath $exe -ArgumentList $arg -WorkingDirectory $dir -Wait -PassThru
    if ($proc.ExitCode -ne 0) { throw "Smooth $arg завершился с кодом $($proc.ExitCode)." }
}
function CheckFolder($p) {
    if ((Test-Path -LiteralPath $p) -and ((Get-Item -LiteralPath $p -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Обнаружена ссылка на папку. Удаление остановлено: $p" }
}
try {
    if ($env:SMOOTH_HOME) { throw 'Используется нестандартная папка SMOOTH_HOME. Данные не изменены.' }
    $sha='8A40BB943F89858D5DAF16C94F1031F93B2A44D3570002E9AE25F4165BEAF847'
    $desktop=Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) 'Smooth'
    $beside=Split-Path -LiteralPath $env:SM_BAT
    $dir=$desktop
    if (KnownFile (Join-Path $beside 'Smooth-RU.exe') $sha) { $dir=$beside }
    $exe=Join-Path $dir 'Smooth-RU.exe'
    $data=Join-Path $env:LOCALAPPDATA 'Smooth'
    $installed=Join-Path $env:LOCALAPPDATA 'Programs\Smooth\smooth.exe'
    $lnk=Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Smooth.lnk'
    CheckFolder $dir
    CheckFolder $data
    CheckFolder (Split-Path -LiteralPath $installed)
    if (!(KnownFile $exe $sha)) { throw 'Не найдена нужная сборка Smooth-RU.exe. Поместите BAT рядом с EXE из версии с доком.' }
    if ((Test-Path -LiteralPath $installed) -and !(KnownFile $installed $sha)) { throw "Найдена другая установленная версия. Сначала удалите её отдельно: $installed" }
    $extras=@{
        'Smooth-source.zip'='24C551B9965510E84B54ED41F4EF8893A0170C6CFF79EE8CA4C7437F1FDA5489'
        'Bar.png'='7AFE05F84F7346DFE204400CC343AE278A63AF4FDD2304B53955DE9ED9FF3E45'
    }
    $hadData=Test-Path -LiteralPath $data -PathType Container
    Write-Host "Smooth: $exe"
    Write-Host "Данные: $data"
    Write-Host 'При полном удалении будут потеряны настройки, заметки, задачи, история буфера обмена и экранного времени.'
    if ($env:SM_CHECK) { Write-Host 'Проверка пройдена. Изменений нет.'; exit 0 }
    if (!$hadData) { throw 'Нет папки данных для проверки результата штатного удаления. EXE сохранён.' }
    Write-Host 'Для полного удаления подтвердите оба запроса Smooth. Если оставить данные, переносной EXE тоже останется.'
    RunSmooth '--uninstall'
    if (Test-Path -LiteralPath $data) { Write-Host 'Данные остались. Удаление отменено, выполнено частично или данные сохранены по выбору пользователя. EXE не удалён.'; exit 2 }
    $reg='HKCU:\Software\Microsoft\Windows\CurrentVersion'
    foreach ($key in @('Run','Explorer\StartupApproved\Run')) {
        $path=Join-Path $reg $key
        if ((Test-Path -LiteralPath $path) -and ((Get-Item -LiteralPath $path).GetValueNames() -contains 'Smooth')) { throw "Осталась запись автозапуска: $key" }
    }
    foreach ($p in @($installed,$lnk,(Join-Path $reg 'Uninstall\Smooth'))) {
        if (Test-Path -LiteralPath $p) { throw "Не удалось удалить: $p" }
    }
    if (!(KnownFile $exe $sha)) { throw 'EXE изменился во время удаления.' }
    Remove-Item -LiteralPath $exe -Force
    Write-Host 'Smooth и его локальные данные удалены.'
    $files=@(foreach($n in $extras.Keys) { $p=Join-Path $dir $n; if (KnownFile $p $extras[$n]) { $p } })
    if ($files.Count) {
        $files | ForEach-Object { Write-Host $_ }
        if ((Read-Host 'Удалить и эти файлы сборки? Введите ДА или нажмите Enter, чтобы оставить') -eq 'ДА') {
            foreach ($p in $files) { if (KnownFile $p $extras[[IO.Path]::GetFileName($p)]) { Remove-Item -LiteralPath $p -Force } }
        }
    }
    if (($dir -eq $desktop) -and !(Get-ChildItem -LiteralPath $dir -Force)) { [IO.Directory]::Delete($dir,$false) }
    Write-Host 'Готово. После закрытия окна сам BAT можно удалить.'
    exit 0
} catch { Write-Host $_.Exception.Message -ForegroundColor Red; exit 1 }

