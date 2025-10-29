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

// 导出函数以便在其他地方使用
module.exports = { filterEvenNumbers };