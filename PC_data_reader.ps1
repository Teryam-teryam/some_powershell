$result = "Hardware.txt"

function ConvertSizeToGB($bytes)
	{
		if ($bytes -gt 0)
			{return "{0:N2} GB" -f ($bytes / 1GB)}
		else {return "N/A"}
	}

function Formater($text)
	{
		$text | Out-File -FilePath $result -Append -Encoding Default
	}

function Catcher($scriptblock)
	{
		try
		{
		 	$result = & $scriptblock
			 return $result
		}
		catch
		{return $null}
	}

# Получаем данные
$MotherBoard = 	Catcher {Get-CimInstance -ClassName Win32_BaseBoard}
$BIOS = 		Catcher {Get-CimInstance -ClassName Win32_BIOS}
$CPU = 		Catcher {Get-CimInstance -ClassName Win32_Processor}
$VideoController = 	Catcher {Get-CimInstance -ClassName Win32_VideoController}
$HDD = 		Catcher {Get-PhysicalDisk}
$RAM = 		Catcher {Get-CimInstance -ClassName Win32_PhysicalMemory}
$NetAdapter = 	Catcher {Get-NetAdapter}
$Monitor = 	Catcher {Get-CimInstance -ClassName Win32_DesktopMonitor}
$KeyBoard = 	Catcher {Get-CimInstance -ClassName Win32_Keyboard}
$PointingDevice = 	Catcher {Get-CimInstance -ClassName Win32_PointingDevice}
$Printer = 		Catcher {Get-Printer}
$Fan = 		Catcher {Get-CimInstance -ClassName Win32_Fan}

$date = Get-Date -Format "dd MMMM yyyy HH:mm:ss"
Formater "===================="
Formater $date
Formater "===================="

# Записываем данные
Formater "____MotherBoard____"
Formater ("Product: " + $MotherBoard.Product )
Formater ("Manufacturer: " + $MotherBoard.Manufacturer )
Formater ("SerialNumber: " + $MotherBoard.SerialNumber )
Formater ""

Formater "____BIOS____"
Formater ("Name: " + $BIOS.Name )
Formater ("Version: " + $BIOS.Version )
Formater ("Manufacturer: " + $BIOS.Manufacturer )
Formater ("ReleaseDate: " + $BIOS.ReleaseDate )
Formater ""

Formater "____Video Controllers____"
if ($VideoController)
	{
		$num = 0
		foreach ($vc in $VideoController)
			{$num++
		 	  Formater ("VideoController ${num}: " + ($vc.Name ))}
	} 
else {Formater "No video controllers found."}
Formater ""

Formater "____CPUs____"
if ($CPU)
	{
		$num=0
		foreach ($proccesor in $CPU)
			{$num++
			  Formater ("CPU ${num}: " + ($proccesor.Name ))}
	}
else {Formater "No CPUs found."}
Formater ""

Formater "____Disks____"
if ($HDD)
	{
		$num=0
		foreach ($disk in $HDD)
			{$num++
			  $sizeGB = ConvertSizeToGB $disk.Size
			  Formater ("Disk ${num}: " + ($disk.FriendlyName ) + " " + $sizeGB + " " + ($disk.MediaType ))}
	}
else {Formater "No HDD/SSD found."}
Formater ""

Formater "____Memory____"
if ($RAM)
	{
		$num=0
		foreach ($memory in $RAM)
			{$num++
			  $sizeGB = ConvertSizeToGB $memory.Capacity
			  Formater ("Memory ${num}: " + ($memory.PartNumber.Trim() ) + " " + $sizeGB + " Speed: " + ($memory.Speed ) + " MHz")}
	}
else {Formater "No RAM found."}
Formater ""

Formater "____Network Adapters____"
if ($NetAdapter)
	{
    		foreach ($na in $NetAdapter)
			{Formater ("[ Name: " + ($na.Name ) + " ] [ Status: " + ($na.Status ) + " ] [ MAC: " + ($na.MacAddress ) + " ]")}
	} 
else {Formater "No network adapters found."}
Formater ""

Formater "____Monitors____"
if ($Monitor)
	{
    		$num=0
    		foreach ($monitor in $Monitor)
			{$num++
       			  Formater ("Monitor ${num}: " + $monitor.Name )}
	} 
else {Formater "No monitors found."}
Formater ""

Formater "____Keyboards____"
if ($KeyBoard)
	{
		$num=0
		foreach ($kb in $KeyBoard)
			{$num++
			  Formater ("Keyboard ${num}: " + ($kb.Name ))}
	}
else {Formater "No keyboards found."}
Formater ""

Formater "____Pointing Devices____"
if ($PointingDevice)
	{
		$num=0		
		foreach ($pd in $PointingDevice)
			{$num++
			  Formater ("Pointing Device ${num}: " + ($pd.Name ))}
	}
else {Formater "No pointing devices found."}
Formater ""

Formater "____Printer____"
if ($Printer)
	{
		$num=0		
		foreach ($printer in $Printer)
			{$num++
			  Formater ("Printer ${num}: " + ($printer.Name ))}
	}
else {Formater "No printer found or Print Spooler service is not running."}
Formater ""

Formater "____Fans____"
if ($Fan)
	{
		$num=0
   		 foreach ($fan in $Fan)
			{
				$num++
				Formater ("Fan ${num}: " + $fan.Name )
			}
	}
else {Formater "No fans found."}
Formater ""

