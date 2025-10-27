% Generate a random filename
random_name = sprintf('mean_result_%d.m', randi(10000));

% Example usage of the calculate_mean function
data = [1, 2, 3, 4, 5];
mean_value = calculate_mean(data);

% Save the result to a file with the random name
fid = fopen(random_name, 'w');
fprintf(fid, '%% This file contains the mean result\n');
fprintf(fid, 'mean_result = %.6f;\n', mean_value);
fprintf(fid, '%% Calculated from data: ');
fprintf(fid, '%d ', data);
fprintf(fid, '\n');
fclose(fid);

fprintf('Mean value %.6f saved to file %s\n', mean_value, random_name);