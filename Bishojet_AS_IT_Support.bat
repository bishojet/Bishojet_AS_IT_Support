@echo off
setlocal
title All-in-One IT Support ^& AgamirSomoy Enterprise Toolkit v6.0  ^|  Bishojet IT
color 0B

:: ============================================================================
:: Auto-Elevation: Request Administrator privileges if not already elevated
:: ============================================================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  Requesting Administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -WorkingDirectory '%~dp0'" 2>nul
    if %errorlevel% neq 0 (
        color 0C
        echo.
        echo  [ERROR] Please right-click and choose Run as administrator.
        echo.
        pause
    )
    exit /B
)

cd /d "%~dp0"

mode con: cols=90 lines=42 >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.Windows.Forms; $q=[char]34; $sig='[DllImport('+$q+'user32.dll'+$q+')] public static extern bool SetWindowPos(IntPtr h, IntPtr z, int x, int y, int cx, int cy, uint f); [DllImport('+$q+'kernel32.dll'+$q+')] public static extern IntPtr GetConsoleWindow();'; Add-Type -MemberDefinition $sig -Name WPos -Namespace WinAPI; $hw=[WinAPI.WPos]::GetConsoleWindow(); if ($hw -ne [IntPtr]::Zero) { $s=[System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea; $x=[int](($s.Width - 840)/2); if ($x -lt 0) { $x=0 }; $y=[int](($s.Height - ($s.Height * 0.75))/2); if ($y -lt 0) { $y=0 }; [WinAPI.WPos]::SetWindowPos($hw, [IntPtr]::Zero, $x, $y, 0, 0, 1) }" >nul 2>&1

:: ============================================================================
:: MAIN MENU
:: ============================================================================
:MAIN_MENU
cls
color 0B
echo.
echo  ======================================================================================
echo     ALL-IN-ONE IT SUPPORT ^& AGAMIRSOMOY ENTERPRISE TOOLKIT  ^|  Win 10 / 11  v6.0
echo  ======================================================================================
echo    Prepared by  : Bishojet Chandra Nath  ^|  Executive IT
echo    Organization : Agamir Somoy IT Department  ^|  Central Server: agamirsomoy.local
echo  ======================================================================================
echo.
echo    [1]  System Information and Hardware Diagnostics
echo    [2]  Windows Repair and System File Health  (SFC, DISM, CHKDSK)
echo    [3]  Network Diagnostics, Troubleshooter and Full Reset
echo    [4]  Disk Cleanup, Deep Uninstaller and Maintenance Utilities
echo    [5]  User Accounts, Passwords and Security Controls
echo    [6]  Essential Windows Administrative Consoles  (.MSC)
echo    [7]  One-Click Software and IT Tools Installer  (via Winget)
echo    [8]  Windows and Office Licensing, Activation and Restore
echo    [9]  Advanced IT Power Tools, Debloat and System Tweaks
echo    [10] One-Click Quick Fixes  (Explorer, Spooler, WU Reset, Audio)
echo    [11] Printer and Peripheral Management Center
echo    [12] Remote Support, AnyDesk and Remote Management
echo    [13] Backup, Sync and System Recovery Utilities
echo    [14] AgamirSomoy Net Enterprise Central Hub ^& Workstation Onboarding
echo.
echo    [0]  Exit Toolkit
echo.
echo  ======================================================================================
set "main_choice="
set /p main_choice="  Select an option [0-14]: "

if "%main_choice%"=="14" goto MENU_AGAMIRSOMOY
if "%main_choice%"=="13" goto MENU_BACKUP
if "%main_choice%"=="12" goto MENU_REMOTE
if "%main_choice%"=="11" goto MENU_PRINTER
if "%main_choice%"=="10" goto MENU_QUICKFIX
if "%main_choice%"=="1"  goto MENU_SYSINFO
if "%main_choice%"=="2"  goto MENU_REPAIR
if "%main_choice%"=="3"  goto MENU_NETWORK
if "%main_choice%"=="4"  goto MENU_CLEANUP
if "%main_choice%"=="5"  goto MENU_SECURITY
if "%main_choice%"=="6"  goto MENU_CONSOLES
if "%main_choice%"=="7"  goto MENU_INSTALLER
if "%main_choice%"=="8"  goto MENU_RESTORE
if "%main_choice%"=="9"  goto MENU_DEBLOAT
if "%main_choice%"=="0"  goto EXIT_TOOLKIT

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MAIN_MENU


:: ============================================================================
:: [1] SYSTEM INFORMATION AND HARDWARE DIAGNOSTICS
:: ============================================================================
:MENU_SYSINFO
cls
color 0A
echo.
echo  ======================================================================================
echo                      [1]  SYSTEM INFORMATION AND DIAGNOSTICS
echo  ======================================================================================
echo.
echo    [1]  Fast System Summary  (OS, CPU, RAM, GPU, Hostname)
echo    [2]  Retrieve PC Serial Number / Service Tag  (Dell, HP, Lenovo)
echo    [3]  Check Detailed RAM Slots and Memory Module Information
echo    [4]  Launch Detailed System Information  (msinfo32)
echo    [5]  Launch DirectX Diagnostic Tool  (dxdiag)
echo    [6]  Generate Laptop Battery Health Report  (powercfg)
echo    [7]  View System Boot Time and Current Uptime
echo    [8]  Check Physical Disk Drives Health  (S.M.A.R.T. status)
echo    [9]  Check Drive Space and Partitions
echo    [10] Export Full Computer Specs to Desktop  (specs.txt)
echo    [11] Backup / Export All Installed 3rd-Party Drivers to Folder
echo    [12] Real-Time CPU Temperature and Thermal Health Status
echo    [13] Event Log Error and Crash Report Viewer  (Last 48 Hours)
echo    [14] View Windows Startup Programs and Autorun Applications
echo    [15] Check BIOS / UEFI Firmware, Version and Motherboard Info
echo    [16] Detailed Graphics Card (GPU) and Display Information
echo    [17] View Running Windows Services  (Services Status)
echo    [18] List Installed Windows Updates and Hotfixes
echo    [19] Check Active Network Adapter Link Speed and Duplex
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "sys_opt="
set /p sys_opt="  Select an option [1-19 / B]: "

if /i "%sys_opt%"=="B" goto MAIN_MENU
if "%sys_opt%"=="19" goto NET_ADAPTER_SPEED
if "%sys_opt%"=="18" goto LIST_HOTFIXES
if "%sys_opt%"=="17" goto RUNNING_SERVICES
if "%sys_opt%"=="16" goto DETAILED_GPU_INFO
if "%sys_opt%"=="15" goto BIOS_UEFI_INFO
if "%sys_opt%"=="14" goto VIEW_STARTUP_PROGS
if "%sys_opt%"=="13" goto VIEW_EVENT_ERRORS
if "%sys_opt%"=="12" goto CPU_TEMP_INFO
if "%sys_opt%"=="11" goto EXPORT_DRIVERS
if "%sys_opt%"=="10" goto EXPORT_SPECS
if "%sys_opt%"=="9"  goto DRIVE_SPACE
if "%sys_opt%"=="8"  goto DISK_HEALTH
if "%sys_opt%"=="7"  goto UPTIME_INFO
if "%sys_opt%"=="6"  goto BATTERY_REPORT
if "%sys_opt%"=="5"  goto LAUNCH_DXDIAG
if "%sys_opt%"=="4"  goto LAUNCH_MSINFO
if "%sys_opt%"=="3"  goto RAM_SLOT_INFO
if "%sys_opt%"=="2"  goto GET_SERIAL_NUM
if "%sys_opt%"=="1"  goto FAST_SYSINFO

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_SYSINFO

:FAST_SYSINFO
cls
echo  ======================================================================================
echo   FAST SYSTEM SUMMARY
echo  ======================================================================================
echo   Hostname     : %COMPUTERNAME%
echo   Current User : %USERDOMAIN%\%USERNAME%
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Write-Host '  OS Name      :' ((Get-CimInstance Win32_OperatingSystem).Caption); Write-Host '  OS Version   :' ((Get-CimInstance Win32_OperatingSystem).Version); Write-Host '  Architecture :' ((Get-CimInstance Win32_OperatingSystem).OSArchitecture); Write-Host '  Processor    :' ((Get-CimInstance Win32_Processor).Name); Write-Host '  Total RAM(GB):' ([math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,2)); Write-Host '  Motherboard  :' ((Get-CimInstance Win32_BaseBoard).Manufacturer + ' ' + (Get-CimInstance Win32_BaseBoard).Product); Write-Host '  GPU          :' (((Get-CimInstance Win32_VideoController).Name) -join ', ')"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:LAUNCH_MSINFO
start msinfo32
goto MENU_SYSINFO

:LAUNCH_DXDIAG
start dxdiag
goto MENU_SYSINFO

:BATTERY_REPORT
cls
echo  Generating Battery Health Report...
powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery_report.html"
if %errorlevel% equ 0 (
    echo  [+] Report saved to Desktop: battery_report.html
    start "" "%USERPROFILE%\Desktop\battery_report.html"
) else (
    echo  [-] Could not generate report (desktop PC may not have a battery).
)
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:UPTIME_INFO
cls
echo  ======================================================================================
echo   SYSTEM UPTIME AND BOOT INFORMATION
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$os = Get-CimInstance Win32_OperatingSystem; $up = (Get-Date) - $os.LastBootUpTime; Write-Host ('  Last Boot  : ' + $os.LastBootUpTime); Write-Host ('  Uptime     : ' + $up.Days + ' days, ' + $up.Hours + ' hours, ' + $up.Minutes + ' minutes')"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:DISK_HEALTH
cls
echo  ======================================================================================
echo   PHYSICAL DISK HEALTH STATUS  (S.M.A.R.T.)
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PhysicalDisk | Select-Object DeviceId, FriendlyName, MediaType, OperationalStatus, HealthStatus | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:DRIVE_SPACE
cls
echo  ======================================================================================
echo   DRIVE PARTITIONS AND FREE SPACE
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{N='Total_GB';E={[math]::Round(($_.Used+$_.Free)/1GB,2)}}, @{N='Free_GB';E={[math]::Round($_.Free/1GB,2)}}, @{N='Free_Pct';E={[math]::Round(($_.Free/($_.Used+$_.Free))*100,1)}} | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:EXPORT_SPECS
cls
echo  Exporting full system specification report to Desktop...
set SPEC_FILE=%USERPROFILE%\Desktop\%COMPUTERNAME%_System_Specs.txt
(
    echo ======================================================================================
    echo  SYSTEM SPECIFICATION REPORT
    echo  Computer  : %COMPUTERNAME%
    echo  Date/Time : %DATE% %TIME%
    echo  Generated by Bishojet IT Support Toolkit v4.0 - Agamir Somoy IT Department
    echo ======================================================================================
    systeminfo
) > "%SPEC_FILE%" 2>&1
echo  [+] Specs saved to: %SPEC_FILE%
start notepad "%SPEC_FILE%"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO


:: ============================================================================
:: [2] WINDOWS REPAIR AND SYSTEM FILE HEALTH
:: ============================================================================
:GET_SERIAL_NUM
cls
echo  ======================================================================================
echo   PC SERIAL NUMBER / SERVICE TAG INFORMATION
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$b = Get-CimInstance Win32_BIOS; $cs = Get-CimInstance Win32_ComputerSystem; $bb = Get-CimInstance Win32_BaseBoard; Write-Host ('  Manufacturer  : ' + $cs.Manufacturer) -ForegroundColor Cyan; Write-Host ('  Model Name    : ' + $cs.Model) -ForegroundColor Cyan; Write-Host ('  Serial Number : ' + $b.SerialNumber) -ForegroundColor Yellow; Write-Host ('  Motherboard   : ' + $bb.Product + ' (S/N: ' + $bb.SerialNumber + ')') -ForegroundColor Cyan; if ($b.SerialNumber) { Set-Clipboard -Value $b.SerialNumber; Write-Host ''; Write-Host '  [+] Serial Number copied to clipboard!' -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:RAM_SLOT_INFO
cls
echo  ======================================================================================
echo   RAM SLOTS AND MEMORY MODULE DIAGNOSTICS
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$cs = Get-CimInstance Win32_ComputerSystem; $tot = [math]::Round($cs.TotalPhysicalMemory/1GB, 2); Write-Host ('  Total Installed RAM : ' + $tot + ' GB') -ForegroundColor Yellow; Write-Host ''; $m = Get-CimInstance Win32_PhysicalMemory; $slot = 1; foreach ($dimm in $m) { $sz = [math]::Round($dimm.Capacity/1GB, 2); $spd = $dimm.Speed; $mfg = $dimm.Manufacturer; $pn = $dimm.PartNumber; $loc = $dimm.DeviceLocator; Write-Host ('  Slot [' + $slot + '] (' + $loc + '): ' + $sz + ' GB | ' + $spd + ' MHz | ' + $mfg + ' | Part: ' + $pn) -ForegroundColor Cyan; $slot++ }; $slotsTotal = (Get-CimInstance Win32_PhysicalMemoryArray).MemoryDevices; Write-Host ''; Write-Host ('  Total Motherboard RAM Slots : ' + $slotsTotal) -ForegroundColor White; Write-Host ('  Used Slots: ' + $m.Count + '  |  Empty Slots: ' + ($slotsTotal - $m.Count)) -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:EXPORT_DRIVERS
cls
echo  ======================================================================================
echo   EXPORT ALL INSTALLED THIRD-PARTY DRIVERS
echo  ======================================================================================
echo.
echo   This backs up all OEM hardware drivers (Network, Audio, Display, etc.)
echo   to C:\Drivers_Backup for easy reinstallation after a fresh Windows install.
echo.
set "drv_dir=C:\Drivers_Backup"
if not exist "%drv_dir%" mkdir "%drv_dir%"
echo  Exporting drivers... This may take 1-3 minutes.
dism /online /export-driver /destination:"%drv_dir%"
if %errorlevel% equ 0 (
    echo.
    echo  [+] Drivers successfully backed up to: %drv_dir%
    start "" "%drv_dir%"
) else (
    echo.
    echo  [-] Error exporting drivers. Error code: %errorlevel%
)
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO


:CPU_TEMP_INFO
cls
echo  ======================================================================================
echo   REAL-TIME CPU TEMPERATURE AND THERMAL HEALTH STATUS
echo  ======================================================================================
echo.
echo  Querying ACPI thermal sensors and CPU load status...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$q=[char]34; $tz = Get-CimInstance -Namespace root/wmi -ClassName MSAcpi_ThermalZoneTemperature -ErrorAction SilentlyContinue; if ($tz) { foreach ($t in $tz) { $c = [math]::Round(($t.CurrentTemperature - 2732) / 10.0, 1); Write-Host ('  Thermal Zone ' + $t.InstanceName + ': ' + $c + ' °C') -ForegroundColor $(if($c -gt 75){'Red'}elseif($c -gt 60){'Yellow'}else{'Green'}) } } else { Write-Host '  ACPI Thermal Zone sensor direct read not exposed by motherboard BIOS.' -ForegroundColor Yellow; Write-Host '  Checking CPU Utilization and Clock Speed instead:' -ForegroundColor Gray }; $cpu = Get-CimInstance Win32_Processor; Write-Host ('  Processor   : ' + $cpu.Name); Write-Host ('  Current Load: ' + $cpu.LoadPercentage + '%') -ForegroundColor $(if($cpu.LoadPercentage -gt 80){'Red'}else{'Green'}); Write-Host ('  Clock Speed : ' + $cpu.CurrentClockSpeed + ' MHz / ' + $cpu.MaxClockSpeed + ' MHz Max')"
echo.
echo  [Tip] For continuous sensor logging, install HWiNFO64 from Menu [7].
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:VIEW_EVENT_ERRORS
cls
echo  ======================================================================================
echo   EVENT LOG ERROR AND CRASH REPORT VIEWER  (Last 48 Hours)
echo  ======================================================================================
echo.
echo  Querying System and Application Event Logs for Critical / Error entries...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$limit=(Get-Date).AddHours(-48); $events = Get-WinEvent -FilterHashtable @{LogName=@('System','Application'); Level=@(1,2); StartTime=$limit} -MaxEvents 25 -ErrorAction SilentlyContinue; if ($events) { Write-Host ('  Found ' + $events.Count + ' recent error/critical events (showing up to 25):') -ForegroundColor Yellow; Write-Host ''; foreach ($e in $events) { $msg = ($e.Message -replace '[\r\n]+',' '); if($msg.Length -gt 70){$msg=$msg.Substring(0,67)+'...'}; Write-Host ('  [' + $e.TimeCreated.ToString('MM-dd HH:mm') + '] ' + $e.ProviderName.PadRight(22).Substring(0,22) + ' : ' + $msg) -ForegroundColor $(if($e.Level -eq 1){'Red'}else{'Cyan'}) } } else { Write-Host '  [+] Clean! No Critical or Error events recorded in the last 48 hours.' -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:VIEW_STARTUP_PROGS
cls
echo  ======================================================================================
echo   WINDOWS STARTUP PROGRAMS AND AUTORUN APPLICATIONS
echo  ======================================================================================
echo.
echo  Scanning startup applications configured in Registry and Startup Folders...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$apps = Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue; if ($apps) { $apps | Select-Object Name, @{N='Command';E={if($_.Command.Length -gt 45){$_.Command.Substring(0,42)+'...'}else{$_.Command}}}, Location | Format-Table -AutoSize } else { Write-Host '  No startup programs reported via WMI.' -ForegroundColor Yellow }"
echo.
echo  [Tip] Use Task Manager (Menu [6], [6]) or Debloat (Menu [9], [18]) to manage.
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:BIOS_UEFI_INFO
cls
echo  ======================================================================================
echo   BIOS / UEFI FIRMWARE, VERSION AND MOTHERBOARD DETAILS
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$b = Get-CimInstance Win32_BIOS; $mb = Get-CimInstance Win32_BaseBoard; $cs = Get-CimInstance Win32_ComputerSystem; Write-Host '  --- MOTHERBOARD ---'; Write-Host ('  Manufacturer : ' + $mb.Manufacturer); Write-Host ('  Product Model: ' + $mb.Product); Write-Host ('  System Type  : ' + $cs.SystemType); Write-Host ''; Write-Host '  --- BIOS / UEFI FIRMWARE ---'; Write-Host ('  BIOS Vendor  : ' + $b.Manufacturer); Write-Host ('  BIOS Version : ' + $b.SMBIOSBIOSVersion); Write-Host ('  Release Date : ' + $b.ReleaseDate.ToString('yyyy-MM-dd')); $sb = 'Not Available'; try { $sb = (Confirm-SecureBootUEFI).ToString() } catch {}; Write-Host ('  Secure Boot  : ' + $sb) -ForegroundColor $(if($sb -eq 'True'){'Green'}else{'Yellow'})"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:DETAILED_GPU_INFO
cls
echo  ======================================================================================
echo   DETAILED GRAPHICS CARD (GPU) AND DISPLAY INFORMATION
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$gpus = Get-CimInstance Win32_VideoController; foreach ($g in $gpus) { Write-Host ('  GPU Device     : ' + $g.Name) -ForegroundColor Cyan; $vram = [math]::Round($g.AdapterRAM / 1GB, 2); if ($vram -lt 0.1) { $vram = [math]::Round($g.AdapterRAM / 1MB, 0).ToString() + ' MB' } else { $vram = $vram.ToString() + ' GB' }; Write-Host ('  VRAM Memory    : ' + $vram); Write-Host ('  Driver Version : ' + $g.DriverVersion); Write-Host ('  Driver Date    : ' + $g.DriverDate.ToString('yyyy-MM-dd')); Write-Host ('  Resolution     : ' + $g.CurrentHorizontalResolution + ' x ' + $g.CurrentVerticalResolution + ' @ ' + $g.CurrentRefreshRate + ' Hz'); Write-Host ('  Status         : ' + $g.Status); Write-Host '  ----------------------------------------------------------------' }"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:RUNNING_SERVICES
cls
echo  ======================================================================================
echo   RUNNING WINDOWS SERVICES  (Top Third-Party and System Services)
echo  ======================================================================================
echo.
echo  Displaying active running services:
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Service | Where-Object { $_.Status -eq 'Running' } | Select-Object -First 30 Name, DisplayName | Format-Table -AutoSize"
echo.
echo  [Tip] Open Full Services Console from Menu [6], [3] (services.msc).
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:LIST_HOTFIXES
cls
echo  ======================================================================================
echo   INSTALLED WINDOWS UPDATES AND HOTFIXES
echo  ======================================================================================
echo.
echo  Querying installed Windows update packages...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$hf = Get-HotFix -ErrorAction SilentlyContinue | Sort-Object InstalledOn -Descending; if ($hf) { $hf | Select-Object -First 25 HotFixID, Description, @{N='InstalledOn';E={if($_.InstalledOn){$_.InstalledOn.ToString('yyyy-MM-dd')}else{'N/A'}}} | Format-Table -AutoSize } else { Write-Host '  No hotfixes returned.' -ForegroundColor Yellow }"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO

:NET_ADAPTER_SPEED
cls
echo  ======================================================================================
echo   NETWORK ADAPTER LINK SPEED AND HARDWARE DUPLEX
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Select-Object Name, Status, LinkSpeed, InterfaceDescription | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_SYSINFO
:MENU_REPAIR
cls
color 0E
echo.
echo  ======================================================================================
echo                [2]  WINDOWS REPAIR AND SYSTEM FILE INTEGRITY
echo  ======================================================================================
echo.
echo    [1]  Run SFC Scan  (System File Checker: sfc /scannow)
echo    [2]  Run DISM CheckHealth  (Quick scan for corruption flag)
echo    [3]  Run DISM ScanHealth  (Deep scan for component store corruption)
echo    [4]  Run DISM RestoreHealth  (Repair image using Windows Update)
echo    [5]  Complete System Auto-Repair  (DISM RestoreHealth + SFC Scannow)
echo    [6]  Schedule Disk Check on next restart  (chkdsk C: /f /r)
echo    [7]  Cleanup WinSxS Component Store  (Free up superseded updates)
echo    [8]  Safe Mode Boot Menu  (Minimal, Networking, or Normal Reset)
echo    [9]  Launch Windows Memory Diagnostic  (mdsched.exe - RAM Test)
echo    [10] Microsoft Office Quick and Online Repair Tool
echo    [11] Check System Pending Reboot Status  (Registry Check)
echo    [12] Reset Windows Installer Service  (MSI Service Repair)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "rep_opt="
set /p rep_opt="  Select an option [1-12 / B]: "

if /i "%rep_opt%"=="B" goto MAIN_MENU
if "%rep_opt%"=="12" goto RESET_MSI_SERVICE
if "%rep_opt%"=="11" goto CHECK_PENDING_REBOOT
if "%rep_opt%"=="10" goto OFFICE_REPAIR
if "%rep_opt%"=="9"  goto RUN_MDSCHED
if "%rep_opt%"=="8"  goto SAFE_MODE_MENU
if "%rep_opt%"=="7"  goto RUN_WINSXS_CLEAN
if "%rep_opt%"=="6"  goto RUN_CHKDSK
if "%rep_opt%"=="5"  goto RUN_FULL_REPAIR
if "%rep_opt%"=="4"  goto RUN_DISM_RESTORE
if "%rep_opt%"=="3"  goto RUN_DISM_SCAN
if "%rep_opt%"=="2"  goto RUN_DISM_CHECK
if "%rep_opt%"=="1"  goto RUN_SFC

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_REPAIR

:RUN_SFC
cls
echo  Running System File Checker (sfc /scannow)... (may take 5-15 min)
echo.
sfc /scannow
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_DISM_CHECK
cls
echo  Running DISM CheckHealth...
dism /online /cleanup-image /checkhealth
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_DISM_SCAN
cls
echo  Running DISM ScanHealth...
dism /online /cleanup-image /scanhealth
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_DISM_RESTORE
cls
echo  Running DISM RestoreHealth... (Internet connection required)
dism /online /cleanup-image /restorehealth
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_FULL_REPAIR
cls
echo  ======================================================================================
echo   COMPLETE WINDOWS AUTO-REPAIR ROUTINE  (DISM + SFC)
echo  ======================================================================================
echo.
echo  [1/2] Executing DISM RestoreHealth...
dism /online /cleanup-image /restorehealth
echo.
echo  [2/2] Executing SFC Scannow...
sfc /scannow
echo.
echo  ======================================================================================
echo  Repair finished. Reboot the system if files were repaired.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_CHKDSK
cls
echo  Scheduling CHKDSK for Drive C: (/f /r)...
echo y | chkdsk C: /f /r
echo.
echo  [+] CHKDSK will scan and repair on the next system restart.
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RUN_WINSXS_CLEAN
cls
echo  Cleaning up WinSxS Component Store...
dism /online /cleanup-image /startcomponentcleanup /resetbase
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR


:: ============================================================================
:: [3] NETWORK DIAGNOSTICS AND FULL RESET
:: ============================================================================

:SAFE_MODE_MENU
cls
echo  ======================================================================================
echo   WINDOWS SAFE MODE CONFIGURATION MENU
echo  ======================================================================================
echo.
echo    [1] Set Boot to Minimal Safe Mode  (Safe Mode without Networking)
echo    [2] Set Boot to Safe Mode with Networking  (Safe Mode + LAN/Wi-Fi)
echo    [3] Reset Boot to Normal Windows  (Exit Safe Mode Loop)
echo    [B] Back to Windows Repair Menu
echo.
echo  ======================================================================================
set "sm_choice="
set /p sm_choice="  Select an option [1-3 / B]: "
if /i "%sm_choice%"=="B" goto MENU_REPAIR
if "%sm_choice%"=="1" (
    bcdedit /set {default} safeboot minimal
    echo.
    echo  [+] Configured for Minimal Safe Mode on next reboot.
)
if "%sm_choice%"=="2" (
    bcdedit /set {default} safeboot network
    echo.
    echo  [+] Configured for Safe Mode with Networking on next reboot.
)
if "%sm_choice%"=="3" (
    bcdedit /deletevalue {default} safeboot >nul 2>&1
    echo.
    echo  [+] Safe mode flags removed. Normal boot restored.
)
echo.
set "rb_ask="
set /p rb_ask="  Restart computer now? [Y/N]: "
if /i "%rb_ask%"=="Y" (
    echo  Restarting in 5 seconds...
    shutdown /r /t 5
)
goto MENU_REPAIR

:RUN_MDSCHED
cls
echo  ======================================================================================
echo   WINDOWS MEMORY DIAGNOSTIC TOOL  (RAM Test)
echo  ======================================================================================
echo.
echo  Launching Windows Memory Diagnostic (mdsched.exe)...
echo  A system prompt will ask whether to restart now or check on next boot.
echo.
start mdsched.exe
goto MENU_REPAIR

:OFFICE_REPAIR
cls
echo  ======================================================================================
echo   MICROSOFT OFFICE QUICK AND ONLINE REPAIR
echo  ======================================================================================
echo.
echo  Searching for Microsoft Office Click-to-Run installation...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c2r = 'C:\Program Files\Common Files\Microsoft Shared\ClickToRun\OfficeClickToRun.exe'; if (Test-Path $c2r) { Write-Host '  [+] Office ClickToRun detected. Launching repair dialog...' -ForegroundColor Green; Start-Process $c2r -ArgumentList 'scenario=Repair platform=x64 culture=en-us' } else { Write-Host '  ClickToRun executable not found at default path.' -ForegroundColor Yellow; Write-Host '  Opening Installed Apps / Programs control panel for manual repair...' -ForegroundColor Cyan; Start-Process 'appwiz.cpl' }"
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:CHECK_PENDING_REBOOT
cls
echo  ======================================================================================
echo   CHECK SYSTEM PENDING REBOOT STATUS
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$cbs = Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending'; $wu = Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired'; $pfr = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction SilentlyContinue).PendingFileRenameOperations; Write-Host '  --- REBOOT STATUS AUDIT ---'; Write-Host ('  Component-Based Servicing Pending: ' + $cbs) -ForegroundColor $(if($cbs){'Red'}else{'Green'}); Write-Host ('  Windows Update Reboot Required  : ' + $wu) -ForegroundColor $(if($wu){'Red'}else{'Green'}); Write-Host ('  Pending File Rename Operations   : ' + [bool]$pfr) -ForegroundColor $(if($pfr){'Yellow'}else{'Green'}); Write-Host ''; if ($cbs -or $wu -or $pfr) { Write-Host '  [!] A system restart IS PENDING. Changes require a reboot.' -ForegroundColor Yellow } else { Write-Host '  [+] No system reboot pending. System state is clean.' -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR

:RESET_MSI_SERVICE
cls
echo  ======================================================================================
echo   RESET WINDOWS INSTALLER SERVICE  (MSI Repair)
echo  ======================================================================================
echo.
echo  Stopping Windows Installer service...
net stop msiserver >nul 2>&1
echo  Unregistering Windows Installer engine...
msiexec /unregister >nul 2>&1
echo  Re-registering Windows Installer engine...
msiexec /regserver >nul 2>&1
echo  Starting Windows Installer service...
net start msiserver >nul 2>&1
echo.
echo  [+] Windows Installer (MSI) service successfully re-registered!
echo.
echo  ======================================================================================
pause
goto MENU_REPAIR
:MENU_NETWORK
cls
color 0B
echo.
echo  ======================================================================================
echo                       [3]  NETWORK DIAGNOSTICS AND REPAIR
echo  ======================================================================================
echo.
echo    [1]  Show Full IP Configuration  (ipconfig /all)
echo    [2]  Quick Ping Test  (Google 8.8.8.8 and Cloudflare 1.1.1.1)
echo    [3]  Continuous Ping  (8.8.8.8 -t)
echo    [4]  Flush DNS Resolver Cache  (ipconfig /flushdns)
echo    [5]  Release and Renew DHCP IP Lease
echo    [6]  Reset Winsock Catalog and TCP/IP Stack
echo    [7]  Complete Network Stack Overhaul  (Flush + Renew + Winsock + IP)
echo    [8]  Open Network Adapter Connections  (ncpa.cpl)
echo    [9]  View Active Listening Ports and Network Connections  (netstat)
echo    [10] View Saved Wi-Fi Profiles and Passwords
echo    [11] Reset Windows Firewall to Default Rules
echo    [12] Show Active MAC / Physical Network Addresses
echo    [13] 1-Click DNS Switch  (Google 8.8.8.8, Cloudflare 1.1.1.1, or DHCP)
echo    [14] Trace Route to IP / Hostname  (tracert)
echo    [15] Ping Custom IP Address or Domain
echo    [16] Test Specific TCP Port Connection  (e.g., 80, 443, 3389)
echo    [17] Toggle Wi-Fi Adapter  (Enable / Disable)
echo    [18] Toggle Ethernet (LAN) Adapter  (Enable / Disable)
echo    [19] View and Reset Windows Proxy Settings
echo    [20] View Active Network Shared Folders  (net share)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "net_opt="
set /p net_opt="  Select an option [1-20 / B]: "

if /i "%net_opt%"=="B"  goto MAIN_MENU
if "%net_opt%"=="20" goto NET_VIEW_SHARES
if "%net_opt%"=="19" goto NET_PROXY_CONFIG
if "%net_opt%"=="18" goto NET_TOGGLE_ETH
if "%net_opt%"=="17" goto NET_TOGGLE_WIFI
if "%net_opt%"=="16" goto NET_PORT_CHECK
if "%net_opt%"=="15" goto NET_CUSTOM_PING
if "%net_opt%"=="14" goto NET_TRACERT
if "%net_opt%"=="13" goto NET_SET_DNS
if "%net_opt%"=="12" goto NET_SHOW_MAC
if "%net_opt%"=="11" goto NET_FIREWALL_RESET
if "%net_opt%"=="10" goto NET_WIFI_PASS
if "%net_opt%"=="9"  goto NET_NETSTAT
if "%net_opt%"=="8"  goto NET_NCPA
if "%net_opt%"=="7"  goto NET_FULL_OVERHAUL
if "%net_opt%"=="6"  goto NET_WINSOCK_TCP
if "%net_opt%"=="5"  goto NET_REL_REN
if "%net_opt%"=="4"  goto NET_FLUSHDNS
if "%net_opt%"=="3"  goto NET_CONTPING
if "%net_opt%"=="2"  goto NET_PING
if "%net_opt%"=="1"  goto NET_IPCONFIG

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_NETWORK

:NET_IPCONFIG
cls
ipconfig /all
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_PING
cls
echo  Pinging Google DNS (8.8.8.8)...
ping 8.8.8.8 -n 4
echo.
echo  Pinging Cloudflare DNS (1.1.1.1)...
ping 1.1.1.1 -n 4
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_CONTPING
cls
echo  Press CTRL+C to stop continuous ping.
ping 8.8.8.8 -t
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_FLUSHDNS
cls
echo  Flushing DNS Resolver Cache...
ipconfig /flushdns
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_REL_REN
cls
echo  Releasing current DHCP IP...
ipconfig /release
echo.
echo  Renewing DHCP IP...
ipconfig /renew
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_WINSOCK_TCP
cls
echo  Resetting Winsock catalog...
netsh winsock reset
echo.
echo  Resetting TCP/IP stack...
netsh int ip reset
echo.
echo  [!] Restart your computer to apply network reset changes.
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_FULL_OVERHAUL
cls
echo  ======================================================================================
echo   COMPLETE NETWORK STACK OVERHAUL
echo  ======================================================================================
echo.
echo  [1/5] Flushing DNS Cache...
ipconfig /flushdns
echo.
echo  [2/5] Releasing IP Configuration...
ipconfig /release >nul 2>&1
echo.
echo  [3/5] Renewing IP Configuration...
ipconfig /renew >nul 2>&1
echo.
echo  [4/5] Resetting Winsock Catalog...
netsh winsock reset
echo.
echo  [5/5] Resetting TCP/IP Stack...
netsh int ip reset
echo.
echo  ======================================================================================
echo  [+] Network Overhaul done! A RESTART IS STRONGLY RECOMMENDED.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_NCPA
start ncpa.cpl
goto MENU_NETWORK

:NET_NETSTAT
cls
echo  Active Network Connections and Listening Ports:
netstat -ano | more
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_WIFI_PASS
cls
echo  ======================================================================================
echo   SAVED WI-FI PROFILES AND PASSWORDS
echo  ======================================================================================
powershell -NoProfile -ExecutionPolicy Bypass -Command "$profiles = (netsh wlan show profiles) | Select-String 'All User Profile\s*:\s*(.*)' | ForEach-Object { $_.Matches.Groups[1].Value.Trim() }; if ($profiles) { $profiles | ForEach-Object { $p = $_; $pass = (netsh wlan show profile ('name=' + $p) key=clear) | Select-String 'Key Content\s*:\s*(.*)' | ForEach-Object { $_.Matches.Groups[1].Value.Trim() }; if (-not $pass) { $pass = '(Open / No Password)' }; [PSCustomObject]@{ 'SSID' = $p; 'Password' = $pass } } | Format-Table -AutoSize } else { Write-Host '  No saved Wi-Fi profiles found.' -ForegroundColor Yellow }"
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_FIREWALL_RESET
cls
echo  Resetting Windows Defender Firewall to default policies...
netsh advfirewall reset
echo  [+] Windows Firewall has been reset to defaults.
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK


:: ============================================================================
:: [4] DISK CLEANUP, DEEP UNINSTALLER AND MAINTENANCE
:: ============================================================================
:NET_SHOW_MAC
cls
echo  ======================================================================================
echo   PHYSICAL (MAC) NETWORK ADAPTER ADDRESSES
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.Status -ne 'Disabled' } | Select-Object Name, InterfaceDescription, Status, LinkSpeed, MacAddress | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_SET_DNS
cls
echo  ======================================================================================
echo   1-CLICK DNS CONFIGURATION  (Fast Public DNS / DHCP)
echo  ======================================================================================
echo.
echo    [1]  Set Google Public DNS      (8.8.8.8 / 8.8.4.4)
echo    [2]  Set Cloudflare 1.1.1.1     (1.1.1.1 / 1.0.0.1)
echo    [3]  Revert to Automatic DNS    (DHCP Default)
echo.
echo    [B]  Back to Network Menu
echo  ======================================================================================
set "dns_choice="
set /p dns_choice="  Select DNS option [1-3 / B]: "
if /i "%dns_choice%"=="B" goto MENU_NETWORK
if "%dns_choice%"=="1" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ServerAddresses ('8.8.8.8','8.8.4.4'); Write-Host ('  [+] Set Google DNS on: ' + $_.Name) -ForegroundColor Green }"
)
if "%dns_choice%"=="2" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ServerAddresses ('1.1.1.1','1.0.0.1'); Write-Host ('  [+] Set Cloudflare DNS on: ' + $_.Name) -ForegroundColor Green }"
)
if "%dns_choice%"=="3" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ResetServerAddresses; Write-Host ('  [+] Reset to DHCP DNS on: ' + $_.Name) -ForegroundColor Green }"
)
ipconfig /flushdns >nul 2>&1
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK


:NET_TRACERT
cls
echo  ======================================================================================
echo   TRACE ROUTE TO IP ADDRESS OR DOMAIN  (tracert)
echo  ======================================================================================
echo.
set "tr_target="
set /p tr_target="  Enter destination domain/IP [Default: google.com]: "
if "%tr_target%"=="" set "tr_target=google.com"
echo.
echo  Tracing route to %tr_target% (Max 15 hops)...
echo.
tracert -d -h 15 %tr_target%
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_CUSTOM_PING
cls
echo  ======================================================================================
echo   PING CUSTOM IP ADDRESS OR DOMAIN
echo  ======================================================================================
echo.
set "png_target="
set /p png_target="  Enter destination domain/IP: "
if "%png_target%"=="" goto MENU_NETWORK
echo.
echo  Pinging %png_target% (4 packets)...
echo.
ping %png_target% -n 4
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_PORT_CHECK
cls
echo  ======================================================================================
echo   TEST SPECIFIC TCP PORT CONNECTION
echo  ======================================================================================
echo.
echo   Common Ports: 80 (HTTP) ^| 443 (HTTPS) ^| 3389 (RDP) ^| 445 (SMB) ^| 22 (SSH)
echo.
set "chk_host="
set /p chk_host="  Enter target hostname or IP: "
if "%chk_host%"=="" goto MENU_NETWORK
set "chk_port="
set /p chk_port="  Enter port number: "
if "%chk_port%"=="" goto MENU_NETWORK
echo.
echo  Testing TCP port %chk_port% on %chk_host%...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$res = Test-NetConnection -ComputerName '%chk_host%' -Port %chk_port% -WarningAction SilentlyContinue; if ($res.TcpTestSucceeded) { Write-Host ('  [+] SUCCESS: Port ' + '%chk_port%' + ' on ' + '%chk_host%' + ' is OPEN!') -ForegroundColor Green } else { Write-Host ('  [-] FAILED: Port ' + '%chk_port%' + ' on ' + '%chk_host%' + ' is CLOSED or Filtered.') -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_TOGGLE_WIFI
cls
echo  ======================================================================================
echo   TOGGLE WI-FI ADAPTER  (Enable / Disable)
echo  ======================================================================================
echo.
echo    [1] Enable Wi-Fi Adapter
echo    [2] Disable Wi-Fi Adapter
echo    [B] Back to Network Menu
echo.
echo  ======================================================================================
set "wf_act="
set /p wf_act="  Select option [1-2 / B]: "
if /i "%wf_act%"=="B" goto MENU_NETWORK
if "%wf_act%"=="1" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.InterfaceDescription -match 'Wireless|Wi-Fi|802\.11' -or $_.Name -match 'Wi-Fi' } | Enable-NetAdapter -Confirm:$false; Write-Host '  [+] Wi-Fi adapter enabled.' -ForegroundColor Green"
)
if "%wf_act%"=="2" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.InterfaceDescription -match 'Wireless|Wi-Fi|802\.11' -or $_.Name -match 'Wi-Fi' } | Disable-NetAdapter -Confirm:$false; Write-Host '  [-] Wi-Fi adapter disabled.' -ForegroundColor Yellow"
)
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_TOGGLE_ETH
cls
echo  ======================================================================================
echo   TOGGLE ETHERNET (LAN) ADAPTER  (Enable / Disable)
echo  ======================================================================================
echo.
echo    [1] Enable Ethernet Adapter
echo    [2] Disable Ethernet Adapter
echo    [B] Back to Network Menu
echo.
echo  ======================================================================================
set "eth_act="
set /p eth_act="  Select option [1-2 / B]: "
if /i "%eth_act%"=="B" goto MENU_NETWORK
if "%eth_act%"=="1" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.InterfaceDescription -notmatch 'Wireless|Wi-Fi|802\.11|Virtual' -and $_.Name -match 'Ethernet|LAN' } | Enable-NetAdapter -Confirm:$false; Write-Host '  [+] Ethernet adapter enabled.' -ForegroundColor Green"
)
if "%eth_act%"=="2" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.InterfaceDescription -notmatch 'Wireless|Wi-Fi|802\.11|Virtual' -and $_.Name -match 'Ethernet|LAN' } | Disable-NetAdapter -Confirm:$false; Write-Host '  [-] Ethernet adapter disabled.' -ForegroundColor Yellow"
)
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK

:NET_PROXY_CONFIG
cls
echo  ======================================================================================
echo   WINDOWS PROXY SETTINGS CONFIGURATION
echo  ======================================================================================
echo.
echo  --- CURRENT PROXY SETTINGS ---
netsh winhttp show proxy
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings'; Write-Host ('  User Proxy Enabled : ' + [bool]($p.ProxyEnable)); if($p.ProxyServer){Write-Host ('  User Proxy Server  : ' + $p.ProxyServer)}"
echo.
echo    [1] Reset and Disable All System and WinHTTP Proxies (Direct Connection)
echo    [2] Open Windows Network Proxy Settings GUI
echo    [B] Back to Network Menu
echo.
echo  ======================================================================================
set "prx_opt="
set /p prx_opt="  Select option [1-2 / B]: "
if /i "%prx_opt%"=="B" goto MENU_NETWORK
if "%prx_opt%"=="1" (
    netsh winhttp reset proxy >nul 2>&1
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyEnable /t REG_DWORD /d 0 /f >nul 2>&1
    echo.
    echo  [+] System proxy settings reset! Direct connection restored.
    pause
)
if "%prx_opt%"=="2" (
    start ms-settings:network-proxy
)
goto MENU_NETWORK

:NET_VIEW_SHARES
cls
echo  ======================================================================================
echo   ACTIVE NETWORK SHARED FOLDERS AND SMB EXPORTS
echo  ======================================================================================
echo.
net share
echo.
echo  ======================================================================================
pause
goto MENU_NETWORK
:MENU_CLEANUP
cls
color 0D
echo.
echo  ======================================================================================
echo          [4]  DISK CLEANUP, DEEP UNINSTALLER AND MAINTENANCE
echo  ======================================================================================
echo.
echo    --- DISK CLEANUP AND SYSTEM CACHE ---
echo    [1]  Clean All Temporary Files  (User Temp, Windows Temp, Prefetch)
echo    [2]  Launch Windows Disk Cleanup Wizard  (cleanmgr.exe)
echo    [3]  Clear Windows Update Download Cache  (SoftwareDistribution)
echo    [4]  Clear and Purge Print Spooler Queue
echo    [5]  Restart Windows Explorer Process
echo    [6]  Rebuild Icon and Thumbnail Cache
echo    [7]  Enable High Performance Power Scheme
echo.
echo    --- DEEP UNINSTALLER  (Revo Uninstaller-Style - Built-in) ---
echo    [8]  Deep Uninstall Any Application  (App + Registry + AppData + Shortcuts)
echo    [9]  Complete Adobe Products Deep Cleaner  (All Adobe junk purged)
echo.
echo    --- ADVANCED CLEANERS AND DISK TOOLS ---
echo    [10] Install Display Driver Uninstaller  (DDU - GPU Driver Purge)
echo    [11] Scan and Report Orphaned AppData / ProgramData Folders
echo    [12] Clean All Web Browser Caches  (Chrome, Microsoft Edge, Firefox)
echo    [13] Find Large Files on Drive C:  (Files larger than 100 MB)
echo    [14] Completely Remove Microsoft Teams and OneDrive Residuals
echo    [15] Complete Java Runtime (JRE/JDK) Deep Cleaner
echo    [16] Comprehensive Disk Space and Free Storage Report
echo    [17] Empty Windows Recycle Bin on All Physical Drives
echo    [18] Scan for Duplicate Files in a Specified Folder
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "cln_opt="
set /p cln_opt="  Select an option [1-18 / B]: "

if /i "%cln_opt%"=="B"  goto MAIN_MENU
if "%cln_opt%"=="18" goto SCAN_DUPLICATES
if "%cln_opt%"=="17" goto EMPTY_RECYCLE_BIN
if "%cln_opt%"=="16" goto DISK_SPACE_REPORT
if "%cln_opt%"=="15" goto CLEAN_JAVA_RUNTIME
if "%cln_opt%"=="14" goto REMOVE_TEAMS_ONEDRIVE
if "%cln_opt%"=="13" goto FIND_LARGE_FILES
if "%cln_opt%"=="12" goto CLEAN_BROWSER_CACHE
if "%cln_opt%"=="11" goto CLEAN_ORPHAN_APP
if "%cln_opt%"=="10" goto LAUNCH_DDU
if "%cln_opt%"=="9"  goto DEEP_ADOBE_CLEANER
if "%cln_opt%"=="8"  goto DEEP_UNINSTALLER
if "%cln_opt%"=="7"  goto SET_HIGH_PERF
if "%cln_opt%"=="6"  goto REBUILD_ICON_CACHE
if "%cln_opt%"=="5"  goto RESTART_EXPLORER
if "%cln_opt%"=="4"  goto CLEAN_SPOOLER
if "%cln_opt%"=="3"  goto CLEAN_WU_CACHE
if "%cln_opt%"=="2"  goto LAUNCH_CLEANMGR
if "%cln_opt%"=="1"  goto CLEAN_TEMP

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_CLEANUP

:CLEAN_TEMP
cls
echo  ======================================================================================
echo   CLEANING TEMPORARY FILES
echo  ======================================================================================
echo.
echo  [1/3] Deleting User Temp Files (%temp%)...
del /s /f /q "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*") do rmdir "%%p" /s /q >nul 2>&1
echo  [2/3] Deleting Windows Temp Files (C:\Windows\Temp)...
del /s /f /q "%systemroot%\Temp\*.*" >nul 2>&1
for /d %%p in ("%systemroot%\Temp\*") do rmdir "%%p" /s /q >nul 2>&1
echo  [3/3] Deleting Prefetch Files (C:\Windows\Prefetch)...
del /s /f /q "%systemroot%\Prefetch\*.*" >nul 2>&1
echo.
echo  [+] Temporary files purge finished!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:LAUNCH_CLEANMGR
start cleanmgr.exe
goto MENU_CLEANUP

:CLEAN_WU_CACHE
cls
echo  ======================================================================================
echo   CLEARING WINDOWS UPDATE DOWNLOAD CACHE
echo  ======================================================================================
echo.
echo  Stopping Windows Update, BITS and Cryptographic services...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
net stop cryptSvc >nul 2>&1
echo  Purging SoftwareDistribution Download cache...
del /s /f /q "%systemroot%\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%p in ("%systemroot%\SoftwareDistribution\Download\*") do rmdir "%%p" /s /q >nul 2>&1
echo  Restarting services...
net start cryptSvc >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
echo  [+] Windows Update download cache successfully purged!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:CLEAN_SPOOLER
cls
echo  Stopping Print Spooler service...
net stop spooler >nul 2>&1
echo  Purging printer spooler files...
del /q /f /s "%systemroot%\System32\Spool\Printers\*.*" >nul 2>&1
echo  Starting Print Spooler service...
net start spooler >nul 2>&1
echo.
echo  [+] Print Spooler reset and restarted!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:RESTART_EXPLORER
cls
echo  Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 >nul
start explorer.exe
echo  [+] Windows Explorer restarted!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:REBUILD_ICON_CACHE
cls
echo  Rebuilding Icon and Thumbnail Cache...
taskkill /f /im explorer.exe >nul 2>&1
del /f /q "%userprofile%\AppData\Local\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
del /f /q "%userprofile%\AppData\Local\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1
start explorer.exe
echo  [+] Icon and thumbnail cache rebuilt!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:SET_HIGH_PERF
cls
echo  Activating High Performance Power Plan...
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
if %errorlevel% neq 0 (
    echo  Attempting Ultimate Performance plan...
    powercfg /duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
)
echo  [+] Power plan switched to High Performance!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP


:: ============================================================================
:: [4-8] DEEP UNINSTALLER  (Revo Uninstaller-Style, No Extra Software)
:: ============================================================================
:DEEP_UNINSTALLER
cls
color 0D
echo  ======================================================================================
echo   DEEP UNINSTALLER  ^|  Complete Application Removal  (Revo Uninstaller-Style)
echo  ======================================================================================
echo.
echo   Step 1 - List all installed applications
echo   Step 2 - Run the application's own uninstaller
echo   Step 3 - Scan and remove leftover Registry keys  (HKLM + HKCU)
echo   Step 4 - Scan and remove leftover files  (AppData, ProgramData, Program Files)
echo   Step 5 - Remove leftover Start Menu and Desktop shortcuts
echo.
echo  ======================================================================================
echo   INSTALLED APPLICATIONS:
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$apps = @(); $paths = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'); foreach ($path in $paths) { try { $apps += Get-ItemProperty $path -EA SilentlyContinue | Where-Object { $_.DisplayName -and $_.UninstallString } } catch {} }; $apps = $apps | Sort-Object DisplayName -Unique; $i = 1; foreach ($a in $apps) { Write-Host ('   [' + $i + ']  ' + $a.DisplayName + '  ' + $a.DisplayVersion) -ForegroundColor Cyan; $i++ }; Write-Host ''; Write-Host ('   Total: ' + $apps.Count + ' applications installed') -ForegroundColor White" | more
echo.
echo  ======================================================================================
set "DU_APP="
set /p DU_APP="  Enter EXACT application name to deep uninstall (or B to go back): "
if /i "%DU_APP%"=="B"   goto MENU_CLEANUP
if "%DU_APP%"==""       goto MENU_CLEANUP

echo.
echo  ======================================================================================
echo   STEP 1  ^|  Running official uninstaller for: %DU_APP%
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$n = '%DU_APP%'; $found = $null; foreach ($p in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*')) { $r = Get-ItemProperty $p -EA SilentlyContinue | Where-Object { $_.DisplayName -like ('*' + $n + '*') } | Select-Object -First 1; if ($r) { $found = $r; break } }; if (-not $found) { Write-Host '  [-] Not found in registry. Proceeding to leftover scan anyway.' -ForegroundColor Yellow; exit } ; Write-Host ('  [+] Found: ' + $found.DisplayName + ' v' + $found.DisplayVersion) -ForegroundColor Green; $u = $found.UninstallString; Write-Host ('  [*] Uninstaller: ' + $u) -ForegroundColor Yellow; try { if ($u -match 'msiexec') { $g = ($u -replace '.*(\{[^}]+\}).*','$1'); Start-Process msiexec -ArgumentList ('/x ' + $g + ' /qb') -Wait } elseif ($u -match '\"(.+?)\"(.*)') { Start-Process -FilePath $Matches[1] -Args $Matches[2] -Wait } else { Start-Process -FilePath $u -Wait }; Write-Host '  [+] Uninstaller completed.' -ForegroundColor Green } catch { Write-Host ('  [!] Uninstaller error: ' + $_) -ForegroundColor Red }"

echo.
echo  ======================================================================================
echo   STEP 2  ^|  Scanning Registry for leftover keys...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$n = '%DU_APP%'; $roots = @('HKLM:\SOFTWARE','HKLM:\SOFTWARE\WOW6432Node','HKCU:\SOFTWARE','HKLM:\SYSTEM\CurrentControlSet\Services'); $cnt = 0; foreach ($r in $roots) { try { Get-ChildItem $r -EA SilentlyContinue | Where-Object { $_.PSChildName -like ('*' + $n + '*') } | ForEach-Object { Write-Host ('  DEL -> ' + $_.PSPath) -ForegroundColor Red; try { Remove-Item $_.PSPath -Recurse -Force -EA Stop; Write-Host '       [OK] Removed' -ForegroundColor Green; $cnt++ } catch { Write-Host ('       [!] ' + $_.Exception.Message) -ForegroundColor DarkYellow } } } catch {} }; if ($cnt -eq 0) { Write-Host '  [+] No leftover registry keys found.' -ForegroundColor Green } else { Write-Host ('  Summary: ' + $cnt + ' registry key(s) removed.') -ForegroundColor Cyan }"

echo.
echo  ======================================================================================
echo   STEP 3  ^|  Scanning and removing leftover FILES and FOLDERS...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$n = '%DU_APP%'; $dirs = @($env:APPDATA,$env:LOCALAPPDATA,$env:ProgramData,[Environment]::GetFolderPath('ProgramFiles'),[Environment]::GetFolderPath('ProgramFilesX86'),($env:LOCALAPPDATA+'\Programs')); $ok=0;$sk=0; foreach ($d in $dirs) { if (-not (Test-Path $d)) {continue}; Get-ChildItem $d -EA SilentlyContinue | Where-Object { $_.Name -like ('*' + $n + '*') } | ForEach-Object { Write-Host ('  DEL -> '+$_.FullName) -ForegroundColor Red; try { Remove-Item $_.FullName -Recurse -Force -EA Stop; Write-Host '       [OK] Removed' -ForegroundColor Green; $ok++ } catch { Write-Host '       [!] Locked or in-use' -ForegroundColor DarkYellow; $sk++ } } }; Write-Host ('  Summary: '+$ok+' removed, '+$sk+' skipped (locked).') -ForegroundColor Cyan"

echo.
echo  ======================================================================================
echo   STEP 4  ^|  Removing leftover SHORTCUTS...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$n = '%DU_APP%'; $dirs = @([Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('CommonDesktopDirectory'),[Environment]::GetFolderPath('Programs'),[Environment]::GetFolderPath('CommonPrograms')); $cnt=0; foreach ($d in $dirs) { if (Test-Path $d) { Get-ChildItem $d -Recurse -Include '*.lnk','*.url' -EA SilentlyContinue | Where-Object { $_.BaseName -like ('*' + $n + '*') } | ForEach-Object { Write-Host ('  DEL -> '+$_.FullName) -ForegroundColor Red; try { Remove-Item $_.FullName -Force -EA Stop; Write-Host '       [OK]' -ForegroundColor Green; $cnt++ } catch {} } } }; if ($cnt -eq 0) { Write-Host '  [+] No leftover shortcuts found.' -ForegroundColor Green } else { Write-Host ('  [+] '+$cnt+' shortcut(s) removed.') -ForegroundColor Green }"

echo.
echo  ======================================================================================
echo   [COMPLETE]  Deep Uninstall of "%DU_APP%" Finished!
echo   Recommendation: Reboot the system to apply all changes.
echo  ======================================================================================
pause
goto MENU_CLEANUP


:: ============================================================================
:: [4-9] ADOBE PRODUCTS DEEP CLEANER  (Built-in, No Download)
:: ============================================================================
:DEEP_ADOBE_CLEANER
cls
color 0D
echo  ======================================================================================
echo   ADOBE PRODUCTS DEEP CLEANER  ^|  Complete Adobe Removal  (Built-in Tool)
echo  ======================================================================================
echo.
echo   Scope of removal:
echo     - Adobe Acrobat / Reader  (all versions)
echo     - Adobe Creative Cloud and CC Apps
echo     - Adobe AIR runtime
echo     - Adobe Flash Player  (all browsers)
echo     - Adobe Shockwave Player
echo.
echo   This tool will:
echo     [1] Kill all running Adobe processes
echo     [2] Stop and delete Adobe Windows services
echo     [3] Run each Adobe product's own uninstaller silently
echo     [4] Remove all Adobe files and folders  (ProgramFiles, AppData, ProgramData)
echo     [5] Remove all Adobe registry keys  (HKLM + HKCU)
echo     [6] Remove all Adobe shortcuts  (Desktop + Start Menu)
echo     [7] Clean Adobe temp and cached data
echo.
echo  ======================================================================================
echo  [!] WARNING: This PERMANENTLY removes ALL Adobe software from this PC.
echo  ======================================================================================
echo.
set "adobe_confirm="
set /p adobe_confirm="  Type YES to proceed with complete Adobe removal, or B to cancel: "
if /i "%adobe_confirm%"=="B"   goto MENU_CLEANUP
if /i "%adobe_confirm%"=="NO"  goto MENU_CLEANUP
if /i "%adobe_confirm%"=="N"   goto MENU_CLEANUP
if /i "%adobe_confirm%" neq "YES" (
    echo.
    echo  [!] Cancelled. You must type YES to confirm.
    timeout /t 3 >nul
    goto MENU_CLEANUP
)

echo.
echo  ======================================================================================
echo   STEP 1  ^|  Killing all running Adobe processes...
echo  ======================================================================================
for %%P in (Acrobat.exe AcroRd32.exe AdobeARM.exe AdobeUpdater.exe AdobeIPCBroker.exe AcroBroker.exe AdobeCEF.exe AdobeGCClient.exe AdobeNotificationClient.exe AdobeUpdateService.exe AGMService.exe AGSService.exe armsvc.exe AdobeCollabSync.exe) do (
    taskkill /f /im "%%P" >nul 2>&1
)
echo  [+] Adobe processes terminated.

echo.
echo  ======================================================================================
echo   STEP 2  ^|  Stopping and removing Adobe services...
echo  ======================================================================================
for %%S in (AdobeARMservice AdobeUpdateService AdobeFlashPlayerUpdateSvc AGMService AGSService "Adobe Acrobat Update Service" AdobeGCInvoker-1.0) do (
    net stop "%%S" >nul 2>&1
    sc delete "%%S" >nul 2>&1
)
echo  [+] Adobe services stopped and removed.

echo.
echo  ======================================================================================
echo   STEP 3  ^|  Running Adobe product uninstallers...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$rp = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'); $found=@(); foreach($p in $rp){try{$found+=Get-ItemProperty $p -EA SilentlyContinue|Where-Object{$_.DisplayName -like '*Adobe*' -and $_.UninstallString}}catch{}}; $found=$found|Sort-Object DisplayName -Unique; if($found.Count -eq 0){Write-Host '  [*] No Adobe products found via registry.' -ForegroundColor Cyan}else{foreach($a in $found){Write-Host ('  [*] Uninstalling: '+$a.DisplayName) -ForegroundColor Yellow; $u=$a.UninstallString; try{if($u -match 'msiexec'){$g=($u -replace '.*(\{[^}]+\}).*','$1');Start-Process msiexec -ArgumentList ('/x ' + $g + ' /qn /norestart') -Wait -EA SilentlyContinue}else{if($u -match '\"(.+?)\"(.*)'){Start-Process -FilePath $Matches[1] -Args ($Matches[2]+' --silent') -Wait -EA SilentlyContinue}else{Start-Process -FilePath $u -Args '--silent' -Wait -EA SilentlyContinue}};Write-Host '       [OK] Done' -ForegroundColor Green}catch{Write-Host '       [!] Error (continuing)' -ForegroundColor DarkYellow}}}"

echo.
echo  ======================================================================================
echo   STEP 4  ^|  Removing Adobe FILES and FOLDERS...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dirs=@($env:APPDATA+'\Adobe',$env:LOCALAPPDATA+'\Adobe',$env:ProgramData+'\Adobe',$env:LOCALAPPDATA+'\Temp\Adobe',$env:TEMP+'\Adobe','C:\Program Files\Adobe','C:\Program Files (x86)\Adobe','C:\Program Files\Common Files\Adobe','C:\Program Files (x86)\Common Files\Adobe',$env:LOCALAPPDATA+'\Programs\Adobe'); $ok=0;$sk=0; foreach($d in $dirs){if(Test-Path $d){Write-Host ('  DEL -> '+$d) -ForegroundColor Red; try{Remove-Item $d -Recurse -Force -EA Stop;Write-Host '       [OK] Removed' -ForegroundColor Green;$ok++}catch{Write-Host '       [!] Partially removed (some files locked)' -ForegroundColor DarkYellow;$sk++}}}; Write-Host ('  Summary: '+$ok+' fully removed, '+$sk+' partially.') -ForegroundColor Cyan"

echo.
echo  ======================================================================================
echo   STEP 5  ^|  Removing Adobe REGISTRY KEYS...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$roots=@('HKLM:\SOFTWARE\Adobe','HKLM:\SOFTWARE\WOW6432Node\Adobe','HKCU:\SOFTWARE\Adobe','HKLM:\SOFTWARE\Policies\Adobe','HKCU:\SOFTWARE\Policies\Adobe'); $cnt=0; foreach($r in $roots){if(Test-Path $r){Write-Host ('  DEL -> '+$r) -ForegroundColor Red; try{Remove-Item $r -Recurse -Force -EA Stop;Write-Host '       [OK]' -ForegroundColor Green;$cnt++}catch{Write-Host '       [!] Partial' -ForegroundColor DarkYellow}}}; $uninst=@('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'); foreach($r in $uninst){if(Test-Path $r){Get-ChildItem $r -EA SilentlyContinue|ForEach-Object{$v=Get-ItemProperty $_.PSPath -EA SilentlyContinue; if($v.DisplayName -like '*Adobe*'){Write-Host ('  DEL -> '+$_.PSPath) -ForegroundColor Red; try{Remove-Item $_.PSPath -Recurse -Force -EA Stop;Write-Host '       [OK]' -ForegroundColor Green;$cnt++}catch{}}}}}; Write-Host ('  Total registry keys removed: '+$cnt) -ForegroundColor Cyan"

echo.
echo  ======================================================================================
echo   STEP 6  ^|  Removing Adobe SHORTCUTS...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dirs=@([Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('CommonDesktopDirectory'),[Environment]::GetFolderPath('Programs'),[Environment]::GetFolderPath('CommonPrograms'),$env:ProgramData+'\Microsoft\Windows\Start Menu\Programs'); $cnt=0; foreach($d in $dirs){if(Test-Path $d){Get-ChildItem $d -Recurse -Include '*.lnk','*.url' -EA SilentlyContinue|Where-Object{$_.BaseName -like '*Adobe*' -or $_.BaseName -like '*Acrobat*' -or $_.BaseName -like '*Reader*'}|ForEach-Object{Write-Host ('  DEL -> '+$_.FullName) -ForegroundColor Red; try{Remove-Item $_.FullName -Force -EA Stop;Write-Host '       [OK]' -ForegroundColor Green;$cnt++}catch{}}}}; if($cnt -eq 0){Write-Host '  [+] No Adobe shortcuts found.' -ForegroundColor Green}else{Write-Host ('  [+] '+$cnt+' shortcut(s) removed.') -ForegroundColor Green}"

echo.
echo  ======================================================================================
echo   STEP 7  ^|  Cleaning Adobe temporary and cache files...
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dirs=@($env:LOCALAPPDATA+'\Temp',$env:TEMP,$env:WINDIR+'\Temp'); $cnt=0; foreach($d in $dirs){if(Test-Path $d){Get-ChildItem $d -EA SilentlyContinue|Where-Object{$_.Name -like '*Adobe*' -or $_.Name -like '*Acrobat*'}|ForEach-Object{try{Remove-Item $_.FullName -Recurse -Force -EA SilentlyContinue;$cnt++}catch{}}}}; Write-Host ('  [+] '+$cnt+' Adobe temp item(s) cleaned.') -ForegroundColor Green"

echo.
echo  ======================================================================================
echo   [COMPLETE]  Adobe Deep Clean Finished!
echo.
echo   All Adobe products, files, folders, registry keys, services and
echo   shortcuts have been removed from this system.
echo.
echo   ACTION REQUIRED: RESTART the computer to finalize all changes.
echo  ======================================================================================
pause
goto MENU_CLEANUP


:: ============================================================================
:: [4-10] DISPLAY DRIVER UNINSTALLER
:: ============================================================================
:LAUNCH_DDU
cls
echo  ======================================================================================
echo   DISPLAY DRIVER UNINSTALLER (DDU)  ^|  Complete GPU Driver Purge
echo  ======================================================================================
echo.
echo  Installing Display Driver Uninstaller via Winget...
winget install --id Wagnardsoft.DisplayDriverUninstaller --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (
    echo.
    echo  [+] DDU installed successfully!
    echo.
    echo  [!] IMPORTANT: Boot into Safe Mode before running DDU for best results.
    echo      DDU removes ALL GPU drivers (NVIDIA / AMD / Intel) completely.
    echo      After DDU, install fresh drivers from:
    echo        NVIDIA : https://www.nvidia.com/drivers
    echo        AMD    : https://www.amd.com/en/support
    echo        Intel  : https://www.intel.com/content/www/us/en/support/detect.html
) else (
    echo.
    echo  [-] Could not install via Winget.
    echo      Download manually: https://www.wagnardsoft.com
    start https://www.wagnardsoft.com
)
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP


:: ============================================================================
:: [4-11] ORPHAN FOLDER SCANNER
:: ============================================================================
:CLEAN_ORPHAN_APP
cls
echo  ======================================================================================
echo   ORPHANED APPDATA AND PROGRAMDATA FOLDER SCANNER
echo  ======================================================================================
echo.
echo  Scanning for folders belonging to applications no longer installed...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ins=@(); foreach($p in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*')){try{$ins+=(Get-ItemProperty $p -EA SilentlyContinue|Where-Object{$_.DisplayName}|Select-Object -ExpandProperty DisplayName)}catch{}}; $scanDirs=@($env:APPDATA,$env:LOCALAPPDATA,$env:ProgramData); $orph=@(); foreach($dir in $scanDirs){if(-not(Test-Path $dir)){continue}; Get-ChildItem $dir -Directory -EA SilentlyContinue|ForEach-Object{$f=$_; $m=$false; foreach($a in $ins){$s=($a -split ' ')[0]; if($f.Name -like ('*' + $s + '*') -or $s -like ('*' + $f.Name + '*')){$m=$true;break}}; if(-not $m){$orph+=$f}}}; if($orph.Count -gt 0){Write-Host ('  Found '+$orph.Count+' potentially orphaned folder(s):') -ForegroundColor Yellow; Write-Host ''; $orph|Select-Object -First 40 FullName|Format-Table -AutoSize; Write-Host '  These MAY be safe to delete. Review each before removing.' -ForegroundColor Cyan}else{Write-Host '  [+] No obvious orphaned folders detected.' -ForegroundColor Green}"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:CLEAN_BROWSER_CACHE
cls
echo  ======================================================================================
echo   CLEAN WEB BROWSER CACHES  (Chrome, Edge, Firefox)
echo  ======================================================================================
echo.
echo  Closing browser processes to release locked cache files...
taskkill /f /im chrome.exe >nul 2>&1
taskkill /f /im msedge.exe >nul 2>&1
taskkill /f /im firefox.exe >nul 2>&1
echo.
echo  Purging Google Chrome cache...
if exist "%LocalAppData%\Google\Chrome\User Data\Default\Cache" (
    rd /s /q "%LocalAppData%\Google\Chrome\User Data\Default\Cache" >nul 2>&1
    del /q /f /s "%LocalAppData%\Google\Chrome\User Data\Default\Code Cache\*.*" >nul 2>&1
    echo  [+] Google Chrome cache cleared.
) else (
    echo  [-] Google Chrome cache not found.
)
echo.
echo  Purging Microsoft Edge cache...
if exist "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache" (
    rd /s /q "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache" >nul 2>&1
    del /q /f /s "%LocalAppData%\Microsoft\Edge\User Data\Default\Code Cache\*.*" >nul 2>&1
    echo  [+] Microsoft Edge cache cleared.
) else (
    echo  [-] Microsoft Edge cache not found.
)
echo.
echo  Purging Mozilla Firefox cache...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$fx = Join-Path $env:LOCALAPPDATA 'Mozilla\Firefox\Profiles'; if (Test-Path $fx) { Get-ChildItem $fx -Directory | ForEach-Object { $c = Join-Path $_.FullName 'cache2'; if (Test-Path $c) { Remove-Item $c -Recurse -Force -ErrorAction SilentlyContinue; Write-Host ('  [+] Firefox profile cache cleared: ' + $_.Name) -ForegroundColor Green } } } else { Write-Host '  [-] Mozilla Firefox cache not found.' }"
echo.
echo  [+] Web browser cache cleanup finished!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:FIND_LARGE_FILES
cls
echo  ======================================================================================
echo   FIND LARGE FILES ON SYSTEM DRIVE  (^> 100 MB)
echo  ======================================================================================
echo.
echo  Scanning common user directories for large files (Top 20 displayed)...
echo  This may take 1-2 minutes. Please wait...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$scanPaths = @($env:USERPROFILE, $env:ProgramData, 'C:\Windows\Temp'); $files = @(); foreach ($p in $scanPaths) { if (Test-Path $p) { $files += Get-ChildItem -Path $p -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 100MB } } }; if ($files) { $files | Sort-Object Length -Descending | Select-Object -First 20 @{N='Size (MB)';E={[math]::Round($_.Length / 1MB, 1)}}, @{N='FilePath';E={if($_.FullName.Length -gt 68){'...'+$_.FullName.Substring($_.FullName.Length-65)}else{$_.FullName}}} | Format-Table -AutoSize } else { Write-Host '  No files larger than 100 MB found in user folders.' -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:REMOVE_TEAMS_ONEDRIVE
cls
echo  ======================================================================================
echo   REMOVE MICROSOFT TEAMS AND ONEDRIVE RESIDUALS
echo  ======================================================================================
echo.
echo  Stopping background processes...
taskkill /f /im OneDrive.exe >nul 2>&1
taskkill /f /im Teams.exe >nul 2>&1
taskkill /f /im ms-teams.exe >nul 2>&1
echo.
echo  Uninstalling Personal Teams AppX packages...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage *Teams* | Remove-AppxPackage -ErrorAction SilentlyContinue; Write-Host '  [+] Teams package removed.' -ForegroundColor Green"
echo.
echo  Removing OneDrive startup autorun keys...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDrive" /f >nul 2>&1
reg delete "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" /v "OneDrive" /f >nul 2>&1
echo.
echo  Cleaning Teams local AppData cache...
if exist "%AppData%\Microsoft\Teams" rd /s /q "%AppData%\Microsoft\Teams" >nul 2>&1
if exist "%LocalAppData%\Microsoft\Teams" rd /s /q "%LocalAppData%\Microsoft\Teams" >nul 2>&1
echo  [+] Teams and OneDrive residual caches cleaned!
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:CLEAN_JAVA_RUNTIME
cls
echo  ======================================================================================
echo   COMPLETE JAVA RUNTIME (JRE / JDK) DEEP CLEANER
echo  ======================================================================================
echo.
echo  Scanning and removing Java installations and environment variables...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$javaDirs = @('C:\Program Files\Java', 'C:\Program Files (x86)\Java', 'C:\ProgramData\Oracle\Java'); foreach ($d in $javaDirs) { if (Test-Path $d) { Write-Host ('  Removing Java folder: ' + $d) -ForegroundColor Yellow; Remove-Item $d -Recurse -Force -ErrorAction SilentlyContinue } }; Remove-Item -Path 'HKLM:\SOFTWARE\JavaSoft' -Recurse -Force -ErrorAction SilentlyContinue; Remove-Item -Path 'HKLM:\SOFTWARE\WOW6432Node\JavaSoft' -Recurse -Force -ErrorAction SilentlyContinue; [System.Environment]::SetEnvironmentVariable('JAVA_HOME', $null, 'Machine'); [System.Environment]::SetEnvironmentVariable('JAVA_HOME', $null, 'User'); Write-Host '  [+] Java folders, registry entries and JAVA_HOME cleared!' -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:DISK_SPACE_REPORT
cls
echo  ======================================================================================
echo   COMPREHENSIVE DISK SPACE AND STORAGE CAPACITY REPORT
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object { $total = [math]::Round($_.Size / 1GB, 2); $free = [math]::Round($_.FreeSpace / 1GB, 2); $used = [math]::Round(($_.Size - $_.FreeSpace) / 1GB, 2); $pct = [math]::Round(($used / $total) * 100, 1); Write-Host ('  Drive ' + $_.DeviceID + ' [' + $_.VolumeName + ']') -ForegroundColor Cyan; Write-Host ('    Total Capacity : ' + $total + ' GB'); Write-Host ('    Used Space     : ' + $used + ' GB (' + $pct + '%)') -ForegroundColor $(if($pct -gt 90){'Red'}elseif($pct -gt 75){'Yellow'}else{'Green'}); Write-Host ('    Free Space     : ' + $free + ' GB'); Write-Host '' }"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:EMPTY_RECYCLE_BIN
cls
echo  ======================================================================================
echo   EMPTY RECYCLE BIN ON ALL DRIVES
echo  ======================================================================================
echo.
echo  Emptying Recycle Bin across all drives...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue; Write-Host '  [+] Recycle Bin has been completely emptied on all connected drives!' -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP

:SCAN_DUPLICATES
cls
echo  ======================================================================================
echo   SCAN FOR DUPLICATE FILES IN A FOLDER
echo  ======================================================================================
echo.
set "dup_folder="
set /p dup_folder="  Enter folder path to scan [e.g. C:\Users\%USERNAME%\Downloads]: "
if "%dup_folder%"=="" goto MENU_CLEANUP
if not exist "%dup_folder%" (
    echo  [-] Specified folder does not exist.
    timeout /t 2 >nul
    goto MENU_CLEANUP
)
echo.
echo  Scanning for duplicate files by size and MD5 hash...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dir = '%dup_folder%'; $groups = Get-ChildItem -Path $dir -File -Recurse -ErrorAction SilentlyContinue | Group-Object Length | Where-Object { $_.Count -gt 1 }; if ($groups) { $dups = @(); foreach ($g in $groups) { $hashes = $g.Group | Get-FileHash -Algorithm MD5 | Group-Object Hash | Where-Object { $_.Count -gt 1 }; foreach ($h in $hashes) { $dups += $h.Group } }; if ($dups) { Write-Host ('  Found ' + $dups.Count + ' duplicate files:') -ForegroundColor Yellow; $dups | Select-Object Hash, Path | Format-Table -AutoSize } else { Write-Host '  [+] No duplicate file hashes found.' -ForegroundColor Green } } else { Write-Host '  [+] No files with identical size found in this directory.' -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_CLEANUP


:: ============================================================================
:: [5] USER ACCOUNTS AND SECURITY
:: ============================================================================
:MENU_SECURITY
cls
color 0C
echo.
echo  ======================================================================================
echo                       [5]  USER ACCOUNTS AND SECURITY
echo  ======================================================================================
echo.
echo    [1]  Open Local Users and Groups  (lusrmgr.msc)
echo    [2]  Enable Built-in Administrator Account
echo    [3]  Disable Built-in Administrator Account
echo    [4]  Reset or Change a User Account Password
echo    [5]  List All Local User Accounts
echo    [6]  Check BitLocker Drive Encryption Status
echo    [7]  Launch Windows Security / Defender Center
echo    [8]  Run Quick Windows Defender Virus Scan
echo    [9]  Enable Remote Desktop (RDP) with Firewall Rule
echo    [10] Disable Remote Desktop (RDP)
echo    [11] Disable Windows Fast Startup  (Fix Sleep, BSOD and Ghost Issues)
echo    [12] Create New Local User Account  (Standard or Administrator)
echo    [13] Delete an Existing Local User Account
echo    [14] Update Windows Defender Virus Signatures
echo    [15] Run Full In-Depth Windows Defender System Scan
echo    [16] Enable BitLocker Encryption on Specific Drive
echo    [17] Launch Windows Credential Manager  (Saved Passwords)
echo    [18] View Active User and Remote RDP Sessions  (query session)
echo    [19] View Local Groups and Administrators Membership
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "sec_opt="
set /p sec_opt="  Select an option [1-19 / B]: "

if /i "%sec_opt%"=="B" goto MAIN_MENU
if "%sec_opt%"=="19" goto SEC_VIEW_GROUPS
if "%sec_opt%"=="18" goto SEC_VIEW_SESSIONS
if "%sec_opt%"=="17" goto SEC_CRED_MANAGER
if "%sec_opt%"=="16" goto SEC_ENABLE_BITLOCKER
if "%sec_opt%"=="15" goto SEC_DEFENDER_FULLSCAN
if "%sec_opt%"=="14" goto SEC_DEFENDER_UPDATE
if "%sec_opt%"=="13" goto SEC_DELETE_USER
if "%sec_opt%"=="12" goto SEC_CREATE_USER
if "%sec_opt%"=="11" goto SEC_DISABLE_FASTBOOT
if "%sec_opt%"=="10" goto SEC_DISABLE_RDP
if "%sec_opt%"=="9"  goto SEC_ENABLE_RDP
if "%sec_opt%"=="8"  goto SEC_DEFENDER_SCAN
if "%sec_opt%"=="7"  goto SEC_WIN_DEFENDER
if "%sec_opt%"=="6"  goto SEC_BITLOCKER
if "%sec_opt%"=="5"  goto SEC_LIST_USERS
if "%sec_opt%"=="4"  goto SEC_CHANGE_PASS
if "%sec_opt%"=="3"  goto SEC_DISABLE_ADMIN
if "%sec_opt%"=="2"  goto SEC_ENABLE_ADMIN
if "%sec_opt%"=="1"  goto SEC_LUSRMGR

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_SECURITY

:SEC_LUSRMGR
start lusrmgr.msc
goto MENU_SECURITY

:SEC_ENABLE_ADMIN
cls
net user Administrator /active:yes
echo.
echo  [+] Built-in Administrator account has been ENABLED.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DISABLE_ADMIN
cls
net user Administrator /active:no
echo.
echo  [+] Built-in Administrator account has been DISABLED.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_CHANGE_PASS
cls
net user
echo.
set "target_user="
set /p target_user="  Enter the username to change password: "
if "%target_user%"=="" goto MENU_SECURITY
net user "%target_user%" *
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_LIST_USERS
cls
echo  Local User Accounts:
echo.
net user
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_BITLOCKER
cls
echo  Checking BitLocker status for all drives...
echo.
manage-bde -status
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_WIN_DEFENDER
start windowsdefender:
goto MENU_SECURITY

:SEC_DEFENDER_SCAN
cls
echo  Running Windows Defender Quick Scan...
echo.
if exist "%ProgramFiles%\Windows Defender\MpCmdRun.exe" (
    "%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 1
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-MpScan -ScanType QuickScan"
)
echo.
echo  [+] Defender scan completed.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY


:: ============================================================================
:: [6] ESSENTIAL ADMINISTRATIVE MSC CONSOLES
:: ============================================================================
:SEC_ENABLE_RDP
cls
echo  ======================================================================================
echo   ENABLE REMOTE DESKTOP (RDP)
echo  ======================================================================================
echo.
echo  Enabling Remote Desktop Protocol (RDP)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v UserAuthentication /t REG_DWORD /d 1 /f >nul 2>&1
netsh advfirewall firewall set rule group="remote desktop" new enable=Yes >nul 2>&1
echo  [+] Remote Desktop (RDP) has been ENABLED and allowed through Windows Firewall.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DISABLE_RDP
cls
echo  ======================================================================================
echo   DISABLE REMOTE DESKTOP (RDP)
echo  ======================================================================================
echo.
echo  Disabling Remote Desktop Protocol (RDP)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 1 /f >nul 2>&1
netsh advfirewall firewall set rule group="remote desktop" new enable=No >nul 2>&1
echo  [+] Remote Desktop (RDP) has been DISABLED.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DISABLE_FASTBOOT
cls
echo  ======================================================================================
echo   DISABLE WINDOWS FAST STARTUP
echo  ======================================================================================
echo.
echo  Disabling Fast Startup...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Fast Startup is now DISABLED.
echo      Windows will now perform full clean shutdowns and kernel reboots.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY


:SEC_CREATE_USER
cls
echo  ======================================================================================
echo   CREATE NEW LOCAL USER ACCOUNT
echo  ======================================================================================
echo.
set "new_u="
set /p new_u="  Enter new username: "
if "%new_u%"=="" goto MENU_SECURITY
set "new_p="
set /p new_p="  Enter password for %new_u%: "
if "%new_p%"=="" goto MENU_SECURITY
echo.
echo    [1] Standard User Account
echo    [2] Administrator Account
echo.
set "new_role="
set /p new_role="  Select role [1-2]: "
net user "%new_u%" "%new_p%" /add
if %errorlevel% equ 0 (
    if "%new_role%"=="2" (
        net localgroup Administrators "%new_u%" /add >nul 2>&1
        echo  [+] User '%new_u%' created and added to Administrators group!
    ) else (
        echo  [+] Standard User '%new_u%' created successfully!
    )
) else (
    echo  [-] Error creating user account.
)
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DELETE_USER
cls
echo  ======================================================================================
echo   DELETE LOCAL USER ACCOUNT
echo  ======================================================================================
echo.
echo  Current Local Users:
net user
echo.
set "del_u="
set /p del_u="  Enter username to DELETE: "
if "%del_u%"=="" goto MENU_SECURITY
echo.
echo  [WARNING] Are you sure you want to permanently delete user '%del_u%'?
set "del_cf="
set /p del_cf="  Type YES to confirm: "
if /i "%del_cf%"=="YES" (
    net user "%del_u%" /delete
    if %errorlevel% equ 0 (
        echo.
        echo  [+] User '%del_u%' deleted successfully!
    ) else (
        echo.
        echo  [-] Failed to delete user '%del_u%'.
    )
) else (
    echo  Deletion cancelled.
)
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DEFENDER_UPDATE
cls
echo  ======================================================================================
echo   UPDATE WINDOWS DEFENDER VIRUS SIGNATURES
echo  ======================================================================================
echo.
echo  Downloading latest virus definitions from Microsoft Security Portal...
echo.
"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -SignatureUpdate
echo.
echo  [+] Defender signatures updated!
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_DEFENDER_FULLSCAN
cls
echo  ======================================================================================
echo   RUN FULL IN-DEPTH WINDOWS DEFENDER SYSTEM SCAN
echo  ======================================================================================
echo.
echo  Starting Full System Antivirus Scan... (This may take significant time)
echo.
"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 2
echo.
echo  [+] Full Scan finished!
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_ENABLE_BITLOCKER
cls
echo  ======================================================================================
echo   ENABLE BITLOCKER DRIVE ENCRYPTION
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-BitLockerVolume | Select-Object MountPoint, VolumeStatus, EncryptionMethod, ProtectionStatus | Format-Table -AutoSize"
echo.
set "bl_drv="
set /p bl_drv="  Enter drive letter to encrypt [e.g. D:]: "
if "%bl_drv%"=="" goto MENU_SECURITY
echo.
echo  Opening BitLocker setup wizard for drive %bl_drv%...
start control.exe /name Microsoft.BitLockerDriveEncryption
goto MENU_SECURITY

:SEC_CRED_MANAGER
cls
echo  Launching Windows Credential Manager...
start control keymgr.dll
goto MENU_SECURITY

:SEC_VIEW_SESSIONS
cls
echo  ======================================================================================
echo   ACTIVE USER AND REMOTE RDP SESSIONS
echo  ======================================================================================
echo.
echo  --- QUERY SESSION (Terminal Sessions) ---
query session
echo.
echo  --- LOGGED-ON USERS (quser) ---
quser 2>nul
if %errorlevel% neq 0 echo  No active interactive users returned.
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY

:SEC_VIEW_GROUPS
cls
echo  ======================================================================================
echo   LOCAL USER GROUPS AND ADMINISTRATORS MEMBERSHIP
echo  ======================================================================================
echo.
echo  --- MEMBERS OF ADMINISTRATORS GROUP ---
net localgroup Administrators
echo.
echo  --- ALL LOCAL GROUPS ON THIS PC ---
net localgroup
echo.
echo  ======================================================================================
pause
goto MENU_SECURITY
:MENU_CONSOLES
cls
color 09
echo.
echo  ======================================================================================
echo               [6]  ESSENTIAL WINDOWS ADMINISTRATIVE CONSOLES  (.MSC)
echo  ======================================================================================
echo.
echo    [1]  Device Manager             (devmgmt.msc)
echo    [2]  Disk Management            (diskmgmt.msc)
echo    [3]  Services Console           (services.msc)
echo    [4]  Event Viewer               (eventvwr.msc)
echo    [5]  Registry Editor            (regedit.exe)
echo    [6]  Task Manager               (taskmgr.exe)
echo    [7]  Local Group Policy Editor  (gpedit.msc)
echo    [8]  Programs and Features      (appwiz.cpl)
echo    [9]  Advanced System Properties (sysdm.cpl)
echo    [10] Computer Management        (compmgmt.msc)
echo    [11] Resource Monitor           (resmon.exe)
echo    [12] Classic Devices and Printers  (control printers)
echo    [13] Print Management Console   (printmanagement.msc)
echo    [14] Windows Firewall Advanced  (wf.msc)
echo    [15] Windows Certificate Manager(certmgr.msc)
echo    [16] Shared Folders Console     (fsmgmt.msc)
echo    [17] Performance Monitor        (perfmon.msc)
echo    [18] Hyper-V Manager Console    (virtmgmt.msc)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "con_opt="
set /p con_opt="  Select console to launch [1-18 / B]: "

if /i "%con_opt%"=="B"  goto MAIN_MENU
if "%con_opt%"=="18" start virtmgmt.msc         & goto MENU_CONSOLES
if "%con_opt%"=="17" start perfmon.msc          & goto MENU_CONSOLES
if "%con_opt%"=="16" start fsmgmt.msc           & goto MENU_CONSOLES
if "%con_opt%"=="15" start certmgr.msc          & goto MENU_CONSOLES
if "%con_opt%"=="14" start wf.msc               & goto MENU_CONSOLES
if "%con_opt%"=="13" start printmanagement.msc & goto MENU_CONSOLES
if "%con_opt%"=="12" start "" control printers & goto MENU_CONSOLES
if "%con_opt%"=="11" start resmon.exe   & goto MENU_CONSOLES
if "%con_opt%"=="10" start compmgmt.msc & goto MENU_CONSOLES
if "%con_opt%"=="9"  start sysdm.cpl    & goto MENU_CONSOLES
if "%con_opt%"=="8"  start appwiz.cpl   & goto MENU_CONSOLES
if "%con_opt%"=="7"  start gpedit.msc   & goto MENU_CONSOLES
if "%con_opt%"=="6"  start taskmgr.exe  & goto MENU_CONSOLES
if "%con_opt%"=="5"  start regedit.exe  & goto MENU_CONSOLES
if "%con_opt%"=="4"  start eventvwr.msc & goto MENU_CONSOLES
if "%con_opt%"=="3"  start services.msc & goto MENU_CONSOLES
if "%con_opt%"=="2"  start diskmgmt.msc & goto MENU_CONSOLES
if "%con_opt%"=="1"  start devmgmt.msc  & goto MENU_CONSOLES

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_CONSOLES


:: ============================================================================
:: [7] ONE-CLICK SOFTWARE AND IT TOOLS INSTALLER (WINGET)
:: ============================================================================
:MENU_INSTALLER
cls
color 0E
echo.
echo  ======================================================================================
echo             [7]  ONE-CLICK SOFTWARE AND IT TOOLS INSTALLER  (WINGET)
echo  ======================================================================================
echo.
where winget >nul 2>&1
if %errorlevel% neq 0 (
    echo  [!] WARNING: winget (Windows Package Manager) NOT detected.
    echo      Install "App Installer" from Microsoft Store to enable winget.
    echo.
) else (
    echo  [+] Windows Package Manager (winget) is READY.
    echo.
)
echo    --- BUNDLED PRESET PACKS ---
echo    [1]  Standard IT Essentials Pack
echo         Chrome, 7-Zip, AnyDesk, VLC, Notepad++, Adobe Acrobat Reader DC
echo    [2]  Remote Support Pack
echo         AnyDesk, RustDesk, TeamViewer
echo    [3]  IT Diagnostics Suite
echo         CrystalDiskInfo, CPU-Z, PuTTY, Wireshark
echo.
echo    --- INDIVIDUAL SOFTWARE ---
echo    [4]  Google Chrome               [13] PuTTY  (SSH / Telnet)
echo    [5]  Mozilla Firefox             [14] Wireshark  (Packet Capture)
echo    [6]  AnyDesk Remote Desktop      [15] Zoom Meeting
echo    [7]  RustDesk Remote Desktop     [16] Microsoft Teams
echo    [8]  7-Zip  (Compression)        [17] Adobe Acrobat Reader DC
echo    [9]  WinRAR  (Archiver)          [18] Avro Keyboard  (Bangla Typing)
echo    [10] Notepad++  (Text Editor)    [19] SumatraPDF  (Fast Lightweight PDF)
echo    [11] VLC Media Player            [20] Visual Studio Code  (Editor)
echo    [12] CrystalDiskInfo + CPU-Z     [21] Git for Windows  (CLI / GUI)
echo    [24] WinSCP  (SSH/SFTP Client)   [25] HWiNFO64  (Hardware Diagnostics)
echo    [26] KeePassXC  (Password Vault) [27] Brave Browser  (Privacy)
echo    [28] Slack  (Collaboration)      [29] Glary Utilities  (Optimizer)
echo    [30] Draw.io Desktop  (Diagrams)
echo.
echo    [22] Install Custom Software by Winget ID
echo    [23] Upgrade All Installed Software  (winget upgrade --all)
echo    [31] Microsoft 365 / Office Deployment Tool (ODT) Setup
echo    [32] Search Winget Repository for Packages  (winget search)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "inst_opt="
set /p inst_opt="  Select an option [1-32 / B]: "

if /i "%inst_opt%"=="B"  goto MAIN_MENU
if "%inst_opt%"=="32" goto SEARCH_WINGET
if "%inst_opt%"=="31" goto INSTALL_OFFICE_ODT
if "%inst_opt%"=="30" set "APP_ID=JGraph.Draw"                       & goto INSTALL_SINGLE
if "%inst_opt%"=="29" set "APP_ID=Glarysoft.GlaryUtilities"          & goto INSTALL_SINGLE
if "%inst_opt%"=="28" set "APP_ID=SlackTechnologies.Slack"           & goto INSTALL_SINGLE
if "%inst_opt%"=="27" set "APP_ID=Brave.Brave"                       & goto INSTALL_SINGLE
if "%inst_opt%"=="26" set "APP_ID=KeePassXCTeam.KeePassXC"           & goto INSTALL_SINGLE
if "%inst_opt%"=="25" set "APP_ID=REALiX.HWiNFO64"                   & goto INSTALL_SINGLE
if "%inst_opt%"=="24" set "APP_ID=WinSCP.WinSCP"                     & goto INSTALL_SINGLE
if "%inst_opt%"=="23" goto UPGRADE_ALL
if "%inst_opt%"=="22" goto INSTALL_CUSTOM
if "%inst_opt%"=="21" set "APP_ID=Git.Git"                           & goto INSTALL_SINGLE
if "%inst_opt%"=="20" set "APP_ID=Microsoft.VisualStudioCode"        & goto INSTALL_SINGLE
if "%inst_opt%"=="19" set "APP_ID=SumatraPDF.SumatraPDF"             & goto INSTALL_SINGLE
if "%inst_opt%"=="18" set "APP_ID=OmicronLab.AvroKeyboard"           & goto INSTALL_SINGLE
if "%inst_opt%"=="17" set "APP_ID=Adobe.Acrobat.Reader.64-bit"       & goto INSTALL_SINGLE
if "%inst_opt%"=="16" set "APP_ID=Microsoft.Teams"                   & goto INSTALL_SINGLE
if "%inst_opt%"=="15" set "APP_ID=Zoom.Zoom"                         & goto INSTALL_SINGLE
if "%inst_opt%"=="14" set "APP_ID=WiresharkFoundation.Wireshark"     & goto INSTALL_SINGLE
if "%inst_opt%"=="13" set "APP_ID=PuTTY.PuTTY"                       & goto INSTALL_SINGLE
if "%inst_opt%"=="12" goto INSTALL_DISK_CPU
if "%inst_opt%"=="11" set "APP_ID=VideoLAN.VLC"                      & goto INSTALL_SINGLE
if "%inst_opt%"=="10" set "APP_ID=Notepad++.Notepad++"               & goto INSTALL_SINGLE
if "%inst_opt%"=="9"  set "APP_ID=RARLab.WinRAR"                     & goto INSTALL_SINGLE
if "%inst_opt%"=="8"  set "APP_ID=7zip.7zip"                         & goto INSTALL_SINGLE
if "%inst_opt%"=="7"  set "APP_ID=RustDesk.RustDesk"                 & goto INSTALL_SINGLE
if "%inst_opt%"=="6"  set "APP_ID=AnyDeskSoftwareGmbH.AnyDesk"       & goto INSTALL_SINGLE
if "%inst_opt%"=="5"  set "APP_ID=Mozilla.Firefox"                   & goto INSTALL_SINGLE
if "%inst_opt%"=="4"  set "APP_ID=Google.Chrome"                     & goto INSTALL_SINGLE
if "%inst_opt%"=="3"  goto PKG_DIAGNOSTICS
if "%inst_opt%"=="2"  goto PKG_REMOTE
if "%inst_opt%"=="1"  goto PKG_ESSENTIALS

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_INSTALLER

:INSTALL_SINGLE
cls
echo  Installing %APP_ID% via Winget...
echo.
winget install --id "%APP_ID%" --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (
    echo.
    echo  [+] Successfully installed %APP_ID%!
) else (
    echo.
    echo  [-] Installation returned code: %errorlevel%
)
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:INSTALL_CUSTOM
cls
echo  ======================================================================================
echo   INSTALL CUSTOM PACKAGE VIA WINGET
echo  ======================================================================================
echo   Examples: Git.Git  Microsoft.VisualStudioCode  Brave.Brave  Telegram.TelegramDesktop
echo.
set "CUSTOM_ID="
set /p CUSTOM_ID="  Enter Winget Package ID: "
if "%CUSTOM_ID%"=="" goto MENU_INSTALLER
echo.
winget install --id "%CUSTOM_ID%" --accept-source-agreements --accept-package-agreements
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:PKG_ESSENTIALS
cls
echo  ======================================================================================
echo   INSTALLING STANDARD IT ESSENTIALS PACK
echo  ======================================================================================
echo  Includes: Chrome, 7-Zip, AnyDesk, VLC, Notepad++, Adobe Reader, Avro Keyboard
echo.
for %%A in ("Google.Chrome" "7zip.7zip" "AnyDeskSoftwareGmbH.AnyDesk" "VideoLAN.VLC" "Notepad++.Notepad++" "Adobe.Acrobat.Reader.64-bit" "OmicronLab.AvroKeyboard") do (
    echo.
    echo  [*] Installing %%~A...
    winget install --id "%%~A" --silent --accept-source-agreements --accept-package-agreements
)
echo.
echo  [+] Standard IT Essentials Pack installation finished!
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:INSTALL_DISK_CPU
cls
echo  ======================================================================================
echo   INSTALLING CRYSTALDISKINFO + CPU-Z
echo  ======================================================================================
winget install --id "CrystalDewWorld.CrystalDiskInfo" --silent --accept-source-agreements --accept-package-agreements
winget install --id "CPUID.CPU-Z" --silent --accept-source-agreements --accept-package-agreements
echo.
echo  [+] Diagnostics tools installation finished!
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:PKG_REMOTE
cls
echo  ======================================================================================
echo   INSTALLING REMOTE SUPPORT PACK
echo  ======================================================================================
for %%A in ("AnyDeskSoftwareGmbH.AnyDesk" "RustDesk.RustDesk" "TeamViewer.TeamViewer") do (
    echo.
    echo  [*] Installing %%~A...
    winget install --id "%%~A" --silent --accept-source-agreements --accept-package-agreements
)
echo.
echo  [+] Remote Support Pack installation finished!
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:PKG_DIAGNOSTICS
cls
echo  ======================================================================================
echo   INSTALLING IT DIAGNOSTICS SUITE
echo  ======================================================================================
for %%A in ("CrystalDewWorld.CrystalDiskInfo" "CPUID.CPU-Z" "PuTTY.PuTTY" "WiresharkFoundation.Wireshark") do (
    echo.
    echo  [*] Installing %%~A...
    winget install --id "%%~A" --silent --accept-source-agreements --accept-package-agreements
)
echo.
echo  [+] IT Diagnostics Suite installation finished!
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:UPGRADE_ALL
cls
echo  Checking and upgrading all installed packages via Winget...
echo.
winget upgrade --all --include-unknown --accept-source-agreements --accept-package-agreements
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER


:: ============================================================================
:: [8] WINDOWS AND OFFICE LICENSING, ACTIVATION AND RESTORE
:: ============================================================================

:INSTALL_OFFICE_ODT
cls
echo  ======================================================================================
echo   MICROSOFT 365 / OFFICE DEPLOYMENT TOOL (ODT) SETUP
echo  ======================================================================================
echo.
echo   This installs Microsoft Office 365 ProPlus using Microsoft Click-to-Run (ODT).
echo   Opening Microsoft Office Deployment Tool official download portal...
echo.
start https://www.microsoft.com/en-us/download/details.aspx?id=49117
echo  [+] Browser opened to Microsoft ODT download page.
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER

:SEARCH_WINGET
cls
echo  ======================================================================================
echo   SEARCH WINGET PACKAGE REPOSITORY
echo  ======================================================================================
echo.
set "s_term="
set /p s_term="  Enter software search keyword [e.g. vlc, zoom, python]: "
if "%s_term%"=="" goto MENU_INSTALLER
echo.
echo  Searching Winget database for '%s_term%'...
echo.
winget search "%s_term%"
echo.
echo  ======================================================================================
pause
goto MENU_INSTALLER
:MENU_RESTORE
cls
color 0F
echo.
echo  ======================================================================================
echo          [8]  WINDOWS AND OFFICE LICENSING, ACTIVATION AND RESTORE
echo  ======================================================================================
for /f "delims=" %%A in ('cscript.exe //nologo %systemroot%\system32\slmgr.vbs /xpr 2^>nul') do (
    echo   Current Status: %%A
)
echo  ======================================================================================
echo.
echo    --- WINDOWS ACTIVATION AND LICENSING ---
echo    [1]  Activate Windows with Genuine Product Key  (slmgr /ipk + /ato)
echo    [2]  Trigger Online Windows Activation  (slmgr /ato)
echo    [3]  Open Windows Settings Activation Panel  (GUI)
echo    [4]  Display Detailed License Information  (slmgr /dli)
echo    [5]  Retrieve OEM Windows Product Key from BIOS / UEFI
echo    [6]  Configure Enterprise KMS Activation Server  (slmgr /skms)
echo    [7]  Clear / Revert KMS Server Setting  (slmgr /ckms)
echo.
echo    --- MICROSOFT OFFICE LICENSING ---
echo    [8]  Check Microsoft Office License Status  (ospp.vbs /dstatus)
echo    [9]  Install Genuine Microsoft Office Product Key
echo.
echo    --- SYSTEM RESTORE ---
echo    [10] Create a New System Restore Point
echo    [11] Launch Windows System Restore Wizard  (rstrui.exe)
echo    [12] List Existing System Restore Points
echo.
echo    --- MICROSOFT ACTIVATION SCRIPTS (MAS - Open Source) ---
echo    [13] Activate Windows ^& Office via MAS  (irm https://get.activated.win ^| iex)
echo.
echo    --- ADVANCED ACTIVATION AND RECOVERY ---
echo    [14] Combined Windows and Office Activation Status Report
echo    [15] Windows 11 Media Creation Tool and Official ISO Portal
echo    [16] Schedule Automatic Weekly System Restore Points
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "res_opt="
set /p res_opt="  Select an option [1-16 / B]: "

if /i "%res_opt%"=="B"  goto MAIN_MENU
if "%res_opt%"=="16" goto SCHEDULE_RESTORE_POINT
if "%res_opt%"=="15" goto DOWNLOAD_WIN11_MCT
if "%res_opt%"=="14" goto ACT_FULL_REPORT
if "%res_opt%"=="13" goto ACT_MASSGRAVE
if "%res_opt%"=="12" goto LIST_RESTORE
if "%res_opt%"=="11" goto LAUNCH_RSTRUI
if "%res_opt%"=="10" goto CREATE_RESTORE
if "%res_opt%"=="9"  goto ACT_OFFICE_INSTALL
if "%res_opt%"=="8"  goto ACT_OFFICE_STATUS
if "%res_opt%"=="7"  goto ACT_CLEAR_KMS
if "%res_opt%"=="6"  goto ACT_SET_KMS
if "%res_opt%"=="5"  goto ACT_KEY
if "%res_opt%"=="4"  goto ACT_DLI
if "%res_opt%"=="3"  start ms-settings:activation & goto MENU_RESTORE
if "%res_opt%"=="2"  goto ACT_ATO
if "%res_opt%"=="1"  goto ACT_INSTALL_KEY

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_RESTORE

:ACT_INSTALL_KEY
cls
echo  ======================================================================================
echo   INSTALL GENUINE WINDOWS PRODUCT KEY
echo  ======================================================================================
echo   Format: XXXXX-XXXXX-XXXXX-XXXXX-XXXXX
echo.
set "WIN_KEY="
set /p WIN_KEY="  Enter 25-character Product Key: "
if "%WIN_KEY%"=="" goto MENU_RESTORE
echo.
echo  Installing Product Key...
cscript //nologo %systemroot%\system32\slmgr.vbs /ipk %WIN_KEY%
echo.
echo  Attempting Online Activation...
cscript //nologo %systemroot%\system32\slmgr.vbs /ato
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_ATO
cls
echo  Triggering Windows Online Activation...
cscript //nologo %systemroot%\system32\slmgr.vbs /ato
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_DLI
cls
cscript //nologo %systemroot%\system32\slmgr.vbs /dli
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_KEY
cls
echo  Retrieving OEM Product Key from BIOS / UEFI...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$k=(Get-CimInstance -query 'select * from SoftwareLicensingService').OA3xOriginalProductKey; if($k){Write-Host '  OEM Windows Product Key: ' $k -ForegroundColor Green}else{Write-Host '  No OEM Key found embedded in BIOS/UEFI.' -ForegroundColor Yellow}"
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_SET_KMS
cls
echo  ======================================================================================
echo   CONFIGURE ENTERPRISE KMS ACTIVATION SERVER
echo  ======================================================================================
echo   Example: kms.yourorganization.com
echo.
set "KMS_HOST="
set /p KMS_HOST="  KMS Host Address: "
if "%KMS_HOST%"=="" goto MENU_RESTORE
echo.
echo  Setting KMS Server...
cscript //nologo %systemroot%\system32\slmgr.vbs /skms %KMS_HOST%
echo.
echo  Triggering Activation against KMS...
cscript //nologo %systemroot%\system32\slmgr.vbs /ato
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_CLEAR_KMS
cls
echo  Reverting KMS Server setting to default...
cscript //nologo %systemroot%\system32\slmgr.vbs /ckms
echo  [+] KMS Server settings cleared.
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_OFFICE_STATUS
cls
echo  ======================================================================================
echo   MICROSOFT OFFICE LICENSE STATUS
echo  ======================================================================================
echo.
set "OFFICE_FOUND=0"
if exist "%ProgramFiles%\Microsoft Office\Office16\ospp.vbs" (
    cscript //nologo "%ProgramFiles%\Microsoft Office\Office16\ospp.vbs" /dstatus
    set "OFFICE_FOUND=1"
)
if exist "%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs" (
    cscript //nologo "%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs" /dstatus
    set "OFFICE_FOUND=1"
)
if "%OFFICE_FOUND%"=="0" (
    echo  [-] Microsoft Office 2016/2019/2021/365 not found in default directories.
)
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_OFFICE_INSTALL
cls
echo  ======================================================================================
echo   INSTALL GENUINE MICROSOFT OFFICE PRODUCT KEY
echo  ======================================================================================
echo.
set "OFF_PATH="
if exist "%ProgramFiles%\Microsoft Office\Office16\ospp.vbs"      set "OFF_PATH=%ProgramFiles%\Microsoft Office\Office16\ospp.vbs"
if exist "%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs" set "OFF_PATH=%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs"

if "%OFF_PATH%"=="" (
    echo  [-] Microsoft Office not found in default directories.
    goto OFFICE_END
)

set "OFF_KEY="
set /p OFF_KEY="  Enter 25-character Office Product Key: "
if "%OFF_KEY%"=="" goto MENU_RESTORE
echo.
echo  Installing Office Product Key...
cscript //nologo "%OFF_PATH%" /inpkey:%OFF_KEY%
echo.
echo  Triggering Office Activation...
cscript //nologo "%OFF_PATH%" /act
:OFFICE_END
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_MASSGRAVE
cls
echo  ======================================================================================
echo   MICROSOFT ACTIVATION SCRIPTS (MAS)  ^|  Windows and Office Activation
echo  ======================================================================================
echo.
echo   Source  : https://github.com/massgravel/Microsoft-Activation-Scripts
echo   Website : https://get.activated.win
echo.
echo   Activates:
echo     - Windows 10 / 11  (HWID Permanent, KMS38, Online KMS methods)
echo     - Microsoft Office 2016 / 2019 / 2021 / 365
echo.
echo   A PowerShell window will open with the MAS interactive menu.
echo   Select your preferred activation method from that menu.
echo.
echo  ======================================================================================
echo  Press any key to launch MAS, or close this window to cancel.
pause >nul
echo.
echo  Launching Microsoft Activation Scripts...
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://get.activated.win | iex"
echo.
echo  ======================================================================================
echo  [+] MAS session closed.
echo  ======================================================================================
pause
goto MENU_RESTORE

:CREATE_RESTORE
cls
echo  Enabling System Restore on Drive C: if disabled...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Enable-ComputerRestore -Drive 'C:\'" >nul 2>&1
echo  Creating new System Restore Point...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Checkpoint-Computer -Description 'IT_Support_Point' -RestorePointType 'MODIFY_SETTINGS'"
if %errorlevel% equ 0 (
    echo.
    echo  [+] System Restore Point created successfully!
) else (
    echo.
    echo  [-] Could not create. Windows limits restore points to 1 per 24 hours.
)
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:LAUNCH_RSTRUI
start rstrui.exe
goto MENU_RESTORE

:LIST_RESTORE
cls
echo  Listing all available System Restore Points:
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ComputerRestorePoint | Select-Object SequenceNumber, CreationTime, Description | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:ACT_FULL_REPORT
cls
echo  ======================================================================================
echo   COMBINED WINDOWS AND OFFICE ACTIVATION STATUS REPORT
echo  ======================================================================================
echo.
echo  --- WINDOWS LICENSE STATUS ---
cscript.exe //nologo %systemroot%\system32\slmgr.vbs /xpr
cscript.exe //nologo %systemroot%\system32\slmgr.vbs /dli
echo.
echo  --- MICROSOFT OFFICE LICENSE STATUS ---
for %%P in (
    "%ProgramFiles%\Microsoft Office\Office16\OSPP.VBS"
    "%ProgramFiles(x86)%\Microsoft Office\Office16\OSPP.VBS"
    "%ProgramFiles%\Microsoft Office\Office15\OSPP.VBS"
    "%ProgramFiles(x86)%\Microsoft Office\Office15\OSPP.VBS"
) do (
    if exist %%P (
        echo  Found OSPP.VBS at %%P:
        cscript.exe //nologo %%P /dstatus
        goto ACT_FULL_REPORT_DONE
    )
)
echo  No standard Office Click-to-Run / MSI license script found.
:ACT_FULL_REPORT_DONE
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:DOWNLOAD_WIN11_MCT
cls
echo  ======================================================================================
echo   WINDOWS 11 MEDIA CREATION TOOL AND OFFICIAL ISO PORTAL
echo  ======================================================================================
echo.
echo  Opening official Microsoft Windows 11 download page...
start https://www.microsoft.com/software-download/windows11
echo.
echo  [Instructions]
echo  1. Select 'Create Windows 11 Installation Media' to download MediaCreationTool.
echo  2. Run tool, plug in a USB flash drive (minimum 8 GB), and follow prompts.
echo  3. Or download official ISO image for clean installations.
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE

:SCHEDULE_RESTORE_POINT
cls
echo  ======================================================================================
echo   SCHEDULE AUTOMATIC WEEKLY SYSTEM RESTORE POINTS
echo  ======================================================================================
echo.
echo  Creating Task Scheduler job 'Weekly_System_Restore_Point'...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument '-ExecutionPolicy Bypass -Command \"Checkpoint-Computer -Description \\\"Weekly Scheduled Point\\\" -RestorePointType \\\"MODIFY_SETTINGS\\\"\"'; $trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At 12pm; Register-ScheduledTask -TaskName 'Weekly_System_Restore_Point' -Action $action -Trigger $trigger -User 'SYSTEM' -RunLevel Highest -Force; Write-Host '  [+] Task scheduled! System restore point will run every Sunday at 12:00 PM.' -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_RESTORE


:: ============================================================================
:: [9] ADVANCED IT POWER TOOLS, DEBLOAT AND SYSTEM TWEAKS
:: ============================================================================
:MENU_DEBLOAT
cls
color 03
echo.
echo  ======================================================================================
echo      [9]  ADVANCED IT POWER TOOLS, DEBLOAT AND COMMUNITY UTILITIES
echo  ======================================================================================
echo.
echo    --- COMMUNITY POWER SCRIPTS AND UTILITIES ---
echo    [1]  Launch Chris Titus Tech Windows Utility  (irm christitus.com/win)
echo    [2]  Install UniGetUI  (Universal GUI Package Manager for Winget/Choco/Scoop)
echo    [3]  Install Visual C++ All-in-One Redistributables  (Fix missing DLLs)
echo    [4]  Install Microsoft Sysinternals Suite  (Autoruns, ProcExp, TCPView)
echo    [5]  Install Chocolatey Package Manager  (CLI)
echo    [6]  Create and Open Windows Master Control "GodMode" Folder
echo    [7]  Run Terminal Internet Speed Test  (Speedtest CLI)
echo.
echo    --- PRIVACY, DEBLOAT AND SYSTEM TWEAKS ---
echo    [8]  Apply Essential Privacy and Debloat Combo  (Telemetry + Bing + Activity)
echo    [9]  Disable Windows Telemetry and Diagnostic Tracking Services
echo    [10] Disable Start Menu Bing Web Search and Cortana
echo    [11] Disable Activity History and Advertising ID Tracking
echo    [12] Remove Common Pre-installed Bloatware Packages
echo    [13] Show Hidden Files and File Extensions in File Explorer
echo    [14] Enable Windows Dark Mode  (Apps and System UI)
echo    [15] Configure Windows Update  (Security Updates Only / Delay Features)
echo    [16] Restore Windows 10 Classic Right-Click Menu in Windows 11
echo    [17] Prevent Sleep on AC Power  (Always Awake for Remote Support)
echo    [18] Windows Startup Apps Manager  (List and Disable Registry Run Keys)
echo    [19] Toggle Notifications and Focus Assist  (Do Not Disturb Mode)
echo    [20] Windows 11 Taskbar Alignment and Search Box Customization
echo    [21] Clear Unused System RAM and Force Working Set Memory Flush
echo    [22] Toggle Windows Game Mode  (Enable / Disable)
echo    [23] Disable Mouse Acceleration  (Raw 1:1 Pointer Precision)
echo    [24] Toggle Battery Saver Mode  (Laptops)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "deb_opt="
set /p deb_opt="  Select an option [1-24 / B]: "

if /i "%deb_opt%"=="B"  goto MAIN_MENU
if "%deb_opt%"=="24" goto TWEAK_BATTERY_SAVER
if "%deb_opt%"=="23" goto TWEAK_MOUSE_ACCEL
if "%deb_opt%"=="22" goto TWEAK_GAME_MODE
if "%deb_opt%"=="21" goto TWEAK_RAM_FLUSH
if "%deb_opt%"=="20" goto TWEAK_TASKBAR
if "%deb_opt%"=="19" goto TWEAK_FOCUS_ASSIST
if "%deb_opt%"=="18" goto TWEAK_STARTUP_MGR
if "%deb_opt%"=="17" goto TWEAK_NO_SLEEP
if "%deb_opt%"=="16" goto TWEAK_CLASSIC_MENU
if "%deb_opt%"=="15" goto TWEAK_WU_SECURITY
if "%deb_opt%"=="14" goto TWEAK_DARKMODE
if "%deb_opt%"=="13" goto TWEAK_EXPLORER
if "%deb_opt%"=="12" goto DEBLOAT_APPS
if "%deb_opt%"=="11" goto DEBLOAT_ACTIVITY
if "%deb_opt%"=="10" goto DEBLOAT_BING
if "%deb_opt%"=="9"  goto DEBLOAT_TELEMETRY
if "%deb_opt%"=="8"  goto DEBLOAT_COMBO
if "%deb_opt%"=="7"  goto RUN_SPEEDTEST
if "%deb_opt%"=="6"  goto CREATE_GODMODE
if "%deb_opt%"=="5"  goto INSTALL_CHOCO
if "%deb_opt%"=="4"  goto INSTALL_SYSINTERNALS
if "%deb_opt%"=="3"  goto INSTALL_VCREDIST
if "%deb_opt%"=="2"  goto INSTALL_UNIGETUI
if "%deb_opt%"=="1"  goto LAUNCH_CTT_WINUTIL

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_DEBLOAT

:LAUNCH_CTT_WINUTIL
cls
echo  ======================================================================================
echo   CHRIS TITUS TECH WINDOWS UTILITY  (CTT WinUtil)
echo  ======================================================================================
echo.
echo  Launching CTT WinUtil... A GUI window will open.
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm christitus.com/win | iex"
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:INSTALL_UNIGETUI
cls
echo  Installing UniGetUI (Universal Package Manager GUI)...
winget install --id Devolutions.UniGetUI --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (echo  [+] UniGetUI installed!) else (echo  [-] Code: %errorlevel%)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:INSTALL_VCREDIST
cls
echo  ======================================================================================
echo   INSTALLING VISUAL C++ ALL-IN-ONE RUNTIMES  (2005-2022)
echo  ======================================================================================
echo.
winget install --id abbodi1406.vcredist --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (echo  [+] Visual C++ AIO installed!) else (echo  [-] Code: %errorlevel%)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:INSTALL_SYSINTERNALS
cls
echo  ======================================================================================
echo   INSTALLING MICROSOFT SYSINTERNALS SUITE
echo  ======================================================================================
echo  Includes: Process Explorer, Autoruns, TCPView, Process Monitor, and more.
echo.
winget install --id Microsoft.Sysinternals.Suite --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (echo  [+] Sysinternals Suite installed!) else (echo  [-] Code: %errorlevel%)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:INSTALL_CHOCO
cls
echo  ======================================================================================
echo   INSTALLING CHOCOLATEY PACKAGE MANAGER  (CLI)
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
echo.
echo  [+] Chocolatey installation command executed!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:CREATE_GODMODE
cls
echo  ======================================================================================
echo   WINDOWS MASTER CONTROL "GODMODE"
echo  ======================================================================================
echo.
echo  Creating GodMode shortcut on Desktop and opening window...
mkdir "%USERPROFILE%\Desktop\GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}" >nul 2>&1
start "" explorer.exe shell:::{ED7BA470-8E54-465E-825C-99712043E01C}
echo.
echo  [+] GodMode folder ready on Desktop and opened automatically!
echo      Access 200+ advanced Windows settings and applets in one window.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT


:RUN_SPEEDTEST
cls
echo  ======================================================================================
echo   INTERNET SPEED TEST  (Ookla Speedtest CLI)
echo  ======================================================================================
echo.
where speedtest.exe >nul 2>&1
if %errorlevel% neq 0 (
    echo  Installing Ookla Speedtest CLI via Winget...
    winget install --id Ookla.Speedtest.CLI --silent --accept-source-agreements --accept-package-agreements
)
echo  Running speed test...
echo.
speedtest.exe
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:DEBLOAT_COMBO
cls
echo  ======================================================================================
echo   APPLYING ESSENTIAL PRIVACY AND DEBLOAT COMBO
echo  ======================================================================================
echo.
echo  [1/5] Disabling Telemetry...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
sc stop DiagTrack >nul 2>&1 & sc config DiagTrack start= disabled >nul 2>&1
echo  [2/5] Disabling Bing Search...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f >nul 2>&1
echo  [3/5] Disabling Activity History and Advertising ID...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f >nul 2>&1
echo  [4/5] Showing File Extensions and Hidden Files...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 /f >nul 2>&1
echo  [5/5] Refreshing Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1 & timeout /t 1 >nul & start explorer.exe
echo.
echo  [+] Privacy and Debloat Combo applied successfully!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:DEBLOAT_TELEMETRY
cls
echo  Disabling Windows Diagnostic and Telemetry Tracking...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
sc stop DiagTrack >nul 2>&1 & sc config DiagTrack start= disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1 & sc config dmwappushservice start= disabled >nul 2>&1
echo  [+] Telemetry tracking disabled.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:DEBLOAT_BING
cls
echo  Disabling Start Menu Bing Web Search and Cortana...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v DisableWebSearch /t REG_DWORD /d 1 /f >nul 2>&1
echo  [+] Bing Search and Cortana disabled.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:DEBLOAT_ACTIVITY
cls
echo  Disabling Activity History and Advertising ID...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v PublishUserActivities /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Activity Feed and Advertising ID disabled.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:DEBLOAT_APPS
cls
echo  ======================================================================================
echo   REMOVING COMMON CONSUMER BLOATWARE PACKAGES
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$bl=@('*BingNews*','*BingWeather*','*MicrosoftSolitaireCollection*','*WindowsFeedbackHub*','*GetHelp*','*Getstarted*','*YourPhone*'); foreach($a in $bl){Get-AppxPackage -AllUsers $a -EA SilentlyContinue|Remove-AppxPackage -AllUsers -EA SilentlyContinue}; Write-Host '  [+] Bloatware packages removed.' -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_EXPLORER
cls
echo  Showing File Extensions and Hidden Files in Explorer...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 /f >nul 2>&1
taskkill /f /im explorer.exe >nul 2>&1 & timeout /t 1 >nul & start explorer.exe
echo  [+] File extensions and hidden files are now visible.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_DARKMODE
cls
echo  Enabling Dark Mode for Apps and System...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Dark mode enabled!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_WU_SECURITY
cls
echo  Configuring Windows Update (Security Updates / Delay Feature Upgrades)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoRebootWithLoggedOnUsers /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DeferFeatureUpdates /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DeferFeatureUpdatesPeriodInDays /t REG_DWORD /d 365 /f >nul 2>&1
echo  [+] Feature update deferral (365 days) and no forced reboots configured!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT


:: ============================================================================
:: [10] ONE-CLICK QUICK FIXES
:: ============================================================================
:TWEAK_CLASSIC_MENU
cls
echo  ======================================================================================
echo   WINDOWS 11 CLASSIC RIGHT-CLICK CONTEXT MENU TOGGLE
echo  ======================================================================================
echo.
echo    [1]  Enable Classic Full Right-Click Menu  (Windows 10 Style - No "Show More")
echo    [2]  Restore Modern Default Windows 11 Menu
echo.
echo    [B]  Back to Menu
echo  ======================================================================================
set "cm_choice="
set /p cm_choice="  Select choice [1-2 / B]: "
if /i "%cm_choice%"=="B" goto MENU_DEBLOAT
if "%cm_choice%"=="1" (
    reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve >nul 2>&1
    taskkill /f /im explorer.exe >nul 2>&1
    timeout /t 1 >nul
    start explorer.exe
    echo.
    echo  [+] Classic Windows 10 Context Menu ENABLED! Explorer restarted.
)
if "%cm_choice%"=="2" (
    reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f >nul 2>&1
    taskkill /f /im explorer.exe >nul 2>&1
    timeout /t 1 >nul
    start explorer.exe
    echo.
    echo  [+] Default Windows 11 Modern Context Menu RESTORED! Explorer restarted.
)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_NO_SLEEP
cls
echo  ======================================================================================
echo   PREVENT SLEEP ON AC POWER  (Always Awake for Remote Support)
echo  ======================================================================================
echo.
echo  Configuring power timeouts...
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
powercfg /change monitor-timeout-ac 30
echo  [+] PC set to NEVER SLEEP while plugged in (Display turns off after 30 mins).
echo      AnyDesk, RustDesk, RDP will remain connected uninterrupted.
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT


:TWEAK_STARTUP_MGR
cls
echo  ======================================================================================
echo   WINDOWS STARTUP APPS MANAGER  (Registry Run Keys)
echo  ======================================================================================
echo.
echo  --- CURRENT USER STARTUP APPS (HKCU Run) ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "$r = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -ErrorAction SilentlyContinue; if ($r) { $r.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' } | ForEach-Object { Write-Host ('  ' + $_.Name.PadRight(20) + ' : ' + $_.Value) } } else { Write-Host '  None' }"
echo.
echo  --- SYSTEM-WIDE STARTUP APPS (HKLM Run) ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "$r = Get-ItemProperty 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run' -ErrorAction SilentlyContinue; if ($r) { $r.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' } | ForEach-Object { Write-Host ('  ' + $_.Name.PadRight(20) + ' : ' + $_.Value) } } else { Write-Host '  None' }"
echo.
echo    [1] Open Task Manager Startup Applications Tab
echo    [2] Delete a Startup Entry by Name (HKCU)
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "su_opt="
set /p su_opt="  Select option [1-2 / B]: "
if /i "%su_opt%"=="B" goto MENU_DEBLOAT
if "%su_opt%"=="1" start taskmgr /0 /startup & goto MENU_DEBLOAT
if "%su_opt%"=="2" (
    set "del_su="
    set /p del_su="  Enter startup entry Name to delete: "
    if not "%del_su%"=="" (
        reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "%del_su%" /f >nul 2>&1
        echo  [+] Entry removed if existed.
        pause
    )
)
goto MENU_DEBLOAT

:TWEAK_FOCUS_ASSIST
cls
echo  ======================================================================================
echo   TOGGLE NOTIFICATIONS AND FOCUS ASSIST  (Do Not Disturb)
echo  ======================================================================================
echo.
echo    [1] Turn ON Do Not Disturb / Disable Notifications
echo    [2] Turn OFF Do Not Disturb / Enable Notifications (Normal)
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "fa_opt="
set /p fa_opt="  Select option [1-2 / B]: "
if /i "%fa_opt%"=="B" goto MENU_DEBLOAT
if "%fa_opt%"=="1" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_MODE" /t REG_DWORD /d 0 /f >nul 2>&1
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK" /t REG_DWORD /d 0 /f >nul 2>&1
    echo  [+] Do Not Disturb mode ENABLED. Desktop notifications suppressed.
)
if "%fa_opt%"=="2" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_MODE" /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK" /t REG_DWORD /d 1 /f >nul 2>&1
    echo  [+] Normal notifications RESTORED.
)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_TASKBAR
cls
echo  ======================================================================================
echo   WINDOWS 11 TASKBAR ALIGNMENT AND SEARCH BOX CUSTOMIZATION
echo  ======================================================================================
echo.
echo    [1] Align Taskbar Icons to LEFT (Classic Windows Style)
echo    [2] Align Taskbar Icons to CENTER (Windows 11 Default)
echo    [3] Hide Taskbar Search Box (Clean Taskbar)
echo    [4] Show Taskbar Search Box
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "tb_opt="
set /p tb_opt="  Select option [1-4 / B]: "
if /i "%tb_opt%"=="B" goto MENU_DEBLOAT
if "%tb_opt%"=="1" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAl" /t REG_DWORD /d 0 /f >nul 2>&1
    echo  [+] Taskbar set to LEFT alignment.
)
if "%tb_opt%"=="2" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAl" /t REG_DWORD /d 1 /f >nul 2>&1
    echo  [+] Taskbar set to CENTER alignment.
)
if "%tb_opt%"=="3" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d 0 /f >nul 2>&1
    echo  [+] Taskbar Search Box hidden.
)
if "%tb_opt%"=="4" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v "SearchboxTaskbarMode" /t REG_DWORD /d 2 /f >nul 2>&1
    echo  [+] Taskbar Search Box enabled.
)
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 >nul
start explorer.exe
echo  [+] Explorer restarted to apply changes!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_RAM_FLUSH
cls
echo  ======================================================================================
echo   CLEAR UNUSED SYSTEM RAM AND FLUSH PROCESS WORKING SETS
echo  ======================================================================================
echo.
echo  Flushing standby list and freeing unused working set memory...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$before = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory; [System.GC]::Collect(); [System.GC]::WaitForPendingFinalizers(); Add-Type -MemberDefinition '[DllImport(\"psapi.dll\")] public static extern int EmptyWorkingSet(IntPtr hw);' -Name PsMem -Namespace WinAPI; Get-Process | ForEach-Object { try { [WinAPI.PsMem]::EmptyWorkingSet($_.Handle) | Out-Null } catch {} }; $after = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory; $freed = [math]::Round(($after - $before) / 1024, 1); Write-Host ('  Memory freed: ' + $freed + ' MB') -ForegroundColor Green; Write-Host ('  Current Free RAM: ' + [math]::Round($after / 1024, 1) + ' MB') -ForegroundColor Cyan"
echo.
echo  [+] Working sets flushed and RAM garbage collector executed!
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_GAME_MODE
cls
echo  ======================================================================================
echo   TOGGLE WINDOWS GAME MODE
echo  ======================================================================================
echo.
echo    [1] Enable Windows Game Mode
echo    [2] Disable Windows Game Mode
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "gm_opt="
set /p gm_opt="  Select option [1-2 / B]: "
if /i "%gm_opt%"=="B" goto MENU_DEBLOAT
if "%gm_opt%"=="1" (
    reg add "HKCU\Software\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "HKCU\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 1 /f >nul 2>&1
    echo  [+] Windows Game Mode ENABLED.
)
if "%gm_opt%"=="2" (
    reg add "HKCU\Software\Microsoft\GameBar" /v "AllowAutoGameMode" /t REG_DWORD /d 0 /f >nul 2>&1
    reg add "HKCU\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 0 /f >nul 2>&1
    echo  [+] Windows Game Mode DISABLED.
)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_MOUSE_ACCEL
cls
echo  ======================================================================================
echo   DISABLE MOUSE ACCELERATION  (Raw 1:1 Pointer Precision)
echo  ======================================================================================
echo.
echo    [1] Disable Acceleration  (1:1 Raw Precision for Gaming/Design)
echo    [2] Restore Default Windows Mouse Acceleration
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "ma_opt="
set /p ma_opt="  Select option [1-2 / B]: "
if /i "%ma_opt%"=="B" goto MENU_DEBLOAT
if "%ma_opt%"=="1" (
    reg add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d 0 /f >nul 2>&1
    reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d 0 /f >nul 2>&1
    reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d 0 /f >nul 2>&1
    echo  [+] Mouse Acceleration DISABLED (Raw 1:1 response enabled).
)
if "%ma_opt%"=="2" (
    reg add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d 1 /f >nul 2>&1
    reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d 6 /f >nul 2>&1
    reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d 10 /f >nul 2>&1
    echo  [+] Default Mouse Acceleration RESTORED.
)
echo.
echo  ======================================================================================
pause
goto MENU_DEBLOAT

:TWEAK_BATTERY_SAVER
cls
echo  ======================================================================================
echo   TOGGLE BATTERY SAVER MODE  (Laptops)
echo  ======================================================================================
echo.
echo    [1] Open Windows Battery and Power Settings
echo    [2] Set Balanced Power Scheme  (Optimal Battery / Performance)
echo    [B] Back to Debloat Menu
echo.
echo  ======================================================================================
set "bs_opt="
set /p bs_opt="  Select option [1-2 / B]: "
if /i "%bs_opt%"=="B" goto MENU_DEBLOAT
if "%bs_opt%"=="1" start ms-settings:powersleep & goto MENU_DEBLOAT
if "%bs_opt%"=="2" (
    powercfg /setactive 381b4222-f694-41f0-9685-ff5bb260df2e
    echo  [+] Balanced Power Scheme activated.
    pause
)
goto MENU_DEBLOAT
:MENU_QUICKFIX
cls
color 0C
echo.
echo  ======================================================================================
echo                       [10]  ONE-CLICK QUICK FIXES
echo  ======================================================================================
echo.
echo    [1]  Restart Windows Explorer  (Fix frozen taskbar / black desktop)
echo    [2]  Reset Print Spooler  (Clear stuck printing jobs)
echo    [3]  Reset Windows Update Agent  (Stop services, clear cache, restart)
echo    [4]  Fix Audio Service  (Restart Windows Audio and AudioEndpointBuilder)
echo    [5]  Re-register Windows Store and Modern Apps
echo    [6]  Reset Microsoft Store Cache  (wsreset.exe)
echo    [7]  Fix Time and Clock Sync  (w32tm - Fixes SSL Certificate Errors)
echo    [8]  Restart Active Network Adapters  (Soft Reset without Reboot)
echo    [9]  Force Group Policy Update  (gpupdate /force - Domain and Local)
echo    [10] Restart Bluetooth Services  (bthserv and BTAGService)
echo    [11] Reset Stuck USB Controllers and Ports  (Cycle Hub Drivers)
echo    [12] Refresh and Reset Display Driver and Resolution
echo    [13] Schedule Automated System Restart / Shutdown Timer
echo    [14] Reset Windows Audio Endpoints and Volume Mixer Levels
echo    [15] Enable Num Lock by Default on Windows Boot / Logon Screen
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "qfk_opt="
set /p qfk_opt="  Select an option [1-15 / B]: "

if /i "%qfk_opt%"=="B" goto MAIN_MENU
if "%qfk_opt%"=="15" goto Q_NUMLOCK_BOOT
if "%qfk_opt%"=="14" goto Q_RESET_AUDIO_MIXER
if "%qfk_opt%"=="13" goto Q_RESTART_TIMER
if "%qfk_opt%"=="12" goto Q_RESET_DISPLAY
if "%qfk_opt%"=="11" goto Q_RESET_USB
if "%qfk_opt%"=="10" goto Q_RESTART_BLUETOOTH
if "%qfk_opt%"=="9"  goto Q_GPUPDATE
if "%qfk_opt%"=="8"  goto Q_RESTART_NET
if "%qfk_opt%"=="7"  goto Q_FIX_TIME
if "%qfk_opt%"=="6"  goto RESET_STORE_CACHE
if "%qfk_opt%"=="5"  goto REREG_STORE
if "%qfk_opt%"=="4"  goto RESET_AUDIO
if "%qfk_opt%"=="3"  goto RESET_WU_AGENT
if "%qfk_opt%"=="2"  goto Q_CLEAN_SPOOLER
if "%qfk_opt%"=="1"  goto Q_RESTART_EXPLORER

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_QUICKFIX

:Q_RESTART_EXPLORER
cls
echo  Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 >nul
start explorer.exe
echo  [+] Windows Explorer restarted!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_CLEAN_SPOOLER
cls
echo  Stopping Print Spooler service...
net stop spooler >nul 2>&1
echo  Purging printer spooler files...
del /q /f /s "%systemroot%\System32\Spool\Printers\*.*" >nul 2>&1
echo  Starting Print Spooler service...
net start spooler >nul 2>&1
echo.
echo  [+] Print Spooler reset and restarted!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:RESET_WU_AGENT
cls
echo  ======================================================================================
echo   RESETTING WINDOWS UPDATE COMPONENTS
echo  ======================================================================================
echo.
echo  Stopping update services...
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1
echo  Clearing SoftwareDistribution and catroot2...
ren "%systemroot%\SoftwareDistribution" SoftwareDistribution.bak >nul 2>&1
ren "%systemroot%\System32\catroot2" catroot2.bak >nul 2>&1
echo  Restarting services...
net start msiserver >nul 2>&1
net start bits >nul 2>&1
net start cryptSvc >nul 2>&1
net start wuauserv >nul 2>&1
echo.
echo  [+] Windows Update reset completed!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:RESET_AUDIO
cls
echo  Restarting Windows Audio services...
net stop Audiosrv >nul 2>&1
net stop AudioEndpointBuilder >nul 2>&1
timeout /t 1 >nul
net start AudioEndpointBuilder >nul 2>&1
net start Audiosrv >nul 2>&1
echo.
echo  [+] Windows Audio services restarted!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:REREG_STORE
cls
echo  Re-registering all Microsoft Store apps...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppXPackage -AllUsers | Foreach {Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppXManifest.xml')}"
echo.
echo  [+] Microsoft Store Apps re-registration finished!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:RESET_STORE_CACHE
cls
echo  Launching Microsoft Store Cache reset (wsreset)...
start wsreset.exe
goto MENU_QUICKFIX


:: ============================================================================
:: EXIT
:: ============================================================================
:Q_FIX_TIME
cls
echo  ======================================================================================
echo   FIX WINDOWS TIME AND DATE SYNCHRONIZATION
echo  ======================================================================================
echo.
echo  Restarting Windows Time service and synchronizing clock...
net stop w32time >nul 2>&1
w32tm /unregister >nul 2>&1
w32tm /register >nul 2>&1
net start w32time >nul 2>&1
w32tm /config /manualpeerlist:"time.windows.com,0x1 pool.ntp.org,0x1" /syncfromflags:manual /reliable:yes /update >nul 2>&1
w32tm /resync /force
echo.
echo  [+] Time synchronization completed! (Fixes browser SSL/Security certificate errors).
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_RESTART_NET
cls
echo  ======================================================================================
echo   RESTART ACTIVE NETWORK ADAPTERS  (Soft Reset)
echo  ======================================================================================
echo.
echo  Restarting active network adapters...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Write-Host ('  Restarting: ' + $_.Name + '...'); Restart-NetAdapter -Name $_.Name -Confirm:$false; Write-Host ('  [+] ' + $_.Name + ' restarted successfully!') -ForegroundColor Green }"
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX


:Q_GPUPDATE
cls
echo  ======================================================================================
echo   FORCE GROUP POLICY UPDATE  (gpupdate /force)
echo  ======================================================================================
echo.
echo  Refreshing user and computer policy settings...
echo.
gpupdate /force
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_RESTART_BLUETOOTH
cls
echo  ======================================================================================
echo   RESTART BLUETOOTH SUPPORT SERVICES
echo  ======================================================================================
echo.
echo  Restarting Bluetooth Support Service (bthserv)...
net stop bthserv >nul 2>&1
net stop BTAGService >nul 2>&1
net start bthserv >nul 2>&1
net start BTAGService >nul 2>&1
echo  [+] Bluetooth services restarted successfully!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_RESET_USB
cls
echo  ======================================================================================
echo   RESET STUCK USB CONTROLLERS AND HUBS
echo  ======================================================================================
echo.
echo  Scanning and cycling USB Host Controllers...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice -Class 'USB' -ErrorAction SilentlyContinue | Where-Object { $_.FriendlyName -match 'Host Controller|Root Hub' } | ForEach-Object { Write-Host ('  Restarting: ' + $_.FriendlyName); Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false -ErrorAction SilentlyContinue; Start-Sleep -Milliseconds 500; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false -ErrorAction SilentlyContinue; Write-Host '  [+] Cycled!' -ForegroundColor Green }"
echo.
echo  [+] USB Controllers reset complete!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_RESET_DISPLAY
cls
echo  ======================================================================================
echo   REFRESH AND RESET DISPLAY SUBSYSTEM
echo  ======================================================================================
echo.
echo  Resetting desktop graphical subsystem...
rundll32.exe user32.dll,UpdatePerUserSystemParameters 1, True
echo.
echo  [Tip] You can also press: Win + Ctrl + Shift + B on your keyboard
echo        to instantly reset the display driver and graphics card!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_RESTART_TIMER
cls
echo  ======================================================================================
echo   AUTOMATED SYSTEM RESTART / SHUTDOWN TIMER
echo  ======================================================================================
echo.
echo    [1] Restart in 10 minutes
echo    [2] Restart in 30 minutes
echo    [3] Restart in 60 minutes
echo    [4] Custom restart timer (seconds)
echo    [5] CANCEL any scheduled shutdown or restart (shutdown /a)
echo    [B] Back to Quick Fix Menu
echo.
echo  ======================================================================================
set "tm_opt="
set /p tm_opt="  Select option [1-5 / B]: "
if /i "%tm_opt%"=="B" goto MENU_QUICKFIX
if "%tm_opt%"=="1" shutdown /r /t 600 & echo  [+] Restart scheduled in 10 minutes. & pause
if "%tm_opt%"=="2" shutdown /r /t 1800 & echo  [+] Restart scheduled in 30 minutes. & pause
if "%tm_opt%"=="3" shutdown /r /t 3600 & echo  [+] Restart scheduled in 60 minutes. & pause
if "%tm_opt%"=="4" (
    set "cust_sec="
    set /p cust_sec="  Enter time in seconds: "
    if not "%cust_sec%"=="" shutdown /r /t %cust_sec%
    pause
)
if "%tm_opt%"=="5" (
    shutdown /a
    echo  [+] Scheduled shutdown/restart CANCELLED.
    pause
)
goto MENU_QUICKFIX

:Q_RESET_AUDIO_MIXER
cls
echo  ======================================================================================
echo   RESET AUDIO ENDPOINTS AND VOLUME MIXER
echo  ======================================================================================
echo.
echo  Restarting Windows Audio Service and Endpoint Builder...
net stop Audiosrv >nul 2>&1
net stop AudioEndpointBuilder >nul 2>&1
net start AudioEndpointBuilder >nul 2>&1
net start Audiosrv >nul 2>&1
echo  [+] Audio services successfully reset!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX

:Q_NUMLOCK_BOOT
cls
echo  ======================================================================================
echo   ENABLE NUM LOCK BY DEFAULT ON WINDOWS BOOT
echo  ======================================================================================
echo.
echo  Configuring InitialKeyboardIndicators registry keys...
reg add "HKU\.DEFAULT\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d 2 /f >nul 2>&1
reg add "HKCU\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d 2 /f >nul 2>&1
echo  [+] Num Lock will now stay ON automatically upon boot and logon!
echo.
echo  ======================================================================================
pause
goto MENU_QUICKFIX


:: ============================================================================
:: [11] PRINTER AND PERIPHERAL MANAGEMENT CENTER
:: ============================================================================
:MENU_PRINTER
cls
color 0A
echo.
echo  ======================================================================================
echo                  [11]  PRINTER AND PERIPHERAL MANAGEMENT CENTER
echo  ======================================================================================
echo.
echo    [1]  List All Installed Printers and Port Status
echo    [2]  Set Default System Printer
echo    [3]  Remove an Installed Printer and Driver
echo    [4]  Launch Built-in Windows Printer Troubleshooter
echo    [5]  Print Windows Printer Test Page
echo    [6]  Clear Stuck Print Spooler Queue  (Force Purge)
echo    [7]  Open Classic Devices and Printers Control Panel
echo    [8]  Open Print Management MMC Console  (printmanagement.msc)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "prn_choice="
set /p prn_choice="  Select an option [1-8 / B]: "

if /i "%prn_choice%"=="B" goto MAIN_MENU
if "%prn_choice%"=="8" start printmanagement.msc & goto MENU_PRINTER
if "%prn_choice%"=="7" start "" control printers & goto MENU_PRINTER
if "%prn_choice%"=="6" goto PRN_CLEAR_SPOOLER
if "%prn_choice%"=="5" goto PRN_TEST_PAGE
if "%prn_choice%"=="4" goto PRN_TROUBLESHOOT
if "%prn_choice%"=="3" goto PRN_REMOVE
if "%prn_choice%"=="2" goto PRN_SET_DEFAULT
if "%prn_choice%"=="1" goto PRN_LIST

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_PRINTER

:PRN_LIST
cls
echo  ======================================================================================
echo   INSTALLED PRINTERS AND CONNECTION STATUS
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Printer | Select-Object Name, Type, DriverName, PortName, Shared, Default | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_PRINTER

:PRN_SET_DEFAULT
cls
echo  ======================================================================================
echo   SET DEFAULT SYSTEM PRINTER
echo  ======================================================================================
echo.
echo  Available Printers:
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Printer | Select-Object Name, Default | Format-Table -AutoSize"
echo.
set "def_prn="
set /p def_prn="  Enter EXACT printer name to set as default: "
if "%def_prn%"=="" goto MENU_PRINTER
powershell -NoProfile -ExecutionPolicy Bypass -Command "(New-Object -ComObject WScript.Network).SetDefaultPrinter('%def_prn%'); Write-Host ('  [+] Set ' + '%def_prn%' + ' as default printer!') -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_PRINTER

:PRN_REMOVE
cls
echo  ======================================================================================
echo   REMOVE AN INSTALLED PRINTER
echo  ======================================================================================
echo.
echo  Available Printers:
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Printer | Select-Object Name | Format-Table -AutoSize"
echo.
set "rm_prn="
set /p rm_prn="  Enter EXACT printer name to REMOVE: "
if "%rm_prn%"=="" goto MENU_PRINTER
echo  Removing printer '%rm_prn%'...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Remove-Printer -Name '%rm_prn%' -ErrorAction Stop; Write-Host ('  [+] Printer removed: ' + '%rm_prn%') -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_PRINTER

:PRN_TROUBLESHOOT
cls
echo  Launching Windows Printer Troubleshooter...
start msdt.exe /id PrinterDiagnostic
goto MENU_PRINTER

:PRN_TEST_PAGE
cls
echo  ======================================================================================
echo   PRINT WINDOWS PRINTER TEST PAGE
echo  ======================================================================================
echo.
echo  Sending test page command to default printer...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p = Get-CimInstance Win32_Printer | Where-Object { $_.Default -eq $true }; if ($p) { $p | Invoke-CimMethod -MethodName PrintTestPage | Out-Null; Write-Host ('  [+] Test page sent to default printer: ' + $p.Name) -ForegroundColor Green } else { Write-Host '  [-] No default printer detected.' -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_PRINTER

:PRN_CLEAR_SPOOLER
cls
echo  ======================================================================================
echo   CLEAR PRINT SPOOLER QUEUE
echo  ======================================================================================
echo.
echo  Stopping Print Spooler...
net stop spooler >nul 2>&1
del /q /f /s "%systemroot%\System32\Spool\Printers\*.*" >nul 2>&1
net start spooler >nul 2>&1
echo.
echo  [+] Print Spooler purged and restarted successfully!
echo.
echo  ======================================================================================
pause
goto MENU_PRINTER


:: ============================================================================
:: [12] REMOTE SUPPORT AND REMOTE MANAGEMENT CENTER
:: ============================================================================
:MENU_REMOTE
cls
color 0B
echo.
echo  ======================================================================================
echo                [12]  REMOTE SUPPORT AND REMOTE MANAGEMENT CENTER
echo  ======================================================================================
echo.
echo    [1]  Launch AnyDesk and Copy AnyDesk ID to Clipboard
echo    [2]  Launch RustDesk Remote Desktop
echo    [3]  Connect to Remote PC via Remote Desktop  (mstsc.exe)
echo    [4]  Send Wake-on-LAN (WoL) Magic Packet across Network
echo    [5]  Remote Computer Shutdown or Restart over Network
echo    [6]  View Active User and Remote RDP Sessions
echo    [7]  Enable Remote Desktop (RDP) on this PC  (with Firewall Rule)
echo    [8]  Disable Remote Desktop (RDP) on this PC
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "rem_choice="
set /p rem_choice="  Select an option [1-8 / B]: "

if /i "%rem_choice%"=="B" goto MAIN_MENU
if "%rem_choice%"=="8" goto REM_DISABLE_RDP
if "%rem_choice%"=="7" goto REM_ENABLE_RDP
if "%rem_choice%"=="6" goto REM_VIEW_SESSIONS
if "%rem_choice%"=="5" goto REM_REMOTE_SHUTDOWN
if "%rem_choice%"=="4" goto REM_WAKE_ON_LAN
if "%rem_choice%"=="3" goto REM_MSTSC
if "%rem_choice%"=="2" goto REM_RUSTDESK
if "%rem_choice%"=="1" goto REM_ANYDESK

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_REMOTE

:REM_ANYDESK
cls
echo  ======================================================================================
echo   LAUNCH ANYDESK AND RETRIEVE ANYDESK ID
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$adPaths = @('C:\Program Files (x86)\AnyDesk\AnyDesk.exe', 'C:\Program Files\AnyDesk\AnyDesk.exe', ($env:LOCALAPPDATA + '\AnyDesk\AnyDesk.exe')); $found = $false; foreach ($p in $adPaths) { if (Test-Path $p) { Start-Process $p; $found = $true; break } }; if (-not $found) { Write-Host '  AnyDesk not installed. Opening installer...' -ForegroundColor Yellow; Start-Process winget -ArgumentList 'install --id AnyDeskSoftwareGmbH.AnyDesk --accept-package-agreements --accept-source-agreements' -Wait }; $conf = ($env:APPDATA + '\AnyDesk\system.conf'); if (Test-Path $conf) { $id = (Get-Content $conf | Select-String 'ad.anynet.id=([0-9]+)' | ForEach-Object { $_.Matches.Groups[1].Value }); if ($id) { Set-Clipboard -Value $id; Write-Host ('  [+] AnyDesk ID: ' + $id + ' (COPIED TO CLIPBOARD!)') -ForegroundColor Green } }"
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE

:REM_RUSTDESK
cls
echo  Launching RustDesk Remote Desktop...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$rdPaths = @('C:\Program Files\RustDesk\rustdesk.exe', ($env:LOCALAPPDATA + '\RustDesk\rustdesk.exe')); $found = $false; foreach ($p in $rdPaths) { if (Test-Path $p) { Start-Process $p; $found = $true; break } }; if (-not $found) { Write-Host '  RustDesk not found. Launching Winget installer...' -ForegroundColor Yellow; Start-Process winget -ArgumentList 'install --id RustDesk.RustDesk --accept-package-agreements --accept-source-agreements' }"
goto MENU_REMOTE

:REM_MSTSC
cls
echo  ======================================================================================
echo   CONNECT TO REMOTE PC VIA REMOTE DESKTOP  (mstsc.exe)
echo  ======================================================================================
echo.
set "rdp_target="
set /p rdp_target="  Enter remote hostname or IP address: "
if "%rdp_target%"=="" goto MENU_REMOTE
start mstsc.exe /v:%rdp_target%
goto MENU_REMOTE

:REM_WAKE_ON_LAN
cls
echo  ======================================================================================
echo   SEND WAKE-ON-LAN (WoL) MAGIC PACKET
echo  ======================================================================================
echo.
set "wol_mac="
set /p wol_mac="  Enter destination MAC address [e.g. 00-11-22-33-44-55]: "
if "%wol_mac%"=="" goto MENU_REMOTE
echo.
echo  Sending magic packet to broadcast 255.255.255.255:9...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = '%wol_mac%' -replace '[:-]',''; $bytes = [byte[]](@(0xFF)*6 + (@($mac -split '(..)' | Where-Object {$_} | ForEach-Object {[Convert]::ToByte($_,16)}))*16); $client = New-Object System.Net.Sockets.UdpClient; $client.Connect([System.Net.IPAddress]::Broadcast, 9); $client.Send($bytes, $bytes.Length) | Out-Null; $client.Close(); Write-Host ('  [+] Magic packet sent for MAC: ' + '%wol_mac%') -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE

:REM_REMOTE_SHUTDOWN
cls
echo  ======================================================================================
echo   REMOTE COMPUTER SHUTDOWN OR RESTART OVER NETWORK
echo  ======================================================================================
echo.
set "rem_pc="
set /p rem_pc="  Enter remote computer name or IP: "
if "%rem_pc%"=="" goto MENU_REMOTE
echo.
echo    [1] Remote Restart
echo    [2] Remote Shutdown
echo    [B] Cancel
echo.
set "rs_act="
set /p rs_act="  Select action [1-2 / B]: "
if /i "%rs_act%"=="B" goto MENU_REMOTE
if "%rs_act%"=="1" shutdown /m \\%rem_pc% /r /t 30 /c "IT Support Remote Restart"
if "%rs_act%"=="2" shutdown /m \\%rem_pc% /s /t 30 /c "IT Support Remote Shutdown"
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE

:REM_VIEW_SESSIONS
cls
echo  ======================================================================================
echo   ACTIVE USER AND REMOTE RDP SESSIONS
echo  ======================================================================================
echo.
query session
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE

:REM_ENABLE_RDP
cls
echo  ======================================================================================
echo   ENABLE REMOTE DESKTOP (RDP) ON THIS PC
echo  ======================================================================================
echo.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 0 /f >nul 2>&1
netsh advfirewall firewall set rule group="remote desktop" new enable=Yes >nul 2>&1
echo  [+] Remote Desktop (RDP) has been ENABLED.
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE

:REM_DISABLE_RDP
cls
echo  ======================================================================================
echo   DISABLE REMOTE DESKTOP (RDP) ON THIS PC
echo  ======================================================================================
echo.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 1 /f >nul 2>&1
netsh advfirewall firewall set rule group="remote desktop" new enable=No >nul 2>&1
echo  [+] Remote Desktop (RDP) has been DISABLED.
echo.
echo  ======================================================================================
pause
goto MENU_REMOTE


:: ============================================================================
:: [13] BACKUP, SYNC AND SYSTEM RECOVERY CENTER
:: ============================================================================
:MENU_BACKUP
cls
color 0E
echo.
echo  ======================================================================================
echo                 [13]  BACKUP, SYNC AND SYSTEM RECOVERY CENTER
echo  ======================================================================================
echo.
echo    [1]  Instant ZIP Backup of User Desktop and Documents Folders
echo    [2]  Mirror / Synchronize Folders using Robocopy  (Fast and Resilient)
echo    [3]  Open Windows File History Configuration Panel
echo    [4]  Open Windows Backup and Restore  (Windows 7 Legacy Control Panel)
echo    [5]  Create an Instant System Restore Point
echo    [6]  Launch System Restore Wizard  (rstrui.exe)
echo    [7]  List All Available System Restore Points
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "bak_choice="
set /p bak_choice="  Select an option [1-7 / B]: "

if /i "%bak_choice%"=="B" goto MAIN_MENU
if "%bak_choice%"=="7" goto BAK_LIST_RESTORE
if "%bak_choice%"=="6" goto BAK_LAUNCH_RESTORE
if "%bak_choice%"=="5" goto BAK_CREATE_RESTORE
if "%bak_choice%"=="4" goto BAK_WIN_BACKUP
if "%bak_choice%"=="3" goto BAK_FILE_HISTORY
if "%bak_choice%"=="2" goto BAK_ROBOCOPY
if "%bak_choice%"=="1" goto BAK_ZIP_USER

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_BACKUP

:BAK_ZIP_USER
cls
echo  ======================================================================================
echo   INSTANT ZIP BACKUP OF USER DESKTOP AND DOCUMENTS FOLDERS
echo  ======================================================================================
echo.
echo  Creating timestamped ZIP archive of Desktop and Documents...
echo  This may take 1-3 minutes depending on folder size. Please wait...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ts = Get-Date -Format 'yyyyMMdd_HHmm'; $zipPath = Join-Path $env:USERPROFILE ('Desktop\Backup_' + $env:USERNAME + '_' + $ts + '.zip'); $tempDir = Join-Path $env:TEMP ('Bak_' + $ts); New-Item -ItemType Directory -Path $tempDir -Force | Out-Null; Copy-Item (Join-Path $env:USERPROFILE 'Desktop') (Join-Path $tempDir 'Desktop') -Recurse -Force -ErrorAction SilentlyContinue; Copy-Item (Join-Path $env:USERPROFILE 'Documents') (Join-Path $tempDir 'Documents') -Recurse -Force -ErrorAction SilentlyContinue; Compress-Archive -Path ($tempDir + '\*') -DestinationPath $zipPath -Force; Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue; Write-Host ('  [+] Backup successfully created at: ' + $zipPath) -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_BACKUP

:BAK_ROBOCOPY
cls
echo  ======================================================================================
echo   FAST DIRECTORY MIRROR / SYNCHRONIZE VIA ROBOCOPY
echo  ======================================================================================
echo.
set "rb_src="
set /p rb_src="  Enter Source Folder path: "
if "%rb_src%"=="" goto MENU_BACKUP
set "rb_dst="
set /p rb_dst="  Enter Destination Folder path: "
if "%rb_dst%"=="" goto MENU_BACKUP
echo.
echo  Synchronizing %rb_src% ==^> %rb_dst%...
robocopy "%rb_src%" "%rb_dst%" /E /ZB /R:2 /W:3 /NP /ETA
echo.
echo  [+] Robocopy sync finished!
echo.
echo  ======================================================================================
pause
goto MENU_BACKUP

:BAK_FILE_HISTORY
cls
echo  Opening Windows File History control panel...
start control.exe /name Microsoft.FileHistory
goto MENU_BACKUP

:BAK_WIN_BACKUP
cls
echo  Opening Windows Backup and Restore (Windows 7)...
start sdclt.exe
goto MENU_BACKUP

:BAK_CREATE_RESTORE
cls
echo  ======================================================================================
echo   CREATE INSTANT SYSTEM RESTORE POINT
echo  ======================================================================================
echo.
echo  Enabling System Restore on drive C: and creating restore point...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Enable-ComputerRestore -Drive 'C:\' -ErrorAction SilentlyContinue; Checkpoint-Computer -Description 'Bishojet_IT_Manual_Point' -RestorePointType 'MODIFY_SETTINGS'; Write-Host '  [+] Restore point created successfully!' -ForegroundColor Green"
echo.
echo  ======================================================================================
pause
goto MENU_BACKUP

:BAK_LAUNCH_RESTORE
cls
echo  Launching System Restore Wizard...
start rstrui.exe
goto MENU_BACKUP

:BAK_LIST_RESTORE
cls
echo  ======================================================================================
echo   ALL AVAILABLE SYSTEM RESTORE POINTS
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ComputerRestorePoint | Select-Object SequenceNumber, CreationTime, Description | Format-Table -AutoSize"
echo.
echo  ======================================================================================
pause
goto MENU_BACKUP


:: ============================================================================
:: [14] AGAMIRSOMOY NET ENTERPRISE CENTRAL HUB ^& WORKSTATION ONBOARDING
:: ============================================================================
:MENU_AGAMIRSOMOY
cls
color 0B
echo.
echo  ======================================================================================
echo         [14]  AGAMIRSOMOY NET ENTERPRISE CENTRAL HUB ^& WORKSTATION ONBOARDING
echo  ======================================================================================
echo    Central Server Gateway : http://agamirsomoy.local  (192.168.20.5)
echo    Fleet Infrastructure   : AgamirSomoy Net Unified Enterprise RMM, IT ^& HR Platform
echo  ======================================================================================
echo.
echo    [1]  Test AgamirSomoy Gateway Connectivity ^& Latency  (Ping ^& HTTP Check)
echo    [2]  1-Click Virtual Domain Join Engine  (join_virtual_domain.bat)
echo    [3]  Install / Verify Native Client Agent Daemon  (client\install.bat / agent.ps1)
echo    [4]  Trigger Instant Telemetry Heartbeat ^& Shift Attendance Check-In
echo    [5]  Force Immediate GPO ^& Compliance Policy Sync  (api/gpo_sync.php)
echo    [6]  Auto-Mount Departmental Network SMB Shares  (Z:, Y:, G:, X: Drives)
echo    [7]  Auto-Connect Department Corporate Network Printers  (api/printer_sync.php)
echo    [8]  1-Click IT Support Ticket Submission with Desktop Screenshot
echo    [9]  Upload Local BitLocker 48-Digit Key to Central Escrow Vault
echo    [10] Query Workstation Assigned Employee ^& Asset Tag from Server Registry
echo    [11] Launch Web Operations Center Dashboard in Browser  (admin/index.php)
echo.
echo    [B]  Back to Main Menu
echo  ======================================================================================
set "as_choice="
set /p as_choice="  Select an option [1-11 / B]: "

if /i "%as_choice%"=="B" goto MAIN_MENU
if "%as_choice%"=="11" goto AS_OPEN_DASHBOARD
if "%as_choice%"=="10" goto AS_QUERY_DEVICE
if "%as_choice%"=="9"  goto AS_SYNC_BITLOCKER
if "%as_choice%"=="8"  goto AS_SUBMIT_TICKET
if "%as_choice%"=="7"  goto AS_CONNECT_PRINTERS
if "%as_choice%"=="6"  goto AS_MOUNT_SHARES
if "%as_choice%"=="5"  goto AS_SYNC_GPO
if "%as_choice%"=="4"  goto AS_PUSH_TELEMETRY
if "%as_choice%"=="3"  goto AS_INSTALL_AGENT
if "%as_choice%"=="2"  goto AS_JOIN_DOMAIN
if "%as_choice%"=="1"  goto AS_TEST_GW

echo.
echo  [!] Invalid selection.
timeout /t 2 >nul
goto MENU_AGAMIRSOMOY

:AS_TEST_GW
cls
echo  ======================================================================================
echo   TEST AGAMIRSOMOY GATEWAY CONNECTIVITY ^& LATENCY
echo  ======================================================================================
echo.
echo  [1/2] Pinging Core Server IP (192.168.20.5)...
ping 192.168.20.5 -n 4
echo.
echo  [2/2] Testing HTTP Connection to http://agamirsomoy.local...
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $sw=[System.Diagnostics.Stopwatch]::StartNew(); $r = Invoke-WebRequest -Uri 'http://agamirsomoy.local' -TimeoutSec 5 -UseBasicParsing; $sw.Stop(); Write-Host ('  [+] HTTP Status: ' + $r.StatusCode + ' (' + $r.StatusDescription + ') | Latency: ' + $sw.ElapsedMilliseconds + 'ms') -ForegroundColor Green } catch { Write-Host '  [-] HTTP connection to agamirsomoy.local failed. Trying localhost...' -ForegroundColor Yellow; try { $r2 = Invoke-WebRequest -Uri 'http://localhost' -TimeoutSec 5 -UseBasicParsing; Write-Host ('  [+] Localhost Status: ' + $r2.StatusCode) -ForegroundColor Green } catch { Write-Host ('  [-] Error: ' + $_.Exception.Message) -ForegroundColor Red } }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_JOIN_DOMAIN
cls
echo  ======================================================================================
echo   1-CLICK VIRTUAL DOMAIN JOIN ENGINE
echo  ======================================================================================
echo.
echo  Searching for join_virtual_domain.bat...
set "JOIN_BAT="
if exist "%~dp0client\join_virtual_domain.bat" set "JOIN_BAT=%~dp0client\join_virtual_domain.bat"
if exist "%~dp0join_virtual_domain.bat"        set "JOIN_BAT=%~dp0join_virtual_domain.bat"
if exist "C:\xampp\htdocs\client\join_virtual_domain.bat" set "JOIN_BAT=C:\xampp\htdocs\client\join_virtual_domain.bat"

if not "%JOIN_BAT%"=="" (
    echo  [+] Found: %JOIN_BAT%
    echo  Launching Domain Join script with Administrator privileges...
    start "" "%JOIN_BAT%"
) else (
    echo  [-] join_virtual_domain.bat not found in default paths.
    echo      Attempting native PowerShell domain setup...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "if (Test-Path 'C:\xampp\htdocs\client\join_domain.ps1') { & 'C:\xampp\htdocs\client\join_domain.ps1' } else { Write-Host 'Domain script missing.' -ForegroundColor Red }"
)
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_INSTALL_AGENT
cls
echo  ======================================================================================
echo   INSTALL / VERIFY NATIVE CLIENT AGENT DAEMON
echo  ======================================================================================
echo.
echo  Checking Scheduled Task 'AgamirSomoy Agent'...
schtasks /query /tn "AgamirSomoy Agent" >nul 2>&1
if %errorlevel% equ 0 (
    echo  [+] Scheduled Task 'AgamirSomoy Agent' is INSTALLED and ACTIVE!
    echo.
    echo  Checking running agent instances:
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Process -Name powershell -EA SilentlyContinue | Where-Object { $_.CommandLine -like '*agent.ps1*' } | Select-Object Id, ProcessName, StartTime | Format-Table -AutoSize"
) else (
    echo  [!] Agent task not found. Installing now...
    if exist "%~dp0client\install.bat" (
        call "%~dp0client\install.bat"
    ) elseif exist "C:\xampp\htdocs\client\install.bat" (
        call "C:\xampp\htdocs\client\install.bat"
    ) else (
        echo  [-] install.bat not found.
    )
)
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_PUSH_TELEMETRY
cls
echo  ======================================================================================
echo   TRIGGER INSTANT TELEMETRY HEARTBEAT ^& ATTENDANCE CHECK-IN
echo  ======================================================================================
echo.
echo  Gathering system telemetry and posting to Central Server...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1).MacAddress; $ip = (Get-NetIPAddress -AddressFamily IPv4 -InterfaceAlias (Get-NetAdapter | Where-Object {$_.Status -eq 'Up'}).Name | Where-Object {$_.IPAddress -notlike '127*' -and $_.IPAddress -notlike '169*'}).IPAddress | Select-Object -First 1; $cpu = (Get-CimInstance Win32_Processor).LoadPercentage; $ram = [math]::Round(((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize - (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory) / (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize * 100); $d = Get-PSDrive C; $df = [math]::Round($d.Free/1GB, 1); $dt = [math]::Round(($d.Used+$d.Free)/1GB, 1); $body = @{ mac_address=$mac; ip_address=$ip; host_name=$env:COMPUTERNAME; username=$env:USERNAME; cpu_usage=$cpu; ram_usage=$ram; disk_free_gb=$df; disk_total_gb=$dt; os_version=((Get-CimInstance Win32_OperatingSystem).Caption); agent_version='2.0.0' } | ConvertTo-Json -Compress; $url = 'http://127.0.0.1/api/telemetry.php'; try { $r = Invoke-RestMethod -Uri $url -Method Post -Body $body -Headers @{'Content-Type'='application/json';'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; Write-Host ('  [+] Telemetry Accepted! Response: ' + ($r | ConvertTo-Json -Compress)) -ForegroundColor Green; Write-Host '  [+] Shift-Aware Attendance check-in recorded for ' $env:USERNAME -ForegroundColor Cyan } catch { Write-Host ('  [-] Failed to push telemetry: ' + $_.Exception.Message) -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_SYNC_GPO
cls
echo  ======================================================================================
echo   FORCE IMMEDIATE GPO ^& COMPLIANCE POLICY SYNC
echo  ======================================================================================
echo.
echo  Querying Central Server for effective GPO policies...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1).MacAddress; $url = 'http://127.0.0.1/api/gpo_sync.php?mac=' + [uri]::EscapeDataString($mac); try { $r = Invoke-RestMethod -Uri $url -Method Get -Headers @{'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; Write-Host ('  [+] GPO Policy Retrieved: ' + ($r | ConvertTo-Json -Compress)) -ForegroundColor Green; if ($r.effective_gpo) { Write-Host ('  USB Mode: ' + $r.effective_gpo.usb_storage_mode); Write-Host ('  Lock Screen Timeout: ' + $r.effective_gpo.inactivity_timeout_mins + ' mins') } } catch { Write-Host ('  [-] Error: ' + $_.Exception.Message) -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_MOUNT_SHARES
cls
echo  ======================================================================================
echo   AUTO-MOUNT DEPARTMENTAL NETWORK SMB SHARES
echo  ======================================================================================
echo.
echo  Querying drive mappings for current employee...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1).MacAddress; $url = 'http://127.0.0.1/api/drive_mapping.php?mac=' + [uri]::EscapeDataString($mac) + '&username=' + [uri]::EscapeDataString($env:USERNAME); try { $r = Invoke-RestMethod -Uri $url -Method Get -Headers @{'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; if ($r.drives) { foreach($d in $r.drives){ Write-Host ('  Mounting: ' + $d.drive_letter + ' => ' + $d.unc_path); Start-Process 'net.exe' -ArgumentList ('use ' + $d.drive_letter + ' \"' + $d.unc_path + '\" /persistent:yes') -NoNewWindow -Wait } Write-Host '  [+] Drives mounted successfully!' -ForegroundColor Green } else { Write-Host '  No drives assigned for this department.' -ForegroundColor Yellow } } catch { Write-Host ('  [-] Error: ' + $_.Exception.Message) -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_CONNECT_PRINTERS
cls
echo  ======================================================================================
echo   AUTO-CONNECT DEPARTMENT CORPORATE NETWORK PRINTERS
echo  ======================================================================================
echo.
echo  Querying assigned printers from Print Server...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1).MacAddress; $url = 'http://127.0.0.1/api/printer_sync.php?mac=' + [uri]::EscapeDataString($mac); try { $r = Invoke-RestMethod -Uri $url -Method Get -Headers @{'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; if ($r.printers) { foreach($p in $r.printers){ Write-Host ('  Connecting printer: ' + $p.printer_name + ' (' + $p.unc_path + ')'); try { Add-PrinterConnection -ConnectionName $p.unc_path -ErrorAction Stop; Write-Host '    [+] Connected!' -ForegroundColor Green } catch { Write-Host ('    [-] Could not connect: ' + $_.Exception.Message) -ForegroundColor Yellow } } } else { Write-Host '  No printers assigned for this department.' -ForegroundColor Yellow } } catch { Write-Host ('  [-] Error: ' + $_.Exception.Message) -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_SUBMIT_TICKET
cls
echo  ======================================================================================
echo   1-CLICK IT SUPPORT TICKET SUBMISSION
echo  ======================================================================================
echo.
if exist "%~dp0client\submit_ticket.bat" (
    start "" "%~dp0client\submit_ticket.bat"
) elseif exist "C:\xampp\htdocs\client\submit_ticket.bat" (
    start "" "C:\xampp\htdocs\client\submit_ticket.bat"
) elseif exist "%~dp0client\ticket_gui.html" (
    start "" "%~dp0client\ticket_gui.html"
) else (
    echo  Opening Web Support Ticket Portal...
    start http://agamirsomoy.local/portal/tickets.php
)
echo  [+] Support Ticket Form opened!
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_SYNC_BITLOCKER
cls
echo  ======================================================================================
echo   UPLOAD LOCAL BITLOCKER 48-DIGIT KEY TO CENTRAL ESCROW VAULT
echo  ======================================================================================
echo.
echo  Reading local BitLocker recovery key for Drive C:...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$v = Get-BitLockerVolume -MountPoint C: -EA SilentlyContinue; if ($v) { $recKey = ($v.KeyProtector | Where-Object { $_.KeyProtectorType -eq 'RecoveryPassword' }).RecoveryPassword; if ($recKey) { Write-Host ('  Found Key: ' + $recKey.Substring(0, 15) + '-...'); $mac = (Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | Select-Object -First 1).MacAddress; $body = @{ mac_address=$mac; host_name=$env:COMPUTERNAME; bitlocker_status='Encrypted'; recovery_key=$recKey; defender_status='Active' } | ConvertTo-Json -Compress; try { $r = Invoke-RestMethod -Uri 'http://127.0.0.1/api/compliance_sync.php' -Method Post -Body $body -Headers @{'Content-Type'='application/json';'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; Write-Host '  [+] BitLocker Key successfully backed up to Central Escrow Vault!' -ForegroundColor Green } catch { Write-Host ('  [-] Upload failed: ' + $_.Exception.Message) -ForegroundColor Red } } else { Write-Host '  No 48-digit numerical recovery password found on volume C:.' -ForegroundColor Yellow } } else { Write-Host '  Drive C: is not protected by BitLocker.' -ForegroundColor Yellow }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_QUERY_DEVICE
cls
echo  ======================================================================================
echo   QUERY WORKSTATION ASSIGNED EMPLOYEE ^& ASSET TAG
echo  ======================================================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$mac = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1).MacAddress; Write-Host ('  Querying Central Database for MAC: ' + $mac); try { $r = Invoke-RestMethod -Uri ('http://127.0.0.1/api/telemetry.php') -Method Post -Body (@{mac_address=$mac; host_name=$env:COMPUTERNAME} | ConvertTo-Json) -Headers @{'Content-Type'='application/json';'X-Agent-Token'='AgamirAgentSecureToken2026!'} -TimeoutSec 6; Write-Host ('  Workstation Node : ' + $env:COMPUTERNAME) -ForegroundColor Cyan; Write-Host ('  Current IP       : ' + (Get-NetIPAddress -AddressFamily IPv4 -InterfaceAlias (Get-NetAdapter | Where-Object {$_.Status -eq 'Up'}).Name | Where-Object {$_.IPAddress -notlike '127*' -and $_.IPAddress -notlike '169*'}).IPAddress) -ForegroundColor Cyan; Write-Host '  [+] Workstation registered in Central AgamirSomoy Operations Fleet!' -ForegroundColor Green } catch { Write-Host ('  [-] Query failed: ' + $_.Exception.Message) -ForegroundColor Red }"
echo.
echo  ======================================================================================
pause
goto MENU_AGAMIRSOMOY

:AS_OPEN_DASHBOARD
cls
echo  Opening AgamirSomoy Web Operations Center in default browser...
start http://agamirsomoy.local/admin/
goto MENU_AGAMIRSOMOY


:EXIT_TOOLKIT
cls
echo.
echo  ======================================================================================
echo   Thank you for using All-in-One IT Support ^& AgamirSomoy Enterprise Toolkit v6.0
echo.
echo   Prepared by  : Bishojet Chandra Nath  ^|  Executive IT
echo   Organization : Agamir Somoy IT Department
echo  ======================================================================================
echo.
timeout /t 3 >nul
exit /B

