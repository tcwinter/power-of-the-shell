Modules in powershell are very handy. 

They're essentially libraries that give you access to commands, which can allow you to script out processes or for use at cli. 
Commands are better than trying to reference a file path all the time. 

## Automatic Availability
Once you have a module in your modules directory you are able to use the exported commands from the module no matter what your current directory is. Modules can be used to build commands primarily for use in scripts but also CLI utilities. They're reusable, so script writing becomes simpler. The more common modules directories:

C:/Users/username/Documents/PowerShell/
C:/Users/username/Documents/WindowsPowerShell/

## Modularity
It keeps files simple. Each class is a file. Each function is a file. Function in the private directory are not exported for use at CLI or in scripts, they're used by other functions. 
Suffice it to say that the biggest advantage of using modules is that they are modular. Because functions will emit objects, you can pipe output more easily. Something like Get-S1Agent | Where $_.property -eq "something". 

## Discoverability
You can list every exported command from a module by typing ```Get-Commmand -Module <modulename>```

## Manifests
Manifests are an automatically generated file with the extension .psd1 where you put information like version dependencies and define what functions and aliases are exported from the module. An example of how to generate the initial module can be found in ~/S1/. Once generated they managed manually. 

## Root Module
Root modules are files ending in .psm1. They package together are the files in the module. You can find an example in ~/S1/. They eliminate the need for top level statements cluttering the top of a file. 

Modules are for building reusable tools. Scripts are for process automation. Scripts can sometimes be quite messy and would be much cleaner and understandable given the right module.
