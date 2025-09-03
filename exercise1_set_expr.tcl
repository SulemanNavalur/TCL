# d = v * t

set t 3.0;
set v 70.0;

#set d [expr $v*(1.0/1000)*60*60*$t] 
set d [expr $v/1000*60*60*$t] 

puts $d

set v 110.0;

set d [expr $v/1000*60*60*$t] 

puts $d