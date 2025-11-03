/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('数组元素必须是整数');
        }
        return num % 2 === 0;
    });
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 要保存的文件名
 */
function saveEvenNumbersToFile(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    const fs = require('fs');
    
    // 将数组转换为JSON字符串
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // 写入文件
    fs.writeFileSync(filename, data);
    console.log(`偶数数组已保存到文件: ${filename}`);
    console.log(`共找到 ${evenNumbers.length} 个偶数:`, evenNumbers);
}

// 生成随机文件名的辅助函数
function generateRandomFileName(extension = '.json') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// 示例使用
if (require.main === module) {
    // 测试数据
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    
    // 生成随机文件名
    const randomFileName = generateRandomFileName('.json');
    
    // 保存偶数到随机命名的文件
    saveEvenNumbersToFile(testArray, randomFileName);
}

// 导出函数以便在其他地方使用
module.exports = {
    filterEvenNumbers,
    saveEvenNumbersToFile,
    generateRandomFileName
};