#!/usr/bin/env tclsh

# Generate random numbers
proc generateRandomNumbers {count range} {
    set numbers [list]
    for {set i 0} {$i < $count} {incr i} {
        lappend numbers [expr {int(rand() * ($range + 1))}]
    }
    return $numbers
}

# Calculate statistics
proc calculateStatistics {numbers} {
    set max [::tcl::mathfunc::max {*}$numbers]
    set min [::tcl::mathfunc::min {*}$numbers]
    set sum [::tcl::mathfunc::sum {*}$numbers]
    set avg [expr {$sum / [llength $numbers]}]

    puts "Generated random numbers: $numbers"
    puts "Maximum value: $max"
    puts "Minimum value: $min"
    puts "Sum of all numbers: $sum"
    puts "Average of the numbers: $avg"
}

# Main script
proc main {} {
    puts "Enter the number of random numbers to generate: "
    flush stdout
    gets stdin count

    puts "Enter the range of the random numbers: "
    flush stdout
    gets stdin range

    set numbers [generateRandomNumbers $count $range]
    calculateStatistics $numbers
}

# Execute the main script
main