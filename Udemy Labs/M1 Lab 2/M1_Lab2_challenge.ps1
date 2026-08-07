#1
Get-Service | Where-Object { $PSItem.Status -eq 'Running' }

#2
Get-Service | Where-Object { $PSItem.Name -eq 'Spooler' }

#3
Get-Service | Get-Member

#4
'Bobby', 'Sandra' | ForEach-Object { New-localuser -Name $_ -NoPassword -FullName $_ -Description "Test user for lab" -AccountNeverExpires }
Get-LocalUser

#5
Get-LocalUser | Where-Object { $PSItem.Enabled -eq $True }

#6
Get-LocalUser | Where-Object { $PSItem.Enabled -eq $True } | Out-File -FilePath './enabled_users.txt'

#7
Get-LocalUser | Where-Object { $PSItem.Enabled -eq $True } | Export-Csv -Path './enabled_users.csv' -NoTypeInformation

#8
Get-LocalUser | Where-Object { $PSItem.Enabled -eq $True } | Select-Object -Property name,enabled,description | Export-Csv -Path './enabled_users_formated.csv' -NoTypeInformation

#9 remove the Bobby and Sandra users
'Bobby', 'Sandra' | ForEach-Object { Remove-LocalUser -name $PSItem }
Get-LocalUser