set grades [list 80 95 70 85 90 92 88 75 82 78]

set total [llength $grades]
puts "There are $total students"

set sum 0.0
foreach grade $grades {
    set sum [expr $sum + $grade]
}

set average [expr $sum / $total]
puts "Average: $average"

set lowest 100
set highest 0

foreach grade $grades {  
    if {$grade > $highest} {
        set highest $grade
    }
    if {$grade < $lowest} {
        set lowest $grade
    }
}

puts "Highest: $highest"
puts "Lowest: $lowest"

set passed ""

foreach grade $grades {
    if {$grade >= 80} {
        lappend passed $grade
    }
}

puts "There are [llength $passed] students who passed"