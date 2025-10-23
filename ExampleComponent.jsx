import React from 'react';

const ExampleComponent = ({ name, onClick }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
      <button onClick={onClick}>Click me</button>
    </div>
  );
};

export default ExampleComponent;