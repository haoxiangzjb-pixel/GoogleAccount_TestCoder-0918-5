import React from 'react';

function GreetingComponent({ nombre, saludo = 'Hola' }) {
  return (
    <div>
      <h1>{saludo}, {nombre}! 👋</h1>
    </div>
  );
}

export default GreetingComponent;
