/**
 * 过滤数组中的偶数，并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @returns {Promise<string>} - 返回保存的文件名
 */
function filterEvenAndSave(arr) {
    return new Promise((resolve, reject) => {
        // 过滤偶数
        const evenNumbers = arr.filter(num => num % 2 === 0);
        
        // 生成随机文件名
        const filename = `even_numbers_${Date.now()}_${Math.random().toString(36).substring(2, 8)}.json`;
        
        // 在Node.js环境中保存文件
        const fs = require('fs');
        fs.writeFile(filename, JSON.stringify(evenNumbers, null, 2), (err) => {
            if (err) {
                reject(err);
            } else {
                resolve(filename);
            }
        });
    });
}

// 如果直接运行此文件，则执行示例
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    filterEvenAndSave(testArray)
        .then(filename => {
            console.log(`偶数已保存到文件: ${filename}`);
        })
        .catch(err => {
            console.error('保存失败:', err.message);
        });
}

// 导出函数供其他模块使用
module.exports = filterEvenAndSave;
