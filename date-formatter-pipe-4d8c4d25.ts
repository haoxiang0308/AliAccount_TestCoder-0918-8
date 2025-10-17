import { Pipe, PipeTransform } from '@angular/core';
import { formatDate } from '@angular/common';

@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format: string = 'mediumDate', timezone?: string, locale?: string): string | null {
    if (!value) {
      return null;
    }

    try {
      // 如果输入是字符串，尝试转换为Date对象
      let date: Date;
      if (typeof value === 'string') {
        date = new Date(value);
      } else if (value instanceof Date) {
        date = value;
      } else if (typeof value === 'number') {
        // 如果是时间戳
        date = new Date(value);
      } else {
        return null;
      }

      // 验证日期是否有效
      if (isNaN(date.getTime())) {
        console.warn('Invalid date passed to DateFormatterPipe:', value);
        return null;
      }

      // 使用Angular的formatDate函数格式化日期
      return formatDate(date, format, locale || 'en-US', timezone);
    } catch (error) {
      console.error('Error formatting date in DateFormatterPipe:', error);
      return null;
    }
  }
}