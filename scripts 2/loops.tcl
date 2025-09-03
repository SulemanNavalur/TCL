# Define the initial amount and decay rate
set initialAmount 100.0
set decayRate 0.1
set timeStep 0.5
set totalTime 10

# Initialize variables
set currentTime 0.0

set remaining $initialAmount
# Perform the radioactive decay simulation
while {$currentTime <= $totalTime} {

    # Output the current time and amount remaining
    puts "Time: $currentTime, Amount Remaining: $remaining"

    # Calculate the amount of substance remaining
    set remaining [expr {$remaining * pow(1.0 - $decayRate, $timeStep)}]

    # Increment the current time by the time step
    set currentTime [expr {$currentTime + $timeStep}]
	
	if {$remaining < 1} {
		puts "Less than 1g of radioactive substance. It is safe now. Stopping the simulations"
		break
	}
}

# End the simulation
puts "Simulation finished"