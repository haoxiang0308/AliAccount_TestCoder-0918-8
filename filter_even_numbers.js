// JavaScript函数：过滤数组中的偶数并保存到随机命名的文件中

const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中必须只包含数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名
 * @returns {string} - 随机文件名
 */
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 15) + 
                         Math.random().toString(36).substring(2, 15);
    return `${randomString}${extension}`;
}

/**
 * 将偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 保存的文件路径
 */
function filterAndSaveEvenNumbers(arr, outputDir = './') {
    try {
        // 过滤偶数
        const evenNumbers = filterEvenNumbers(arr);
        
        // 生成随机文件名
        const fileName = generateRandomFileName('.json');
        const filePath = path.join(outputDir, fileName);
        
        // 将偶数数组转换为JSON格式并保存到文件
        const data = JSON.stringify(evenNumbers, null, 2);
        fs.writeFileSync(filePath, data);
        
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`过滤出的偶数: ${evenNumbers.join(', ')}`);
        
        return filePath;
    } catch (error) {
        console.error('保存偶数时发生错误:', error.message);
        throw error;
    }
}

// 示例用法
if (require.main === module) {
    // 测试数据
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    
    console.log('原始数组:', testArray.join(', '));
    
    // 过滤并保存偶数
    const savedFilePath = filterAndSaveEvenNumbers(testArray, '/workspace');
    
    console.log('操作完成，文件路径:', savedFilePath);
}

// 导出函数以供其他模块使用
module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFileName
};