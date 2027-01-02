# Connect to other command
$commandFiles = Get-ChildItem -Path "$PSScriptRoot\commands\*.ps1" -ErrorAction SilentlyContinue
foreach ($file in $commandFiles) {
    try { . $file.FullName } 
    catch { Write-Error "Gagal Memuat Fungsi Dari $($file.FullName)" }
}

# Connect to storage
. (Join-Path $PSScriptRoot '.\helper\storage.ps1')

# Export All Command Function
Export-ModuleMember -Function weblocker-init -Alias wbi
Export-ModuleMember -Function weblocker-start -Alias wbs
Export-ModuleMember -Function weblocker-restart -Alias wbr
Export-ModuleMember -Function weblocker-teardown -Alias wbt

Export-ModuleMember -Function weblocker-update -Alias wbu
Export-ModuleMember -Function weblocker-get -Alias wbg
Export-ModuleMember -Function weblocker-del -Alias wbd
Export-ModuleMember -Function weblocker-add -Alias wba