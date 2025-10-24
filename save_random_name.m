% Generate a random filename for the mean function
random_suffix = randi(9999);  % Generate a random number between 1 and 9999
filename = sprintf('mean_function_%d.m', random_suffix);

% Read the content of the original calculate_mean.m file
original_content = fileread('calculate_mean.m');

% Write the content to the new file with random name
fid = fopen(filename, 'w');
fprintf(fid, '%s', original_content);
fclose(fid);

fprintf('Function saved to file: %s\n', filename);