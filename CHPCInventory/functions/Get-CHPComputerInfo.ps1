function Get-CHPComputerInfo {

	[CmdletBinding()]
	param (
		[string[]]$ComputerName
	)

	foreach ($computer in $ComputerName) {
		try {
			$info = Get-CimInstance -ClassName Win32_ComputerSystem -ComputerName $computer
			$os = Get-CimInstance -ClassName Win32_OperatingSystem -ComputerName $computer

			[PSCustomObject]@{
				ComputerName   = $computer
				Manufacturer   = $info.Manufacturer
				Model          = $info.Model
				OSVersion      = $os.Version
				LastBootUpTime = $os.LastBootUpTime
			}
		} catch {
			Write-Warning "Failed to retrieve information for $($computer): $($_)"
		}
	}
}
