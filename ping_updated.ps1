clear
write-host "Pinging Tool" -foregroundcolor blue
write-host "Credits to @hollowaytech on GitHub.`n" -foregroundcolor blue
while ($address -ne "e") {
	write-host "Enter IPv4 address, IPv6 address, or a valid domain name (or e to exit):" -foregroundcolor yellow
	$address = read-host
	if ($address -eq "e") {
		clear
		write-host "Script terminated.`n" -foregroundcolor red
		exit 0
	}
	write-host "Change packet amount from 4? y/n:" -foregroundcolor yellow
	$decision = read-host
	while ($decision -ne "y" -and $decision -ne "n") {
		clear
		write-host "Invalid value, enter y/n again:" -foregroundcolor red
		$decision = read-host
	}
	if ($decision -eq "y") {
		write-host "Enter alternate packet value:" -foregroundcolor yellow
		[int]$amt = read-host
		while ($amt -le 0) {
			clear
			write-host "Error, invalid packet value, enter again:" -foregroundcolor red
			$amt = read-host
		}
		clear
		write-host "Pinging..." -foregroundcolor green
		ping -n $amt $address
		write-host "`n"
	}
	else {
		clear 
		write-host "Pinging..." -foregroundcolor green
		ping $address
		write-host "`n"
	}
}
