# Import the necessary package
package require Tk

# Create a new TK window
set mainWindow [tk::toplevel .mywindow]
wm title $mainWindow "TK Window Demo"

# Create widgets
label $mainWindow.label -text "Hello, TK!"
button $mainWindow.button -text "Click Me"

# Place the widgets using pack geometry manager
pack $mainWindow.label -pady 10
pack $mainWindow.button -padx 20 -pady 5

# Configure event handler for button click
$mainWindow.button configure -command {
    tk_messageBox -message "Button clicked!"
}

# Start the main event loop
tkwait window $mainWindow