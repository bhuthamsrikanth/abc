                #1)FACTORIAL.TCL

puts "Enter a number:"
set num [gets stdin]

if {![string is integer -strict $num]} {
    puts "Please enter a valid integer number."
    exit
}

if {$num < 0} {
    puts "Factorial is not defined for negative numbers."
    exit
}

set fact 1

for {set i 1} {$i <= $num} {incr i} {
    set fact [expr {$fact * $i}]
}

puts "Factorial of $num is $fact"

            #2)MULTIPLIES NUMBER FROM 1 TO 10

puts "Enter a number:"
set num [gets stdin]

if {![string is integer -strict $num]} {
    puts "Please enter a valid integer."
    exit
}

if {$num <= 0} {
    puts "Please enter a positive number greater than 0."
    exit
}

proc multiplyNums {n} {
    set product 1

    for {set i 1} {$i <= $n} {incr i} {
        set product [expr {$product * $i}]
    }

    return $product
}
set result [multiplyNums $num]

puts "The product of numbers from 1 to $num is: $result"


                #3)sorting a list using comparision function

puts "Enter numbers separated by space:"
set input [gets stdin]

if {[string trim $input] eq ""} {
    puts "Input cannot be empty."
    exit
}

set mylist $input

foreach item $mylist {
    if {![string is integer -strict $item]} {
        puts "All values must be integers."
        exit
    }
}

proc compare {list} {
    set mylist $list
    set len [llength $mylist]

    for {set i 0} {$i < $len} {incr i} {
        for {set j 0} {$j < [expr {$len - $i - 1}]} {incr j} {

            set a [lindex $mylist $j]
            set b [lindex $mylist [expr {$j + 1}]]

            if {$a > $b} {
                
                set temp $a
                lset mylist $j $b
                lset mylist [expr {$j + 1}] $temp
            }
        }
    }

    return $mylist
}

set result [compare $mylist]

puts "Sorted list is: $result"

                #4)LIST OPERATIONS

# (i) Create a list (user input)
puts "Enter elements for first list (space separated):"
set input1 [gets stdin]

if {[string trim $input1] eq ""} {
    puts "List cannot be empty."
    exit
}

set list1 $input1

# (ii) Append elements
puts "Enter element to append:"
set newElem [gets stdin]

if {[string trim $newElem] eq ""} {
    puts "Invalid element."
    exit
}

lappend list1 $newElem
puts "List after appending: $list1"

# (iii) Traverse the list
puts "Traversing the list:"
foreach item $list1 {
    puts $item
}

# Create second list for concatenation
puts "Enter elements for second list (space separated):"
set input2 [gets stdin]

if {[string trim $input2] eq ""} {
    puts "Second list cannot be empty."
    exit
}

set list2 $input2

# (iv) Concatenate lists
set combined [concat $list1 $list2]
puts "Concatenated list: $combined"

# 🔹 Additional Operations

# Length of list
puts "Length of list1: [llength $list1]"

# Access element by index
puts "Enter index to access element:"
set idx [gets stdin]

if {![string is integer -strict $idx] || $idx < 0 || $idx >= [llength $list1]} {
    puts "Invalid index."
} else {
    puts "Element at index $idx is: [lindex $list1 $idx]"
}

# Search element
puts "Enter element to search:"
set searchElem [gets stdin]

set pos [lsearch $list1 $searchElem]
if {$pos == -1} {
    puts "Element not found."
} else {
    puts "Element found at index: $pos"
}

# Sort list
set sortedList [lsort $list1]
puts "Sorted list: $sortedList"

# Delete element (by index)
puts "Enter index to delete element:"
set delIdx [gets stdin]

if {![string is integer -strict $delIdx] || $delIdx < 0 || $delIdx >= [llength $list1]} {
    puts "Invalid index for deletion."
} else {
    set list1 [lreplace $list1 $delIdx $delIdx]
    puts "List after deletion: $list1"
}
                    #5)comparing the file modified times

puts "Enter first file name:"
set file1 [gets stdin]

puts "Enter second file name:"
set file2 [gets stdin]

# Check if files exist
if {![file exists $file1]} {
    puts "Error: $file1 does not exist."
    exit
}

if {![file exists $file2]} {
    puts "Error: $file2 does not exist."
    exit
}

# Get modified times
set t1 [file mtime $file1]
set t2 [file mtime $file2]

# Compare times
if {$t1 > $t2} {
    puts "$file1 is newer"
} elseif {$t1 < $t2} {
    puts "$file2 is newer"
} else {
    puts "Both files have same modified time"
}

            #6)TRANSLATE TO NATIVE FORMAT
puts "Enter source file name:"
set source [gets stdin]

puts "Enter destination file name:"
set dest [gets stdin]

if {![file exists $source]} {
    puts "Error: source file does not exist."
    exit
}

set inFile [open $source r]
set outFile [open $dest w]

fconfigure $outFile -translation native

set data [read $inFile]
puts -nonewline $outFile $data

close $inFile
close $outFile

puts "File copied successfully and translated to native format."



            # RUBY->CREATE A NEW STRING COPIES OF GIVEN STRING

def string_copies(str, n)
  return "Invalid input" if n < 0
  return (Array.new(n, str)).join(" ")   
end

print "Enter a string: "
input_str = gets.chomp

print "Enter a non-negative integer: "
n = gets.to_i

result = string_copies(input_str, n)
puts "Result: #{result}"

                #RADIUS OF A CIRCLE

print "Enter radius: "
radius = gets.to_f

perimeter = 2 * Math::PI * radius
area = Math::PI * radius * radius

puts "Perimeter: #{perimeter.round(2)}"
puts "Area: #{area.round(2)}"

                        #3)FIRST NAME LAST NAME REVERSE ORDER WITH SPACES
print "Enter your first name: "
first_name = gets.chomp

print "Enter your last name: "
last_name = gets.chomp

full_name = first_name + last_name

result = full_name.reverse.chars.join(" ")

puts "Reversed: #{result}"

                #4)extension of file name

print "Enter a filename: "
f_name = gets.chomp

extension = File.extname(f_name)

full_path = File.expand_path(f_name)

if File.exist?(f_name)
  status = "File exists"
else
  status = "File does not exist"
end

puts "File name: #{f_name}"
puts "File extension: #{extension}"
puts status
puts "File path: #{full_path}"

                #5)greatest of three numbers
puts "Enter three numbers:"
a = gets.to_i
b = gets.to_i
c = gets.to_i

if a == b && b == c
  puts "All numbers are equal."
elsif a == b && a > c
  puts "#{a} and #{b} are equal and greatest."
elsif a == c && a > b
  puts "#{a} and #{c} are equal and greatest."
elsif b == c && b > a
  puts "#{b} and #{c} are equal and greatest."
elsif a > b && a > c
  puts "#{a} is the greatest."
elsif b > a && b > c
  puts "#{b} is the greatest."
else
  puts "#{c} is the greatest."
end

            #6)ODD NUMBERS FROM 10 TO 1

num = 10

while num >= 1
  if num % 2 != 0
    puts num
  end
  num -= 1
end

            #7)one of THEM IS 20 OTHER WISE RETURN THEIR SUM

def check_integers(a, b)
  if a == 20 || b == 20
    return true
  else
    return a + b
  end
end


puts "Enter first number:"
input1 = gets.chomp

puts "Enter second number:"
input2 = gets.chomp

if !(input1 =~ /^-?\d+$/) || !(input2 =~ /^-?\d+$/)
  puts "Please enter valid integers."
  exit
end

x = input1.to_i
y = input2.to_i

result = check_integers(x, y)

puts "Result: #{result}"

            #8)2 TEMPARATURES AND RETURN TRUE GREATER THAN 100

def check_temps(temp1, temp2)
 return (temp1 < 0 && temp2 > 100) || (temp2 < 0 && temp1 > 100)
end

puts "Enter first temperature:"
temp1 = gets.to_i

puts "Enter second temperature:"
temp2 = gets.to_i

result = check_temps(temp1, temp2)
puts "Result: #{result}"

            #9)ELEMENTS OF GIVEN ARRAY

# Create array
puts "Enter elements (space separated):"
arr = gets.chomp.split.map(&:to_i)

# Display array
puts "Array elements: #{arr}"

# PUSH (add at end)
puts "Enter element to push:"
val = gets.to_i
arr.push(val)
puts "After push: #{arr}"

# POP (remove last element)
arr.pop
puts "After pop: #{arr}"

# UNSHIFT (add at beginning)
puts "Enter element to unshift:"
val2 = gets.to_i
arr.unshift(val2)
puts "After unshift: #{arr}"

# SHIFT (remove first element)
arr.shift
puts "After shift: #{arr}"

# INSERT (at index)
puts "Enter index to insert:"
index = gets.to_i
puts "Enter value:"
value = gets.to_i
arr.insert(index, value)
puts "After insert: #{arr}"

# DELETE (by value)
puts "Enter element to delete:"
del = gets.to_i
arr.delete(del)
puts "After delete: #{arr}"

# Traverse array
puts "Traversing array:"
arr.each do |element|
  puts element
end

# Additional operations
puts "Sorted: #{arr.sort}"
puts "Reversed: #{arr.reverse}"
puts "Length: #{arr.length}"
puts "Sum: #{arr.sum}"

            #10)SUBJECT NAME AND MARKS STUDENT STORED IN HASH
student_marks = {}

puts "Enter number of subjects:"
n = gets.to_i

# Check if valid number of subjects
if n <= 0
  puts "Invalid number of subjects."
  exit
end

# Input subject and marks
for i in 1..n
  puts "Enter subject name:"
  subject = gets.chomp

  puts "Enter marks:"
  marks_input = gets.chomp

  # Validate marks (must be number)
  if !(marks_input =~ /^\d+$/)
    puts "Invalid marks. Enter numbers only."
    exit
  end

  marks = marks_input.to_i

  # Check marks range
  if marks < 0 || marks > 100
    puts "Marks should be between 0 and 100."
    exit
  end

  student_marks[subject] = marks
end

# Calculate total
total_marks = 0
student_marks.each do |subject, marks|
  total_marks += marks
end

# Output
puts "Student Marks: #{student_marks}"
puts "Total Marks: #{total_marks}"