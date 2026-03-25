<#PART A, HERE I CREATED THE VARIABLES#>
$Name ="Steven Saavedra"
$CpuThreshold = 100
$ProcessList = Get-Process
$HighCPU = $ProcessList | Where-Object { $_.CPU -gt $CpuThreshold } <#PART B, HERE I FILTER THE PROCESSES USING A CONDITION#>

Write-Host "---------------------Process Monitor-----------------------------"
Write-Host "Part A: Variable Creation"
Write-Host "CPU Threshold: $CpuThreshold"
write-host "Name: $Name"
<#PART B, FILTERED PROCESSES#>
Write-Host "PART B: Processes exceeding CPU threshold:"
$HighCPU | Format-Table Name, CPU -AutoSize
<#PART C, HERE I USE THE CONDITIONAL I CREATED BEFORE FOR PRINTING THE WARNING #>
Write-Host "PART C: processes exceeding CPU threshold:"
if ($HighCPU) {
    Write-Host "WARNING: Processes exceeding CPU threshold detected."
    $HighCPU | Sort-Object CPU -Descending
    <#PART B, HERE THEY ARE SORTED#>
    <# Action to perform if the condition is true #>
} else{
    Write-Host "System operating normally."
}
<#PART D, LOOPING#>
Write-Host "PART D: Detailed information for processes exceeding CPU threshold:"
foreach ($Process in $HighCPU) {
    Write-Host "Process Name: $($Process.Name), CPU Usage: $($Process.CPU)"
}
