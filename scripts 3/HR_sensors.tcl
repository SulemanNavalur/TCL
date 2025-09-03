# Create empty files for HR data
foreach bed {1 2 3 4 5} {
    set filename "hr$bed.txt"
    set fileId [open $filename "w"]
    close $fileId
}

# Procedure to write vital data to the respective file
proc writeVitalData {bed message} {
    set filename "hr$bed.txt"
    set fileId [open $filename "a"]
    puts $fileId $message
    close $fileId
}

proc writeTo {n} {
    writeVitalData $n "HR: normal 70bpm"   
}

proc writeToAll {} {
    writeVitalData 1 "HR: normal 70bpm"
    writeVitalData 2 "HR: normal 75bpm"
    writeVitalData 3 "HR: normal 80bpm"
    writeVitalData 4 "HR: normal 85bpm"
    writeVitalData 5 "HR: normal 90bpm"    
}

proc simulateFailure {} {
    writeVitalData 1 "HR: normal 70bpm"
    writeVitalData 2 "HR: normal 75bpm"
    #writeVitalData 3 "HR: normal 80bpm"
    writeVitalData 4 "HR: normal 85bpm"
    writeVitalData 5 "HR: normal 90bpm"    
}