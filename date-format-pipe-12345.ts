import { Pipe, PipeTransform } from '@angular/core';
import { formatDate } from '@angular/common';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'mediumDate', timezone?: string, locale?: string): string {
    if (!value) {
      return '';
    }

    // Handle different input types (Date, string, timestamp)
    let dateValue: Date | null = null;

    if (value instanceof Date) {
      dateValue = value;
    } else if (typeof value === 'string') {
      dateValue = new Date(value);
    } else if (typeof value === 'number') {
      // Assume it's a timestamp
      dateValue = new Date(value);
    } else {
      // Try to parse as string
      dateValue = new Date(value);
    }

    // Check if the date is valid
    if (isNaN(dateValue.getTime())) {
      console.warn('Invalid date provided to dateFormat pipe:', value);
      return '';
    }

    try {
      return formatDate(dateValue, format, locale || 'en-US', timezone);
    } catch (error) {
      console.error('Error formatting date:', error);
      return '';
    }
  }
}