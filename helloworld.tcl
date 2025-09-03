puts "Hello World"

puts $tcl_version

puts $env(PATH)

puts $tcl_pkgPath

puts $tcl_library

puts $tcl_patchLevel

puts $tcl_rcFileName

# Multiline or block comment is written using 'if' with condition '0'.

if 0 {
   my first program in Tcl program
   Its very simple
}

puts "Hello\nWorld"
puts "Hello\rWorld"
puts "Hello\tWorld"
puts "Hello\vWorld"
puts "Hello\aWorld"
puts "Hello\bWorld"
puts "Hello\fWorld"

# String Representations

# Unlike other languages, in Tcl, you need not include double quotes when it's only a single word.

set myVariable hello
puts $myVariable

# to represent multiple strings, we can use either double quotes or curly braces.

set myVariable "hello world"
puts $myVariable
set myVariable {hello world}
puts $myVariable

# List

# List is nothing but a group of elements. A group of words either using double quotes or curly braces can be used to represent a simple list.

set myVariable {red green blue}
puts [lindex $myVariable 2]
set myVariable "red green blue"
puts [lindex $myVariable 1]

# Associative Array

# Associative arrays have an index (key) that is not necessarily an integer. It is generally a string that acts like key value pairs.

set  marks(english) 80
puts $marks(english)
set  marks(mathematics) 90
puts $marks(mathematics)

# Variable Naming

# The name of variables can contain any characters and length. You can even have white spaces by enclosing the variable in curly braces, but it is not preferred.

set variableA 10
set {variable B} test
puts $variableA
puts ${variable B}

# Dynamic Typing

# Tcl is a dynamically typed language. The value of the variable can be dynamically converted to the required type when required. 
# For example, a number 5 that is stored as string will be converted to number when doing an arithmetic operation.

#!/usr/bin/tclsh

set variableA "10"
puts $variableA
set sum [expr $variableA +20];
puts $sum


# for loop

for {set i 1} {$i < 11} {incr i} {
    puts "$i^2 = [expr pow($i, 2)]"
}