package require TclOO
# Define the Animal class
oo::class create Animal {
    variable name
    variable species
    variable age
    
    constructor {animalName animalSpecies animalAge} {
        set name $animalName
        set species $animalSpecies
        set age $animalAge
    }

    method get_name {} {
        return $name
    }
    
    method eat {} {
        puts "$name the $species is eating."
    }
    
    method sleep {} {
        puts "$name the $species is sleeping."
    }
    
    method make_sound {} {
        puts "$name the $species makes a sound."
    }
}

# Define subclasses for different animal types
oo::class create Lion {
    superclass Animal
    variable name
    method make_sound {} {
        puts "$name the Lion roars loudly!"
    }
}

oo::class create Elephant {
    superclass Animal
    variable name 

    method make_sound {} {
        puts "$name the Elephant trumpets!"
    }
}

oo::class create Giraffe {
    superclass Animal
    variable name

    method make_sound {} {
        puts "$name the Giraffe stretches its neck."
    }
}

# Define the Zoo class
oo::class create Zoo {
    variable name
    variable enclosures
    
    constructor {zooName} {
        set name $zooName
        set enclosures [dict create]
    }
    
    method add_animal {animal enclosure} {
        dict lappend enclosures $enclosure [list $animal]
    }
    
    method remove_animal {animal enclosure} {
        dict ldelete enclosures $enclosure $animal
    }
    
    method get_animals_in_enclosure {enclosure} {
        dict get $enclosures $enclosure
    }
    
    method perform_actions {} {
        dict for {enclosure animals} $enclosures {
            puts "Animals in $enclosure:"
            foreach animal $animals {
                puts "Animal = [$animal get_name]"
                $animal eat
                $animal sleep
                $animal make_sound
            }
        }
    }
}

# Create an instance of the Zoo
set zoo [Zoo new "My Zoo"]

# Create animal instances and add them to enclosures
set lion1 [Lion new Simba Lion 5]
set lion2 [Lion new Nala Lion 4]
set elephant1 [Elephant new Dumbo Elephant 3]
set giraffe1 [Giraffe new Gerry Giraffe 2]

$zoo add_animal $lion1 "Lion Enclosure"
$zoo add_animal $lion2 "Lion Enclosure"
$zoo add_animal $elephant1 "Elephant Enclosure"
$zoo add_animal $giraffe1 "Giraffe Enclosure"

# Perform actions on animals in the zoo
$zoo perform_actions
