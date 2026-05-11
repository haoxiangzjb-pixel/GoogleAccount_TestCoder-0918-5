import { NgModule, Component, OnInit, Injectable } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

// Interfaces
export interface Product {
  id: number;
  name: string;
  price: number;
  description: string;
}

// Services
@Injectable({
  providedIn: 'root'
})
export class ProductService {
  private products: Product[] = [
    { id: 1, name: 'Laptop', price: 999.99, description: 'High performance laptop' },
    { id: 2, name: 'Mouse', price: 29.99, description: 'Wireless mouse' },
    { id: 3, name: 'Keyboard', price: 79.99, description: 'Mechanical keyboard' }
  ];

  getProducts(): Product[] {
    return this.products;
  }

  getProductById(id: number): Product | undefined {
    return this.products.find(p => p.id === id);
  }

  addProduct(product: Product): void {
    this.products.push(product);
  }

  deleteProduct(id: number): void {
    this.products = this.products.filter(p => p.id !== id);
  }
}

@Injectable({
  providedIn: 'root'
})
export class CartService {
  private cart: Product[] = [];

  addToCart(product: Product): void {
    this.cart.push(product);
  }

  removeFromCart(productId: number): void {
    this.cart = this.cart.filter(p => p.id !== productId);
  }

  getCartItems(): Product[] {
    return this.cart;
  }

  clearCart(): void {
    this.cart = [];
  }

  getTotalPrice(): number {
    return this.cart.reduce((total, product) => total + product.price, 0);
  }
}

// Components
@Component({
  selector: 'app-product-list',
  template: `
    <div class="product-list">
      <h2>Product List</h2>
      <div *ngFor="let product of products" class="product-item">
        <h3>{{ product.name }}</h3>
        <p>{{ product.description }}</p>
        <p>Price: ${{ product.price }}</p>
        <button (click)="addToCart(product)">Add to Cart</button>
        <button (click)="viewDetails(product)">View Details</button>
      </div>
    </div>
  `,
  styles: [`
    .product-list { padding: 20px; }
    .product-item { 
      border: 1px solid #ddd; 
      margin: 10px 0; 
      padding: 15px; 
      border-radius: 5px;
    }
    button { 
      margin-right: 10px; 
      padding: 8px 16px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    button:hover { background-color: #0056b3; }
  `]
})
export class ProductListComponent implements OnInit {
  products: Product[] = [];

  constructor(private productService: ProductService, private cartService: CartService) {}

  ngOnInit(): void {
    this.products = this.productService.getProducts();
  }

  addToCart(product: Product): void {
    this.cartService.addToCart(product);
    alert(`${product.name} added to cart!`);
  }

  viewDetails(product: Product): void {
    console.log('Viewing details for:', product.name);
  }
}

@Component({
  selector: 'app-cart',
  template: `
    <div class="cart">
      <h2>Shopping Cart</h2>
      <div *ngIf="cartItems.length === 0">
        <p>Your cart is empty.</p>
      </div>
      <div *ngFor="let item of cartItems" class="cart-item">
        <span>{{ item.name }} - ${{ item.price }}</span>
        <button (click)="removeFromCart(item.id)">Remove</button>
      </div>
      <div *ngIf="cartItems.length > 0" class="cart-total">
        <h3>Total: ${{ totalPrice }}</h3>
        <button (click)="checkout()">Checkout</button>
      </div>
    </div>
  `,
  styles: [`
    .cart { padding: 20px; }
    .cart-item { 
      display: flex; 
      justify-content: space-between; 
      align-items: center;
      border-bottom: 1px solid #eee;
      padding: 10px 0;
    }
    .cart-total { 
      margin-top: 20px; 
      padding-top: 20px; 
      border-top: 2px solid #333;
    }
    button { 
      padding: 8px 16px;
      background-color: #dc3545;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    button:hover { background-color: #c82333; }
  `]
})
export class CartComponent implements OnInit {
  cartItems: Product[] = [];
  totalPrice: number = 0;

  constructor(private cartService: CartService) {}

  ngOnInit(): void {
    this.loadCart();
  }

  loadCart(): void {
    this.cartItems = this.cartService.getCartItems();
    this.totalPrice = this.cartService.getTotalPrice();
  }

  removeFromCart(productId: number): void {
    this.cartService.removeFromCart(productId);
    this.loadCart();
  }

  checkout(): void {
    alert(`Checkout completed! Total: $${this.totalPrice}`);
    this.cartService.clearCart();
    this.loadCart();
  }
}

@Component({
  selector: 'app-product-form',
  template: `
    <div class="product-form">
      <h2>Add New Product</h2>
      <form (ngSubmit)="onSubmit()">
        <div>
          <label>Name:</label>
          <input type="text" [(ngModel)]="newProduct.name" name="name" required>
        </div>
        <div>
          <label>Price:</label>
          <input type="number" [(ngModel)]="newProduct.price" name="price" required>
        </div>
        <div>
          <label>Description:</label>
          <textarea [(ngModel)]="newProduct.description" name="description"></textarea>
        </div>
        <button type="submit">Add Product</button>
      </form>
    </div>
  `,
  styles: [`
    .product-form { padding: 20px; }
    div { margin-bottom: 15px; }
    label { display: block; margin-bottom: 5px; font-weight: bold; }
    input, textarea { 
      width: 100%; 
      padding: 8px; 
      border: 1px solid #ddd; 
      border-radius: 4px;
    }
    button { 
      padding: 10px 20px;
      background-color: #28a745;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    button:hover { background-color: #218838; }
  `]
})
export class ProductFormComponent {
  newProduct: Product = {
    id: 0,
    name: '',
    price: 0,
    description: ''
  };

  constructor(private productService: ProductService) {}

  onSubmit(): void {
    if (this.newProduct.name && this.newProduct.price) {
      this.newProduct.id = Date.now();
      this.productService.addProduct(this.newProduct);
      alert('Product added successfully!');
      this.newProduct = { id: 0, name: '', price: 0, description: '' };
    }
  }
}

// Module
@NgModule({
  declarations: [
    ProductListComponent,
    CartComponent,
    ProductFormComponent
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  providers: [
    ProductService,
    CartService
  ],
  exports: [
    ProductListComponent,
    CartComponent,
    ProductFormComponent
  ]
})
export class ShopModule { }
