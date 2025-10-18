import React from 'react';

const MyComponent = ({ name, greeting = "Hello" }) => {
  return (
    <div>
      <h1>{greeting}, {name}!</h1>
      <p>This is a sample React component for testing.</p>
    </div>
  );
};

export default MyComponent;