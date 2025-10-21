function result = mean_func(input_array)
% This function calculates the mean of an input array
% Input: input_array - numeric array
% Output: result - mean value of the array

    if isempty(input_array)
        error('Input array is empty');
    end
    
    result = sum(input_array(:)) / numel(input_array);
end