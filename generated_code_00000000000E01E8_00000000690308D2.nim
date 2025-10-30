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
