set str "Make: Nissan Model: Pathfinder Year: 1999"

# 'Make: ' => range 0 to 5
# Car make will be in range 6 to n1
# (the place where 'Model:' starts)

set n1 [string first "Model:" $str]

set make [string range $str 5 [expr $n1 - 1] ]

# 'Model: ' => This has a lenght of 7 characters
# Car model will be the range from (n1 + 7) to n2
# (the place where 'Year:' starts)

set n2 [string first "Year:" $str]
set model [string range $str [expr $n1 + 7]  [expr $n2 - 1] ]


# # 'Year: ' => This has a lenght of 6 characters
# # Car year will be the range from (n2 + 6) to n3
# # (the end of the string)

set len [string length $str]
set n3 [expr $len - 1]
set year [string range $str [expr $n2 + 6]  $n3 ]

puts "Make: $make\nModel:$model\nYear:$year"
