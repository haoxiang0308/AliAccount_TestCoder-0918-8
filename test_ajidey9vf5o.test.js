import React from 'react';
import { render, screen } from '@testing-library/react';
import HelloWorld from './HelloWorld';

describe('HelloWorld Component', () => {
  test('renders with default name', () => {
    render(<HelloWorld />);
    expect(screen.getByRole('heading', { name: /Hello, World!/i })).toBeInTheDocument();
  });

  test('renders with custom name', () => {
    render(<HelloWorld name="Jest" />);
    expect(screen.getByRole('heading', { name: /Hello, Jest!/i })).toBeInTheDocument();
  });

  test('renders with empty name as default', () => {
    render(<HelloWorld name="" />);
    expect(screen.getByRole('heading', { name: /Hello, World!/i })).toBeInTheDocument();
  });
});