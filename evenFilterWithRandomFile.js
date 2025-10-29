const fs = require('fs');
const path = require('path');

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
        // 确保元素是数字且为偶数
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机生成的文件名
 */
function generateRandomFileName(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [outputDir='/workspace'] - 输出目录，默认为当前工作目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(arr, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName('.json'); // 使用.json扩展名以便更好地保存数组
    const filePath = path.join(outputDir, randomFileName);
    
    // 将偶数数组保存到随机命名的文件中
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    console.log(`过滤出的偶数:`, evenNumbers);
    
    return filePath;
}

// 示例使用
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    filterEvenNumbersAndSave(testArray);
}

// 导出函数以便在其他地方使用
module.exports = { filterEvenNumbers, filterEvenNumbersAndSave };