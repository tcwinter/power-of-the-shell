
$params = @{
    Path              = '.\PDQ\PDQ.psd1'
    RootModule        = 'PDQ.psm1'
    ModuleVersion     = '0.1.0'
    Author            = 'Thomas Winter'
    Description       = 'CLI wrapper for accessing PDQ Inventory data'
    PowerShellVersion = '7.6'
    FunctionsToExport = @()
    AliasesToExport   = @()
    CmdletsToExport   = @()
    VariablesToExport = @()
}
New-ModuleManifest @params
