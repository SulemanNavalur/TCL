# Excercise #1
# Write a TCL expression to calculate the distance (in meters) an object goes if it is going at a constant speed $v (expressed in Km/h), after sometime $t (expressed in seconds). 
# Try with t=3 seconds. What is the distance if v= 70Km/h? What is the distance if v=110 Km/h ?

set t 3;   # seconds
set v 70 ; # Km/h

# To convert from Km/h to m/s => (1 Km/ 1000m)*(60min / 1 h) * (60s / 1min)

set d [expr $v*(1/1000)*60*60*$t]





# Excercise #2
# Write a TCL expression to calculate the distance a proyectile travels when launched at initial speed $v and launch angle q of 45°. 
# Calculate the distance if v = 20m/s. Calculate the distance if the initial speed is doubled.

# set g 9.81; # m/s^2

# set v 20; #m/s

# set R [expr sqrt($v,2)/$g]

# set R [expr sqrt(2*$v,2)/$g]