clear
write-host "Pinging Tool" -foregroundcolor blue
write-host "Credits to @hollowaytech on GitHub.`n" -foregroundcolor blue
while ($address -ne "e") {
	write-host "Enter IPv4 or IPv6 address (or e to exit):" -foregroundcolor yellow
	$address = read-host
	if ($address -eq "e") {
		clear
		write-host "Script terminated.`n" -foregroundcolor red
		exit 0
	}
	clear 
	write-host "Pinging from $address...`n" -foregroundcolor green
	ping $address
	write-host "`n"
}
