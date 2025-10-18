import { render, screen } from '@testing-library/react';
import RandomComponent from './RandomComponent'; // Adjust the import path as needed

describe('RandomComponent', () => {
  test('renders without crashing', () => {
    render(<RandomComponent />);
    expect(screen.getByText(/Hello, World!/i)).toBeInTheDocument(); // Adjust the text as needed
  });

  test('matches snapshot', () => {
    const { asFragment } = render(<RandomComponent />);
    expect(asFragment()).toMatchSnapshot();
  });
});