# debug-script
## Preparations:

- Installed Acrobat Reader
- Below is script to add virtual printer

```powershell
Add-PrinterPort -Name "NUL:"
Add-PrinterDriver -Name "Generic / Text Only"
Add-Printer -Name "NUL-Printer" -DriverName "Generic / Text Only" -PortName "NUL:"
```