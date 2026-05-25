# AD User Termination Script
*This script is for a lab environment and meant for learning purposes only*

## What does it do
Reads a CSV file of terminated users and does the following for each one:

Disables their Active Directory account
Adds a note to the AD account with the reason and date it was disabled
Moves the account to the Terminated OU
(Optionally) Sends an email notification to HR — currently commented out

## What does it solve
Doing this manually for every offboarding is tedious and easy to miss a step. This script runs through the whole checklist in one go so you don't have to click around AD for each user.


## Who's it for
Sysadmins or IT folks handling user offboarding in a Windows/Active Directory environment. Probably more useful in smaller setups where there's no fancy ITSM tool doing this automatically.

## Requirements
PowerShell with the ActiveDirectory module (comes with RSAT)
- A `$cred` variable set before running — the script assumes you've already defined your credentials (e.g. via Get-Credential)
` A CSV file at C:\Logs\terminated.csv with at least these columns:

```
SamAccountName,Reason
jdoe,resigned
asmith,terminated
```

The Terminated OU must already exist: ou=Terminated,dc=lab,dc=local <— update this to match your actual domain

## Warning
- No dry-run mode. It will immediately disable and move accounts the moment you run it. Test with a dummy user first.
- The email part (Send-MailMessage) is commented out — if you uncomment it, fill in real SMTP settings or it'll just error out.
- The `$cred` variable is referenced throughout but never defined in the script. Make sure you set it beforehand.
- The target OU path is hardcoded for a lab domain (dc=lab,dc=local). Change it before using.

## Limitations
- No logging — if something fails mid-loop, you won't have a record of what ran and what didn't
- No error handling (try/catch), so one bad entry in the CSV could stop the whole thing
- Only moves users to one fixed OU — no flexibility if different departments have different offboarding destinations
- Email notification is basic and not fully wired up yet
