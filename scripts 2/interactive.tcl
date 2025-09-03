proc interactiveMode {} {
    set userInput ""
    
    while {1} {
        puts "Enter a command (type 'continue' to resume regular code execution):"
        set userInput [gets stdin]
        
        if {$userInput eq "continue"} {
            break
        } else {
            # Evaluate the user input as Tcl code
            catch {eval $userInput} result
            if {[catch {eval $userInput} result]} {
                puts "Error: $result"
            }
        }
    }
}

# Regular code execution
set a 10
set b 15
for {set i 1} {$i <= 10} {incr i} {
    puts "Iteration: $i"
    
    if {$i == 5} {
        puts "Entering interactive mode..."
        interactiveMode
        puts "Resuming regular code execution..."
    }
    
    # Perform other operations within the loop
}

puts "Regular code execution completed.. A=$a B=$b"