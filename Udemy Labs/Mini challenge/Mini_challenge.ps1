#create a directory called mydir
md -Force ./mydir | out-null

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create 2 jpg files
new-item -Force mydir/1.jpg, mydir/2.jpg

#remove all files in mydir
rm -Force .\mydir\*

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create 2 jpg files
new-item -Force mydir/1.jpg, mydir/2.jpg

#remove all text files in mydir
rm -Force .\mydir\*txt

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create a directory called Moved
md -Force ./Moved | out-null

#move all txt files in mydir to a directory called Moved
Move-Item -Force .\mydir\*txt .\Moved\

#create 2 sale users
'User1', 'User2' | ForEach-Object { New-localuser -Name $_ -NoPassword -FullName $_ -Description "Sales" -AccountNeverExpires }
Get-LocalUser

#create 2 support users
'User3', 'User4' | ForEach-Object { New-localuser -Name $_ -NoPassword -FullName $_ -Description "Support" -AccountNeverExpires }
Get-LocalUser

#disable all users with the description of Sales and change their description to Disabled
Get-LocalUser | Where-Object { $_.Description -eq 'Sales' } | ForEach-Object { Disable-LocalUser -name $PSItem; $_ | Set-LocalUser -Description "Disabled" }
Get-LocalUser

#list the first 100 processes on the system
Get-Process | Select-Object -First 100