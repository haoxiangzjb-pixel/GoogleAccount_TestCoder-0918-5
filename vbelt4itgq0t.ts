import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>User Profile</h2>
      </div>
      <div class="profile-content" *ngIf="user">
        <div class="user-info">
          <h3>{{ user.name }}</h3>
          <p><strong>Username:</strong> {{ user.username }}</p>
          <p><strong>Email:</strong> {{ user.email }}</p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> {{ user.website }}</p>
          
          <div *ngIf="user.address" class="address">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          </div>
          
          <div *ngIf="user.company" class="company">
            <h4>Company</h4>
            <p>{{ user.company.name }}</p>
            <p>{{ user.company.catchPhrase }}</p>
            <p>{{ user.company.bs }}</p>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      background-color: #f9f9f9;
    }
    
    .profile-header h2 {
      color: #333;
      margin-bottom: 15px;
    }
    
    .user-info h3 {
      color: #444;
      margin-top: 0;
    }
    
    .user-info p {
      margin: 8px 0;
      line-height: 1.5;
    }
    
    .user-info strong {
      color: #555;
    }
    
    .address, .company {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address h4, .company h4 {
      color: #666;
      margin-bottom: 8px;
    }
    
    .no-user {
      text-align: center;
      color: #777;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}