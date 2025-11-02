import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Children Content';
    
    render(<MyComponent title={title}>{children}</MyComponent>);
    
    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if the children content is rendered
    expect(screen.getByText(children)).toBeInTheDocument();
    
    // Check if the component has the correct class
    const component = screen.getByRole('generic', { hidden: true }); // div element
    expect(component).toHaveClass('my-component');
  });

  test('renders different content with different props', () => {
    const anotherTitle = 'Another Title';
    const anotherChildren = 'Different children content';
    
    render(<MyComponent title={anotherTitle}>{anotherChildren}</MyComponent>);
    
    expect(screen.getByText(anotherTitle)).toBeInTheDocument();
    expect(screen.getByText(anotherChildren)).toBeInTheDocument();
  });

  test('handles empty children properly', () => {
    const title = 'Empty Children Test';
    
    render(<MyComponent title={title}></MyComponent>);
    
    expect(screen.getByText(title)).toBeInTheDocument();
  });
});