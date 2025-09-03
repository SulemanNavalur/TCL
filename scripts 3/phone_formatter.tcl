# Procedure to format the phone number
proc formatPhoneNumber {phoneNumber} {
    regsub -all {^\+\d+} $phoneNumber "" phoneNumber

    # Remove any non-digit characters
    regsub -all {\D} $phoneNumber "" formattedNumber

    # Check the length and apply formatting
    if {[string length $formattedNumber] == 10} {
        regsub {(\d{3})(\d{3})(\d{4})} $formattedNumber {(\1) \2-\3} formattedNumber
    } elseif {[string length $formattedNumber] == 7} {
        regsub {(\d{3})(\d{4})} $formattedNumber {\1-\2} formattedNumber
    }

    return $formattedNumber
}

# Procedure to check if the phone number is valid
proc isValidPhoneNumber {phoneNumber} {
    regsub -all {\+\d+} $phoneNumber "" phoneNumber

    # Remove any non-digit characters
    regsub -all {\D} $phoneNumber "" strippedNumber

    # Check the length and return validity
    if {[string length $strippedNumber] in [list 10 7]} {
        return 1
    } else {
        return 0
    }
}

# Procedure to prompt the user for a phone number
proc getPhoneNumber {} {
    puts -nonewline "Enter a phone number: "
    flush stdout
    gets stdin phoneNumber
    return $phoneNumber
}

# Main procedure
proc main {} {
    set phoneNumber [getPhoneNumber]
    if {[isValidPhoneNumber $phoneNumber]} {
        set formattedNumber [formatPhoneNumber $phoneNumber]
        puts "Formatted phone number: $formattedNumber"
    } else {
        puts "Invalid phone number!"
    }
}

# Call the main procedure
main
