function result = mean_func_8cd448c9(data)
% MEAN_FUNC_8CD448C9 computes the mean of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        error('Input data is empty');
    end
    
    result = sum(data(:)) / numel(data);
end