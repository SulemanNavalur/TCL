# Initialize the global inventory variable as an empty dictionary
global inventory
set inventory [dict create]

# Procedure to add an item to the inventory
proc addItem {} {
    #global inventory
    upvar inventory myInventory

    # Prompt for item details
    set itemId [readLine "Enter item ID: "]
    set itemName [readLine "Enter item name: "]
    set itemQuantity [readLine "Enter item quantity: "]
    set itemPrice [readLine "Enter item price: "]

    # Check if the item ID already exists in the inventory
    if {[dict exists $myInventory $itemId]} {
        puts "Item with ID $itemId already exists in the inventory."
        return
    }

    # Create a dictionary entry for the item and add it to the inventory
    set item [dict create name $itemName quantity $itemQuantity price $itemPrice]
    dict set myInventory $itemId $item

    puts "Item with ID $itemId added to the inventory."
}

# Procedure to update the quantity of an item in the inventory
proc updateQuantity {} {
    #global inventory

    uplevel {

        # Prompt for item ID and new quantity
        set itemId [readLine "Enter item ID: "]
        set newQuantity [readLine "Enter new quantity: "]

        # Check if the item ID exists in the inventory
        if {[dict exists $inventory $itemId]} {
            # Update the quantity of the item
            dict set inventory $itemId quantity $newQuantity
            puts "Quantity of item with ID $itemId updated."
        } else {
            puts "Item with ID $itemId not found in the inventory."
        }
    }
}

# Procedure to retrieve item details from the inventory
proc getItemDetails {} {
    global inventory

    # Prompt for item ID
    set itemId [readLine "Enter item ID: "]

    # Check if the item ID exists in the inventory
    if {[dict exists $inventory $itemId]} {
        # Retrieve item details from the inventory
        set item [dict get $inventory $itemId]
        set itemName [dict get $item name]
        set itemQuantity [dict get $item quantity]
        set itemPrice [dict get $item price]

        puts "Item Details:"
        puts "ID: $itemId"
        puts "Name: $itemName"
        puts "Quantity: $itemQuantity"
        puts "Price: $itemPrice"
    } else {
        puts "Item with ID $itemId not found in the inventory."
    }
}

# Procedure to calculate and display the inventory value
proc getInventoryValue {} {
    global inventory

    set totalValue 0

    # Iterate over items in the inventory and calculate the total value
    foreach itemId [dict keys $inventory] {
        set item [dict get $inventory $itemId]
        set itemQuantity [dict get $item quantity]
        set itemPrice [dict get $item price]
        set itemValue [expr {$itemQuantity * $itemPrice}]
        incr totalValue $itemValue
    }

    puts "Inventory Value: $totalValue"
}

# Helper procedure to read user input
proc readLine {prompt} {
    puts -nonewline $prompt
    flush stdout
    set input [gets stdin]
    return $input
}

# Test the program
puts "> Add item"
addItem
puts "> Add item"
addItem
puts "> Update quantity"
updateQuantity
puts "> Get item details"
getItemDetails
puts "> Get inventory value"
getInventoryValue
