import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ButtonComponent from './ButtonComponent';

describe('ButtonComponent', () => {
  test('renders button with correct label', () => {
    const label = 'Click me';
    render(<ButtonComponent label={label} />);
    
    expect(screen.getByText(label)).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<ButtonComponent label="Test Button" onClick={handleClick} />);
    
    const button = screen.getByText('Test Button');
    fireEvent.click(button);
    
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<ButtonComponent label="Disabled Button" disabled={true} />);
    
    const button = screen.getByText('Disabled Button');
    expect(button).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<ButtonComponent label="Enabled Button" disabled={false} />);
    
    const button = screen.getByText('Enabled Button');
    expect(button).not.toBeDisabled();
  });
});