# import csv -> disable ad account -> add comment to user account with date of termination -> 
# move user account to the terminated ou -> email the user's manager


$terminatedUsers = Import-Csv -Path C:\Logs\terminated.csv
#$terminatedUsers = Get-ADUser -identity testuser01 -Credential $cred
$date = (get-date -format 'yyyy-MM-dd')

foreach ($user in $terminatedUsers) {

    # CSV Values
    $accountname = $user.SamAccountName
    $reason = $user.Reason
    
    # Fetch  AD $userDN
    $adUser = Get-ADUser -Identity $accountName `
        -Properties DistinguishedName `
        -Credential $cred
    $userDN = $adUser.DistinguishedName

    # Disable AD Account
    Disable-ADAccount `
        -Identity $accountName `
        -Credential $cred

    # AD Modifiation parameters
    $userParams = @{
        Identity   = $accountName
        Add        = @{info = "$reason, account is disabled on $date" }
        Credential = $cred
    }

    # Move Paramters
    $moveParams = @{
        Identity   = $userDN
        TargetPath = "ou=Terminated,dc=lab,dc=local"
        Credential = $cred
    }

    # Email Parameters (sremove it after the lab)
    $emailParams = @{
        From    = "Admin <admin@tesmail.com>"
        To      = "HR <hr@testmail.com>"
        Subject = "User Account: $accountName Terminated"
        Body    = "The user account for $accountName has been terminated on $date."
    }

    # Action Block
    Set-ADUser @userParams
    Move-ADObject @moveParams
    #send-emailmessage @emailParams
}

<# sample csv format
SamAccountName,Reason
tess,resigned
test,terminated
#>
