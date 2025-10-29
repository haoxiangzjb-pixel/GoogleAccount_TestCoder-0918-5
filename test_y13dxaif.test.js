import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the given name', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByText(/Hello, John!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders the count value', () => {
    render(<MyComponent name="Jane" count={3} />);
    
    const countElement = screen.getByText(/Count: 3/i);
    expect(countElement).toBeInTheDocument();
  });

  test('shows "High count!" when count is greater than 5', () => {
    render(<MyComponent name="Test" count={7} />);
    
    const highCountElement = screen.getByText(/High count!/i);
    expect(highCountElement).toBeInTheDocument();
  });

  test('does not show "High count!" when count is 5 or less', () => {
    render(<MyComponent name="Test" count={5} />);
    
    const highCountElement = screen.queryByText(/High count!/i);
    expect(highCountElement).not.toBeInTheDocument();
  });

  test('uses default count value of 0 when not provided', () => {
    render(<MyComponent name="Default" />);
    
    const countElement = screen.getByText(/Count: 0/i);
    expect(countElement).toBeInTheDocument();
  });
});