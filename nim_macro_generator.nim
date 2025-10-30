import macros, random, times, strutils

# Define a macro that generates repetitive code
macro generateRepetitiveCode(count: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 1..count:
    let stmt = newCall("echo", newStrLitNode("Generated line " & $i))
    result.add(stmt)

# Generate repetitive code with the macro
proc testRepetitiveCode() =
  generateRepetitiveCode(5)

# Call the test procedure
testRepetitiveCode()

# Function to create a random filename
proc generateRandomNimFilename(): string =
  let randomPart = rand(1000000).toHex()
  let timestamp = int(epochTime()).toHex()
  return "generated_code_" & randomPart & "_" & timestamp & ".nim"

# Generate the random filename and save the code
proc saveMacroToFile() =
  let filename = generateRandomNimFilename()
  let repetitiveCode = """
import macros

# Define a macro that generates repetitive code
macro generateRepetitiveCode(count: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 1..count:
    let stmt = newCall("echo", newStrLitNode("Generated line " & $i))
    result.add(stmt)

# Example usage
proc example() =
  generateRepetitiveCode(10)  # Generates 10 echo statements

example()
"""
  writeFile(filename, repetitiveCode)
  echo "Generated code saved to: ", filename

# Run the saving procedure
saveMacroToFile()