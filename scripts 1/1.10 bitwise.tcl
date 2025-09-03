# Suppose you’re writing a piece of code to monitor the cooling system of an aircraft. The aircraft has 4 sensors, and each one of them has a status of 0 if it is normal or 1 if there is an error.
# You get all the 4 sensor status in the $STATUS variable, which shall be interpreted as an 4-bit number. In decimal system, $STATUS can go from 0 to 15.
# Write a TCL code that finds how many sensors are erroring out. If there are no sensors issuing an error, print “Cooling System OK”. If there is at least one sensor in error status, print “Cooling System ALARM”
# Now suppose that only the 2 more significant bits correspond to critical sensors. Write a code to say if any of these 2 sensors are turned on and print message “Cooling System ERROR” instead of previous message.
# Use only bitwise operators!

set STATUS 8


# count how many sensors are active

set message "Cooling system OK"

set error_count [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2 | ($STATUS & 2)>>1 | ($STATUS & 1) ]

if {$error_count} {
	set message "Cooling system ALARM"
}


# Check for errors in critical sensors

set critical_error [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2]

if {$critical_error} {
	set message "Cooling system ERROR"
}


puts $message
