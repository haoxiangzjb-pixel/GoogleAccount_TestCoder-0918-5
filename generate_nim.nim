import std/random
randomize()

let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
var filename = ""
for i in 1..10:
  filename.add(chars[rand(chars.len - 1)])
filename.add(".nim")

writeFile(filename, content)
echo "Created file: " & filename
