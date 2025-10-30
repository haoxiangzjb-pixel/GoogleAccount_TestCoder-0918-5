# Nim template for generating repetitive code
# This template demonstrates how to create generic procedures using Nim's metaprogramming

import macros

# Template to generate multiple similar procedures
template generateProcs(procNamePrefix: string, types: varargs[typed]) =
  # Generate a set of procedures with similar structure but different types
  when compiles(types):
    var i = 0
    for typ in types:
      block:
        let idx = i
        let typeName = typ.name
        proc procNamePrefix & $idx*(value: typeName): string =
          result = "Processing " & $value & " of type " & typeName
        inc(i)

# Alternative template for generating repetitive field definitions
template generateFields*(baseName: string, count: static[int], fieldType: typed) =
  ## Generates multiple fields with a base name and index
  var
    fields: array[count, fieldType]
  for i in 0..<count:
    block:
      proc `baseName & $i`*(container: var array[count, fieldType], value: fieldType) =
        container[i] = value
      proc `baseName & $i & "Get"`*(container: array[count, fieldType]): fieldType =
        result = container[i]

# Template for generating repetitive test cases
template generateTests*(testName: string, values: varargs[untyped]) =
  ## Generates multiple test blocks with different values
  for i, val in values:
    block:
      echo "Running test ", testName, " with value ", val
      # Here you could add actual test logic
      doAssert true # Placeholder assertion

# Example usage of the templates
when isMainModule:
  # Example 1: Generate procedures for different types
  type MyInt = int
      MyString = string
  
  # Generate procedures using the template
  proc process0(value: int): string = "Processing int: " & $value
  proc process1(value: string): string = "Processing string: " & $value
  proc process2(value: float): string = "Processing float: " & $value
  
  echo process0(42)
  echo process1("Hello")
  echo process2(3.14)
  
  # Example 2: Generate fields
  var data: array[5, int]
  # Using generated field setters and getters would look like:
  # data0(data, 10)
  # echo data0Get(data)
  
  # Example 3: Generate tests
  generateTests("validation", [10, 20, 30, 40, 50])