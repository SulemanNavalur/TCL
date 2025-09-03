proc processSalesFile {filename} {
    array set salesByProduct {}
    array set salesBySalesperson {}

    set fileHandle [open $filename r]

	set total_sales 0

    while {[gets $fileHandle line] != -1} {

		# Make sure the line has this format: 1/1/2023	John	Doe	1234	845.76
		set pattern {^\d{1,2}/\d{1,2}/\d{4}\s\w+\s\w+\s\d{4}\s\d+\.?\d*$}
		if {![regexp $pattern $line]} {
			puts $line
			error "WRONG SYNTAX!"
			break
		}

		#puts "Line= $line"
        set fields [split $line "\t"]
        set date [lindex $fields 0]
        set salesperson_name [lindex $fields 1]
		set salesperson_lastname [lindex $fields 2]
		set salesperson "${salesperson_name}_${salesperson_lastname}"
		set product [lindex $fields 3]
        set amount [lindex $fields 4]
		#puts "date=$date, salesperson=$salesperson, product=$product, amount=$amount"
		
		set total_sales [expr $total_sales + $amount]
        # Update sales by product
        if {[info exists salesByProduct($product)]} {
            set salesByProduct($product) [expr $salesByProduct($product) + $amount]
        } else {
            set salesByProduct($product) $amount
        }

        # Update sales by salesperson
        if {[info exists salesBySalesperson($salesperson)]} {
            set salesBySalesperson($salesperson) [expr $salesBySalesperson($salesperson) + $amount]
        } else {
            set salesBySalesperson($salesperson) $amount
        }
    }
	puts "Total sales: $total_sales"
    close $fileHandle

    return [list [array get salesByProduct]  [array get salesBySalesperson]]
}

set result [processSalesFile "sales.data"]

puts "Sales by product:"
puts [lindex $result 0]

puts "Sales by person:"
puts [lindex $result 1]