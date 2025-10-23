import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockOnClick = jest.fn();
    render(<ExampleComponent name="John" onClick={mockOnClick} />);

    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText(/Click me/i)).toBeInTheDocument();
  });

  test('calls onClick function when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<ExampleComponent name="Jane" onClick={mockOnClick} />);

    const button = screen.getByText(/Click me/i);
    fireEvent.click(button);

    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays different name based on props', () => {
    const { rerender } = render(<ExampleComponent name="Alice" onClick={jest.fn()} />);

    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();

    rerender(<ExampleComponent name="Bob" onClick={jest.fn()} />);
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});