const React = require("react");
const { render, screen } = require("@testing-library/react");
const MyComponent = require("./MyComponent").default;

describe("MyComponent", () => {
  test("renders title and description correctly", () => {
    const title = "Test Title";
    const description = "Test Description";
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });
  
  test("renders different content with different props", () => {
    const title = "Another Title";
    const description = "Another Description";
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });
});
