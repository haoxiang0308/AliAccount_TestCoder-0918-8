import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="John" onClick={mockClick} />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="Jane" onClick={mockClick} />);
    
    const button = screen.getByText('Click me');
    fireEvent.click(button);
    
    expect(mockClick).toHaveBeenCalledTimes(1);
  });
});