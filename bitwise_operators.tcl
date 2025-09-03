set STATUS 2 
# 0 2 4 8

set message "Cooling System OK"

set error_count [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2 | ($STATUS & 2)>>1 | ($STATUS & 1) ]

if {$error_count} {
    set message "Cooling System ALARM"
}

set critical_count [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2]

if {$critical_count} {
    set message "Cooling System ERROR"
}

puts $message