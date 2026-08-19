#create a directory called mydir
md -Force ./mydir | out-null
#another way of doing the same thing
New-Item -Force -Path ./mydir -ItemType Directory | out-null

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create 2 jpg files
new-item -Force mydir/1.jpg, mydir/2.jpg

#remove all files in mydir
rm -Force .\mydir\*
#another way of doing the same thing
Get-ChildItem -Path .\mydir\ | Remove-Item

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create 2 jpg files
new-item -Force mydir/1.jpg, mydir/2.jpg

#remove all text files in mydir
rm -Force .\mydir\*txt
#another way of doing the same thing
Get-ChildItem -Path .\mydir\ -Filter *.txt | Remove-Item
#another way of doing the same thing using Extension property
Get-ChildItem -Path .\mydir\ | Where-Object { $_.Extension -eq '.txt' } | Remove-Item

#create 2 text files
new-item -Force mydir/1.txt, mydir/2.txt

#create a directory called Moved
md -Force ./Moved | out-null

#move all txt files in mydir to a directory called Moved
Move-Item -Force .\mydir\*txt .\Moved\
#another way of doing the same thing
Get-ChildItem -Path .\mydir\ -Filter *.txt | Move-Item -Force -Destination .\Moved\
#another way of doing the same thing using Extension property
Get-ChildItem -Path .\mydir\ | Where-Object { $_.Extension -eq '.txt' } | Move-Item -Force -Destination .\Moved\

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

#list the first 100 processes on the system and sort them by CPU usage
Get-Process | Sort-Object CPU -Descending | Select-Object -First 100

#list the first 100 processes on the system and sort them by CPU usage and display only the ProcessName, CPU, and ID properties
Get-Process | Sort-Object CPU -Descending | Select-Object -First 100 -Property ProcessName, CPU, ID

#list the processes that has less than 100 handles
Get-Process | Where-Object { $_.Handles -lt 100 }