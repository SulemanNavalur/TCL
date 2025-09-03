dict set colours  colour1 red 
puts $colours
dict set colours  colour2 green
puts $colours

set colours [dict create colour1 "black" colour2 "white"]
puts $colours

set colours [dict create colour1 "black" colour2 "white"]
puts [dict size $colours]

foreach item [dict keys $colours] {
   set value [dict get $colours $item]
   puts $value
}

set value [dict get $colours colour1]
puts $value

set keys [dict keys $colours]
puts $keys

set values [dict values $colours]
puts $values

set result [dict exists $colours colour1]
puts $result