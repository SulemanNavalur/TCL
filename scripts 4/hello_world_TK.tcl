package require Tk

wm title . "Hello world"

button .button1 -text ClickMe \
   -command {puts stdout "Hello, World!"}
pack .button1 -padx 20 -pady 10



proc show_attributes {widget} {
   puts [format "%-20s %-10s %s" Attribute Default Value]
   foreach item [$widget configure] {
      puts [format "%-20s %-10s %s" \
           [lindex $item 0] [lindex $item 3] \
           [lindex $item 4]]
   }
}