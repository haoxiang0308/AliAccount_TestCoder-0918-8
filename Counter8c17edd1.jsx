import React, { useState } from 'react';

const Counter = () => {
  const [count, setCount] = useState(0);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(0);
  };

  return (
    <div style={{ padding: '20px', textAlign: 'center' }}>
      <h2>Contador</h2>
      <p>Valor atual: <strong>{count}</strong></p>
      <div style={{ marginTop: '10px' }}>
        <button onClick={increment} style={{ margin: '0 5px', padding: '5px 10px' }}>
          Incrementar
        </button>
        <button onClick={decrement} style={{ margin: '0 5px', padding: '5px 10px' }}>
          Decrementar
        </button>
        <button onClick={reset} style={{ margin: '0 5px', padding: '5px 10px' }}>
          Reset
        </button>
      </div>
    </div>
  );
};

export default Counter;