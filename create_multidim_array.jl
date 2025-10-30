# Create a multidimensional array in Julia
using Random
using DelimitedFiles

# Create a 3-dimensional array (4x3x2)
multidim_array = Array{Int64, 3}(undef, 4, 3, 2)

# Fill the array with random values
for i in 1:4
    for j in 1:3
        for k in 1:2
            multidim_array[i, j, k] = rand(1:100)
        end
    end
end

# Generate a random filename
random_name = tempname()

# Save the array to a file with the random name
writedlm(random_name * ".dat", multidim_array)

println("Multidimensional array created and saved to: ", random_name, ".dat")
println("Array dimensions: ", size(multidim_array))
println("Array content:")
display(multidim_array)