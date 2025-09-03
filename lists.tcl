set colorList1 {red green blue}
set colorList2 [list red green blue]
set colorList3 [split "red_green_blue" _]
puts $colorList1
puts $colorList2
puts $colorList3

set var orange
append var " " "blue"
lappend var "red" 
lappend var "green" 
puts $var

set var {orange blue red green}
puts [llength $var] 

puts [lindex $var  1]

set var [linsert  $var 3 black white]
puts $var

set var {orange blue red green}
set var [lreplace $var 2 3 black white]
puts $var

set var {orange blue red green}
lset var 0 black 
puts $var