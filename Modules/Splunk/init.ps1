$params = @{
    Path              = '.\Splunk\Splunk.psd1'
    RootModule        = 'Splunk.psm1'
    ModuleVersion     = '0.1.0'
    Author            = 'Thomas Winter'
    Description       = 'CLI wrapper for the Splunk API'
    PowerShellVersion = '7.6'
    FunctionsToExport = @()
    AliasesToExport   = @()
    CmdletsToExport   = @()
    VariablesToExport = @()
}
New-ModuleManifest @params
