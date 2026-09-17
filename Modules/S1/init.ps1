$params = @{
    Path              = '.\S1\S1.psd1'
    RootModule        = 'S1.psm1'
    ModuleVersion     = '0.1.0'
    Author            = 'Thomas Winter'
    Description       = 'CLI wrapper for the S1 API'
    PowerShellVersion = '7.6'
    FunctionsToExport = @()
    AliasesToExport   = @()
    CmdletsToExport   = @()
    VariablesToExport = @()
}
New-ModuleManifest @params
