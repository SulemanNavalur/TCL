set str "Make: Toyota Model: Land Cruiser Year: 1998"

set n1 [string first "Model:" $str]

set make [string range $str 5 [expr $n1 - 1]]

set n2 [string first "Year:" $str]

set model [string range $str [expr $n1 + 7] [expr $n2 - 1]]


set len [string length $str]

set n3 [expr $len - 1]

set year [string range $str [expr $n2 + 6] $n3 ]

puts "Make: $make\nModel: $model\nYear: $year"