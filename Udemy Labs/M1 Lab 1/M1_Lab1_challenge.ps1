# M1_Lab1_challenge.ps1

#check the status of the 'spooler' service and starts or stops it accordingly.
$service = Get-Service -Name 'spooler'
if ($service.Status -eq 'Running') {
    Write-Host "The service 'spooler' is running. Stopping the service..." -ForegroundColor Green
    $service | Stop-Service
    Write-Host "Service 'spooler' status: $($service.Status)" -ForegroundColor Green
} else {
    Write-Host "The service 'spooler' is not running. Starting the service..." -ForegroundColor Yellow
    $service | Start-Service
    Write-Host "Service 'spooler' status: $($service.Status)" -ForegroundColor Green
}

#use the get-disk command to get the c drive disk number and store it in a variable
$diskNumber = (Get-Disk | Where-Object { $_.IsBoot -eq $true }).Number
write-Host "The disk number for the C: drive is: $diskNumber" -ForegroundColor Cyan

#use the get-volume command to get the c drive volume information and display it in a table format
get-volume -DriveLetter C | Select-Object -Property DriveLetter, FileSystem, Size, SizeRemaining | Format-Table -AutoSize

#create a new local user account with no password, . Also, set the account to never expire.
New-localuser -Name "testUser" -NoPassword -FullName "Test User" -Description "Test user for lab" -AccountNeverExpires

#remove the user account created in the previous step.
Remove-LocalUser -Name "testUser"