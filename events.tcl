# proc myEvent { } {
#    puts "Event triggered"
# }
# pack [button .myButton1  -text "Button 1"   -command myEvent]

# wish events.tcl

# proc addText {} {
#    label .myLabel -text "Hello................" -width 25
#    pack .myLabel
# }
# after 1000 addText

proc myEvent { } {
   puts "Event triggered"
}
pack [button .myButton1  -text "Button 1"   -command myEvent]
bind .  ".myButton1 invoke"