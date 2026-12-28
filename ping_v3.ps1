clear
write-host "Pinging Tool" -foregroundcolor blue
write-host "Credits to @hollowaytech on GitHub.`n" -foregroundcolor blue
while ($address -ne "e" -or $backdec -ne "e") {
	write-host "Enter IPv4 address, IPv6 address, or a valid domain name (or e to exit):" -foregroundcolor yellow
	$address = read-host
	if ($address -eq "e") {
		write-host "`nScript terminated.`n" -foregroundcolor red
		exit 0
	}
	write-host "Enter specific port number? y/n:" -foregroundcolor yellow
	$portdecision = read-host
	while ($portdecision -ne "y" -and $portdecision -ne "n") {
		write-host "Invalid value, enter y/n again:" -foregroundcolor red
		$portdecision = read-host
	}
	if ($portdecision -eq "y") {
		write-host "Enter port value from 0-65535: " -foregroundcolor yellow
		[int]$port = read-host
		while ($port -lt 0 -and $port -gt 65535) {
			write-host "Error, invalid port value, enter again:" -foregroundcolor red
			$amt = read-host
		}
	}
	write-host "Change packet/probe amount from default (4 for packet, 1 for probe)? y/n:" -foregroundcolor yellow
	$packdecision = read-host
	while ($packdecision -ne "y" -and $packdecision -ne "n") {
		write-host "Invalid value, enter y/n again:" -foregroundcolor red
		$packdecision = read-host
	}
	if ($packdecision -eq "y") {
		write-host "Enter alternate packet/probe value:" -foregroundcolor yellow
		[int]$amt = read-host
		while ($amt -le 0) {
			write-host "Error, invalid packet value, enter again:" -foregroundcolor red
			$amt = read-host
		}
	}
	if ($packdecision -eq "y" -and $portdecision -eq "y") {
		1..$amt | ForEach-Object {
			Test-NetConnection $address -Port $port
		}
		write-host "`n"
	}
	elseif ($packdecision -eq "n" -and $portdecision -eq "y") {
		Test-NetConnection $address -Port $port
		write-host "`n"
	}
	elseif ($packdecision -eq "y" -and $portdecision -eq "n") {
		write-host "Pinging..." -foregroundcolor green
		ping -n $amt $address 
		write-host "`n"
	}
	else {
		write-host "Pinging..." -foregroundcolor green
		ping $address
		write-host "`n"
	}
	write-host "Finished! " -foregroundcolor green -nonewline
	write-host "enter 'b' to go back or 'e' to exit: " -foregroundcolor yellow
	$backdec = read-host
	while ($backdec -ne "b" -and $backdec -ne "e") {
		write-host "Invalid value! Enter again: " -foregroundcolor red
		$backdec = read-host
	}
	if ($backdec -eq "e") {
		write-host "`nScript terminated.`n" -foregroundcolor red
		exit 0
	}

}