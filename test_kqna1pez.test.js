import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders component with provided name', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByRole('heading', { 
      name: /hello, john!/i 
    });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders component with custom greeting', () => {
    render(<MyComponent name="Jane" greeting="Hi" />);
    
    const headingElement = screen.getByRole('heading', { 
      name: /hi, jane!/i 
    });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders default greeting when not provided', () => {
    render(<MyComponent name="Test User" />);
    
    const headingElement = screen.getByRole('heading', { 
      name: /hello, test user!/i 
    });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders descriptive paragraph', () => {
    render(<MyComponent name="Test" />);
    
    const paragraphElement = screen.getByText(
      /this is a sample react component for testing/i
    );
    expect(paragraphElement).toBeInTheDocument();
  });
});