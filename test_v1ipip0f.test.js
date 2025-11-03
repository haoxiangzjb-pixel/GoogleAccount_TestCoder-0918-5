import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders with empty props without crashing', () => {
    render(<SampleComponent />);
    
    // Component should render without errors even with undefined props
    expect(screen.getByRole('generic', { className: 'sample-component' })).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'My Heading';
    render(<SampleComponent title={title} description="Some description" />);
    
    const heading = screen.getByText(title);
    expect(heading.tagName).toBe('H1');
  });
});