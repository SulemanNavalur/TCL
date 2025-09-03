proc processSalesFile {filename} {
    array set salesByProduct {}
    array set salesBySalesperson {}

    set fileHandle [open $filename r]

    while {[gets $fileHandle line] != -1} {
		puts "DEBUG: Line = $line"
        set fields [split $line " "]
        set date [lindex $fields 0]
        set salesperson_name [lindex $fields 1]
		set salesperson_lastname [lindex $fields 2]
		set salesperson "${salesperson_name}_${salesperson_lastname}"
		set product [lindex $fields 3]
        set amount [lindex $fields 4]
		puts "DEBUG: date= $date, salesperson= $salesperson, product= $product, amount= $amount"
        # Update sales by product
        if {[info exists salesByProduct($product)]} {
            incr salesByProduct($product) $amount
        } else {
            set salesByProduct($product) $amount
        }

        # Update sales by salesperson
        if {[info exists salesBySalesperson($salesperson)]} {
            incr salesBySalesperson($salesperson) $amount
        } else {
            set salesBySalesperson($salesperson) $amount
        }
    }

    close $fileHandle

    return [list [array get salesByProduct] [array get salesBySalesperson] ]
}

set result [processSalesFile "sales_reduced.data"]

puts "Sales by product:"
puts [lindex $result 0]

puts "Sales by person:"
puts [lindex $result 1]