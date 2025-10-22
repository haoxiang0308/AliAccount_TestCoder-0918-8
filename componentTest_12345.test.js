import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<SampleComponent />);
    
    // Check that component renders without errors
    expect(screen.getByRole('generic', { class: 'sample-component' })).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'My Component Title';
    render(<SampleComponent title={title} description="Test" />);
    
    const heading = screen.getByText(title);
    expect(heading.tagName).toBe('H1');
  });
});