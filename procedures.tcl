proc helloWorld {} {
   puts "Hello, World!"
}
helloWorld

# Procedures with Multiple Arguments

proc add {a b} {
   return [expr $a+$b]
}
puts [add 10 30]

# Procedures with Variable Arguments

proc avg {numbers} {
   set sum 0
   foreach number $numbers {
      set sum  [expr $sum + $number]
   }
   set average [expr $sum/[llength $numbers]]
   return $average
}
puts [avg {70 80 50 60}]
puts [avg {70 80 50 }]

# Recursive Procedures

proc factorial {number} {
   if {$number <= 1} {
      return 1
   } 
   return [expr $number * [factorial [expr $number - 1]]]

}
puts [factorial 3]
puts [factorial 5]

################

proc factorial {number} {
   if {$number == 0} {
      return 1
   } 
   return [expr $number * [factorial [expr $number - 1]]]

}
puts [factorial 3]
puts [factorial 5]

################

set fib1 0
set fib2 1
set s ""
append s "$fib1, "
for {set i 0} {$i < 16} {incr i} {
    lassign [list $fib2 [incr fib2 $fib1]] fib1 fib2
    append s "$fib1, "
}
puts "$s..."


##############

proc fibonacci {n} {
    if {$n <= 0} {
        error "Invalid input: n must be positive integer."
    }

    set fibseq [list]

    for {set i 1} {$i <= $n} {incr i} {
        if {$i == 1 || $i == 2} {
            lappend fibseq 1
        } else {
            set a [lindex $fibseq [expr {$i - 2}]]
            set b [lindex $fibseq [expr {$i - 3}]]
            lappend fibseq [expr {$a + $b}]
        }
    }
    return $fibseq
}

set n 10
set result [fibonacci $n]
puts "Fibonacci Sequence up to position $n:"
puts $result