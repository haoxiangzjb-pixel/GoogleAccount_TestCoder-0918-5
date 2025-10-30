const { v4: uuidv4 } = require('uuid');

const products = [
  {
    id: uuidv4(),
    name: "Laptop",
    price: 1200.00,
    description: "High performance laptop"
  },
  {
    id: uuidv4(),
    name: "Mouse",
    price: 25.00,
    description: "Wireless mouse"
  },
  {
    id: uuidv4(),
    name: "Keyboard",
    price: 75.00,
    description: "Mechanical keyboard"
  },
  {
    id: uuidv4(),
    name: "Monitor",
    price: 300.00,
    description: "4K Ultra HD monitor"
  },
  {
    id: uuidv4(),
    name: "Headphones",
    price: 150.00,
    description: "Noise cancelling headphones"
  }
];

const fileName = `/workspace/products-${uuidv4()}.json`;
const fs = require('fs');
fs.writeFileSync(fileName, JSON.stringify(products, null, 2));
console.log(`Archivo guardado como: ${fileName}`);