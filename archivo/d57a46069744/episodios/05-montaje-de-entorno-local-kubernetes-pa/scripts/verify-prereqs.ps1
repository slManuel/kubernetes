Write-Host "=== Verificación de requisitos para Kubernetes local (Windows) ===" -ForegroundColor Cyan

# 1. CPU (mínimo 2 núcleos)
$cpuCount = (Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors
Write-Host "[CPU] Procesadores lógicos detectados: $cpuCount (mínimo recomendado: 2)"

# 2. RAM libre (mínimo 2 GB)
$os = Get-CimInstance Win32_OperatingSystem
$freeRamGB = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
Write-Host "[RAM] Memoria física libre: $freeRamGB GB (mínimo requerido: 2 GB)"

# 3. Espacio en disco libre (mínimo 20 GB)
$driveLetter = ($env:SystemDrive).TrimEnd(':')
$drive = Get-PSDrive -Name $driveLetter
$freeDiskGB = [math]::Round($drive.Free / 1GB, 2)
Write-Host "[Disco] Espacio libre en $($env:SystemDrive): $freeDiskGB GB (mínimo requerido: 20 GB)"

# 4. Virtualización / WSL
$virt = (Get-CimInstance Win32_Processor | Select-Object -First 1).VirtualizationFirmwareEnabled
$hypervisor = (Get-CimInstance Win32_ComputerSystem).HypervisorPresent
Write-Host "[Virtualización] Firmware habilitado: $virt | Hypervisor activo: $hypervisor"

# 5. Herramientas instaladas
Write-Host "`n=== Estado de herramientas ===" -ForegroundColor Cyan
foreach ($cmd in @("wsl", "docker", "kubectl", "minikube", "kind")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        Write-Host "[OK] $cmd -> $($found.Source)" -ForegroundColor Green
    } else {
        Write-Host "[PENDIENTE] $cmd no encontrado en PATH" -ForegroundColor Yellow
    }
}
