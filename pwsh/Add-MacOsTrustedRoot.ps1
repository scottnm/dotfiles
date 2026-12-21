[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$CertPath
)

sudo security `
    add-trusted-cert -d `
    -r trustRoot `
    -k /Library/Keychains/System.keychain `
    $CertPath

