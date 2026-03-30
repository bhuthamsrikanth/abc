PROGRAM: (list_ops.tcl)

# (i) Create a list (input from user)
puts "Enter elements for List 1 (space separated):"
gets stdin input1
set mylist1 $input1

puts "Original List: $mylist1"

# (ii) Append elements to the list (input from user)
puts "Enter element to append:"
gets stdin elem1
lappend mylist1 $elem1

puts "Enter another element to append:"
gets stdin elem2
lappend mylist1 $elem2

puts "After Appending Elements: $mylist1"

# (iii) Traverse the list
puts "Traversing the List:"
foreach item $mylist1 {
    puts $item
}

# (iv) Concatenate the list with another list (input from user)
puts "Enter elements for List 2 (space separated):"
gets stdin input2
set myList2 $input2

set newList [concat $mylist1 $myList2]

puts "Concatenated List: $newList"