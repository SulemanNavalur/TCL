array set data {
    key1 10
    key2 5
    key3 8
    key4 3
}

array set values [array get data]

set keyValueList [list]

foreach {key value} [array get data] {
    lappend keyValueList [list $key $value]
}

set sortedList [lsort -decreasing -int -index 1 $keyValueList]
puts $sortedList

set sortedList [lsort -decreasing -index 1 $keyValueList]
puts $sortedList

set sortedList [lsort -decreasing -real -index 1 $keyValueList]
puts $sortedList

set sortedList [lsort -increasing -int -index 1 $keyValueList]
puts $sortedList

set sortedList [lsort -increasing -real -index 1 $keyValueList]
puts $sortedList