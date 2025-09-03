# --- Raw input block ---
set raw_output {
Callid                           : 055d98a1
Context                          : ISP1
Apn                              : intershat
Ebi                              : 5
Imsi                             : 123456789012345
Imei                             : 1122334455667788
IMS-Media Server Address         : 30.30.30.31      Port :  4671

Callid                           : 055d98a2
Context                          : ISP1
Apn                              : intershat
Ebi                              : 5
Imsi                             : 123456789012346
Imei                             : 1122334455667788
IMS-Media Server Address         : 30.30.30.32      Port :  4672

Callid                           : 04c50221
Context                          : ISP1
Apn                              : intershat
Ebi                              : 5
Imsi                             : 123456789012347
Imei                             : 1122334455667788
IMS-Media Server Address         : 30.30.30.33      Port :  4673

Callid                           : 04c50222
Context                          : ISP1
Apn                              : intershat
Ebi                              : 5
Imsi                             : 123456789012348
Imei                             : 1122334455667788
IMS-Media Server Address         : 30.30.30.31      Port :  4671

Callid                           : 05114d61
Context                          : ISP1
Apn                              : intershat
Ebi                              : 5
Imsi                             : 123456789012349
Imei                             : 1122334455667788
IMS-Media Server Address         : 30.30.30.32      Port :  4672
}

# --- Initialization ---
set currentCallid ""
set callids {}
set ips {}
array set retVal {}

# --- Parsing logic ---
foreach line [split $raw_output "\n"] {
    set line [string trim $line]

    if {[regexp {^Callid\s+:\s+(\S+)} $line -> val]} {
        set currentCallid $val
        lappend callids $currentCallid
    } elseif {[regexp {^Context\s+:\s+(\S+)} $line -> val]} {
        set retVal($currentCallid,ctxt) $val
    } elseif {[regexp {^Apn\s+:\s+([^\s]+)} $line -> val]} {
        set retVal($currentCallid,apn) $val
    } elseif {[regexp {^Ebi\s+:\s+(\S+)} $line -> val]} {
        set retVal($currentCallid,ebi) $val
    } elseif {[regexp {^Imsi\s+:\s+(\S+)} $line -> val]} {
        set retVal($currentCallid,imsi) $val
    } elseif {[regexp {^Imei\s+:\s+(\S+)} $line -> val]} {
        set retVal($currentCallid,imei) $val
    } elseif {[regexp {^IMS-Media Server Address\s+:\s+(\S+)\s+Port\s+:\s+(\S+)} $line -> ip port]} {
        set retVal($currentCallid,imsMedServAdd) $ip
        set retVal($currentCallid,port) $port
        lappend ips $ip
    }
}

# --- Q1: Print all Callids ---
puts "\n1. All Callids:"
puts $callids

# --- Q2: Unique IP Addresses ---
puts "\n2. Unique IMS-Media Server IPs:"
puts [lsort -unique $ips]

# --- Q3: Print retVal entries ---
puts "\n3. Key-Value Format:"
foreach callid $callids {
    foreach key {ctxt apn ebi imsi imei imsMedServAdd port} {
        puts "retVal($callid,$key) = $retVal($callid,$key)"
    }
}

# --- Q4: Modify context to ISP1-UP and print ---
puts "\n4. Context Replaced (ISP1 -> ISP1-UP):"
foreach callid $callids {
    foreach key {ctxt apn ebi imsi imei imsMedServAdd port} {
        set value $retVal($callid,$key)
        if {$key eq "ctxt" && $value eq "ISP1"} {
            set value "ISP1-UP"
        }
        puts "retVal($callid,$key) = $value"
    }
}

# --- Q5: Check KeyValueList entries against parsed data ---
puts "\n5. KeyValueList Match Check:"
set keyValueList [list \
    "05114d61,Apn"  "intershat" \
    "05114d61,Apn"  "intershat3" \
]

for {set i 0} {$i < [llength $keyValueList]} {incr i 2} {
    set key [lindex $keyValueList $i]
    set expected [lindex $keyValueList [expr {$i + 1}]]

    # Split callid and key
    set parts [split $key ","]
    set callid [lindex $parts 0]
    set field [string tolower [lindex $parts 1]]

    if {[info exists retVal($callid,$field)]} {
        if {$retVal($callid,$field) eq $expected} {
            puts "Match: retVal($callid,$field) = $expected"
        } else {
            puts "Mismatch: retVal($callid,$field) = $retVal($callid,$field), Expected: $expected"
        }
    } else {
        puts "Not Found: retVal($callid,$field)"
    }
}
