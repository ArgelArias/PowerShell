#put "Enabled Account" in the description field of all enabled local accounts
Get-LocalUser | Where-Object { $PSItem.Enabled -eq $True } | Set-LocalUser -Description "Enabled Account"

#print out the local accounts that have "Enabled Account" in the description field
Get-LocalUser | Where-Object { $PSItem.Description -eq 'Enabled Account' }

#print out the local accounts that have "Enabled Account" in the description field and output to a text file
Get-LocalUser | Where-Object { $PSItem.Description -eq 'Enabled Account' } | Out-File -FilePath ".\EnabledAccounts.txt"