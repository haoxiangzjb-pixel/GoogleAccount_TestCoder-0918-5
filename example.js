// 导入函数
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// 测试不同数组
console.log('=== 测试1: 混合数字数组 ===');
const array1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const file1 = filterEvenNumbersAndSave(array1);

console.log('\n=== 测试2: 包含负数的数组 ===');
const array2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const file2 = filterEvenNumbersAndSave(array2);

console.log('\n=== 测试3: 只有奇数的数组 ===');
const array3 = [1, 3, 5, 7, 9];
const file3 = filterEvenNumbersAndSave(array3);

console.log('\n=== 测试4: 只有偶数的数组 ===');
const array4 = [2, 4, 6, 8, 10, 12];
const file4 = filterEvenNumbersAndSave(array4);

console.log('\n所有测试完成！');