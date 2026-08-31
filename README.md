# debug-script
## Preparations:
    Add-PrinterPort -Name "NUL:"
    Add-PrinterDriver -Name "Generic / Text Only"
    Add-Printer -Name "NUL-Printer" -DriverName "Generic / Text Only" -PortName "NUL:"