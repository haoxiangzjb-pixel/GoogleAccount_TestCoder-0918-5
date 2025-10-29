import React from 'react';

const MyComponent = ({ name, count = 0 }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
      <p>Count: {count}</p>
      {count > 5 && <span>High count!</span>}
    </div>
  );
};

export default MyComponent;