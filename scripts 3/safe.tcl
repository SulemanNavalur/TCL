# Function to create a safe interpreter
proc createSafeInterpreter {} {
    set safeInterp [interp create -safe]
    
    # Set security policies for the safe interpreter
    interp eval $safeInterp {
        # Disable file system access
        interp alias {} file {} error
        
        # Disable network access
        interp alias {} socket {} error
        
        # Disable dangerous commands
        interp alias {} exec {} error
        interp alias {} open {} error
        interp alias {} source {} error
    }
    
    return $safeInterp
}

# Function to execute user script in the safe interpreter
proc executeScript {script} {
    set safeInterp [createSafeInterpreter]
    
    # Evaluate the script in the safe interpreter
    set result [interp eval $safeInterp $script]
    
    return $result
}

# Main program
puts "Safe TCL Script Runner"
puts "Enter your TCL script:"
set script [gets stdin]

# Execute the user script
set output [executeScript $script]

puts "Output:"
puts $output
