
function Get-ScytherSystemSnapshot {
    [CmdletBinding()] # telemetria de CPU, RAM e Energia
    param()

    $os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction SilentlyContinue
    $cpu = Get-CimInstance -ClassName Win32_Processor -ErrorAction SilentlyContinue | Select-Object -First 1
    $battery = Get-CimInstance -ClassName Win32_Battery -ErrorAction SilentlyContinue

    $totalRamGB = if ($os) { [math]::Round($os.TotalVisibleMemorySize / 1MB, 2) } else { 0 }
    $freeRamGB  = if ($os) { [math]::Round($os.FreePhysicalMemory / 1MB, 2) } else { 0 }
    $usedRamPct = if ($totalRamGB -gt 0) { [math]::Round((($totalRamGB - $freeRamGB) / $totalRamGB) * 100, 1) } else { 0 }

    $onBattery = $false
    if ($battery) {
        $statusCode = ($battery | Select-Object -First 1).BatteryStatus
        $onBattery = ($statusCode -eq 1)
    }

    [PSCustomObject]@{
        OSName        = if ($os) { $os.Caption.Trim() } else { "Windows" }
        OSBuild       = if ($os) { $os.BuildNumber } else { "Unknown" }
        CPUName       = if ($cpu) { $cpu.Name.Trim() } else { "Unknown CPU" }
        CPUCores      = if ($cpu) { $cpu.NumberOfCores } else { 0 }
        CPUThreads    = if ($cpu) { $cpu.numberoflogicalprocessors } else { 0 }
        TotalRAM_GB   = $totalRamGB
        FreeRAM_GB    = $freeRamGB
        UsedRAM_Pct   = $usedRamPct
        HasBattery    = [bool]$battery
        OnBattery     = $onBattery
    }
}

Export-ModuleMember -Function Get-ScytherSystemSnapshot
function Get-ScytherStorageHealth {
    [CmdletBinding()]
    param()

    $disks = Get-PhysicalDisk -ErrorAction SilentlyContinue

    foreach ($disk in $disks) {
        $counter = Get-StorageReliabilityCounter -PhysicalDisk $disk -ErrorAction SilentlyContinue  # SSD/HDD e saude do armazenamento

        [PSCustomObject]@{
            DeviceId      = $disk.DeviceId
            FriendlyName  = $disk.FriendlyName.Trim()
            MediaType     = $disk.MediaType
            BusType       = $disk.BusType
            Size_GB       = [math]::Round($disk.Size / 1GB, 1)
            HealthStatus  = $disk.HealthStatus
            Temp_C        = if ($counter) { $counter.Temperature } else { $null }
            Wear_Pct      = if ($counter) { $counter.Wear } else { $null }
        }
    }
}

Export-ModuleMember -Function Get-ScytherSystemSnapshot, Get-ScytherStorageHealth
function Get-ScytherHealthReport {
    [CmdletBinding()]
    param(  # diagnostico e regras adaptativas de desempenho
        [ValidateSet("CleanOnly", "SafeWork", "GamingPerformance")]
        [string]$TargetProfile = "SafeWork"
    )

    $snapshot = Get-ScytherSystemSnapshot
    $disks    = @(Get-ScytherStorageHealth)

    $systemDisk = $disks | Where-Object { $_.DeviceId -eq 0 } | Select-Object -First 1
    if (-not $systemDisk) { $systemDisk = $disks | Select-Object -First 1 }

    $alerts = New-Object System.Collections.Generic.List[string]
    $recommendations = New-Object System.Collections.Generic.List[string]

    if ($snapshot.UsedRAM_Pct -ge 85) {
        $alerts.Add("Uso elevado de RAM ($($snapshot.UsedRAM_Pct)%). Evite acumular processos em segundo plano antes de otimizar.")
    }

    foreach ($d in $disks) {
        if ($d.HealthStatus -and $d.HealthStatus -ne "Healthy") {
            $alerts.Add("Disco '$($d.FriendlyName)' reportou status '$($d.HealthStatus)'. Priorize o backup antes de mexer no sistema.")
        }
        if ($null -ne $d.Temp_C -and $d.Temp_C -ge 75) {
            $alerts.Add("Temperatura alta no disco '$($d.FriendlyName)' ($($d.Temp_C) C). Verifique fluxo de ar ou dissipacao do calor.")
        }
    }

    $shouldDisableSysMain = ($TargetProfile -eq "GamingPerformance") -and ($systemDisk.MediaType -eq "HDD")
    $canApplyHighPower    = -not $snapshot.OnBattery

    if ($TargetProfile -eq "GamingPerformance") {
        if ($systemDisk.MediaType -ne "HDD") {
            $recommendations.Add("Disco principal nao e HDD ($($systemDisk.MediaType)): manter SysMain ativo preserva o pre-carregamento em SSD/NVMe.")
        } else {
            $recommendations.Add("Disco principal e HDD: desativar SysMain pode reduzir gargalo de I/O em jogos.")
        }

        if ($snapshot.OnBattery) {
            $recommendations.Add("Sistema na bateria: evite o plano de alto desempenho agressivo para nao comprometer autonomia.")
        }
    }

    [PSCustomObject]@{
        TargetProfile        = $TargetProfile
        System               = "$($snapshot.OSName) (Build $($snapshot.OSBuild))"
        CPU                  = "$($snapshot.CPUName) [$($snapshot.CPUCores)C/$($snapshot.CPUThreads)T]"
        RAM                  = "$($snapshot.FreeRAM_GB) GB livres de $($snapshot.TotalRAM_GB) GB ($($snapshot.UsedRAM_Pct)% usado)"
        PrimaryStorage       = if ($systemDisk) { "$($systemDisk.FriendlyName) ($($systemDisk.MediaType) - $($systemDisk.HealthStatus))" } else { "Nao detectado" }
        OnBattery            = $snapshot.OnBattery
        DisableSysMain       = $shouldDisableSysMain
        AllowHighPowerPlan   = $canApplyHighPower
        Alerts               = @($alerts)
        Recommendations      = @($recommendations)
    }
}

Export-ModuleMember -Function Get-ScytherSystemSnapshot, Get-ScytherStorageHealth, Get-ScytherHealthReport
