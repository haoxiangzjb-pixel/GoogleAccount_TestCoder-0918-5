import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

// Components
import { UserListComponent } from './components/user-list/user-list.component';
import { UserFormComponent } from './components/user-form/user-form.component';
import { UserDetailComponent } from './components/user-detail/user-detail.component';

// Services
import { UserService } from './services/user.service';
import { NotificationService } from './services/notification.service';

@NgModule({
  declarations: [
    UserListComponent,
    UserFormComponent,
    UserDetailComponent
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  providers: [
    UserService,
    NotificationService
  ],
  exports: [
    UserListComponent,
    UserFormComponent,
    UserDetailComponent
  ]
})
export class UserModule { }

// ============================================
// SERVICES
// ============================================

export interface User {
  id: number;
  name: string;
  email: string;
  active: boolean;
}

export class UserService {
  private users: User[] = [
    { id: 1, name: 'John Doe', email: 'john@example.com', active: true },
    { id: 2, name: 'Jane Smith', email: 'jane@example.com', active: false },
    { id: 3, name: 'Bob Johnson', email: 'bob@example.com', active: true }
  ];

  getUsers(): User[] {
    return this.users;
  }

  getUserById(id: number): User | undefined {
    return this.users.find(user => user.id === id);
  }

  addUser(user: User): void {
    user.id = this.users.length + 1;
    this.users.push(user);
  }

  updateUser(updatedUser: User): void {
    const index = this.users.findIndex(user => user.id === updatedUser.id);
    if (index !== -1) {
      this.users[index] = updatedUser;
    }
  }

  deleteUser(id: number): void {
    this.users = this.users.filter(user => user.id !== id);
  }
}

export class NotificationService {
  private notifications: string[] = [];

  addNotification(message: string): void {
    this.notifications.push(message);
    console.log(`Notification: ${message}`);
  }

  getNotifications(): string[] {
    return this.notifications;
  }

  clearNotifications(): void {
    this.notifications = [];
  }
}

// ============================================
// COMPONENTS
// ============================================

import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-user-list',
  template: `
    <div class="user-list">
      <h2>User List</h2>
      <ul>
        <li *ngFor="let user of users" (click)="selectUser(user)">
          {{ user.name }} - {{ user.email }} 
          <span *ngIf="user.active">(Active)</span>
        </li>
      </ul>
    </div>
  `,
  styles: [`
    .user-list li {
      cursor: pointer;
      padding: 8px;
      margin: 4px 0;
      border: 1px solid #ddd;
      border-radius: 4px;
    }
    .user-list li:hover {
      background-color: #f5f5f5;
    }
  `]
})
export class UserListComponent implements OnInit {
  users: User[] = [];
  selectedUser: User | null = null;

  constructor(private userService: UserService) {}

  ngOnInit(): void {
    this.users = this.userService.getUsers();
  }

  selectUser(user: User): void {
    this.selectedUser = user;
    console.log('Selected user:', user);
  }
}

@Component({
  selector: 'app-user-form',
  template: `
    <div class="user-form">
      <h2>{{ isEditing ? 'Edit' : 'Add' }} User</h2>
      <form (ngSubmit)="onSubmit()">
        <div>
          <label>Name:</label>
          <input type="text" [(ngModel)]="formData.name" name="name" required>
        </div>
        <div>
          <label>Email:</label>
          <input type="email" [(ngModel)]="formData.email" name="email" required>
        </div>
        <div>
          <label>Active:</label>
          <input type="checkbox" [(ngModel)]="formData.active" name="active">
        </div>
        <button type="submit">{{ isEditing ? 'Update' : 'Create' }}</button>
        <button type="button" (click)="resetForm()">Cancel</button>
      </form>
    </div>
  `,
  styles: [`
    .user-form div {
      margin: 10px 0;
    }
    .user-form label {
      display: inline-block;
      width: 80px;
    }
    .user-form button {
      margin-right: 10px;
      padding: 8px 16px;
    }
  `]
})
export class UserFormComponent {
  formData: Partial<User> = {
    name: '',
    email: '',
    active: true
  };
  isEditing = false;
  editingUserId: number | null = null;

  constructor(
    private userService: UserService,
    private notificationService: NotificationService
  ) {}

  onSubmit(): void {
    if (this.formData.name && this.formData.email) {
      if (this.isEditing && this.editingUserId !== null) {
        this.userService.updateUser({
          id: this.editingUserId,
          name: this.formData.name!,
          email: this.formData.email!,
          active: this.formData.active!
        });
        this.notificationService.addNotification('User updated successfully');
      } else {
        this.userService.addUser({
          id: 0,
          name: this.formData.name!,
          email: this.formData.email!,
          active: this.formData.active!
        });
        this.notificationService.addNotification('User created successfully');
      }
      this.resetForm();
    }
  }

  resetForm(): void {
    this.formData = { name: '', email: '', active: true };
    this.isEditing = false;
    this.editingUserId = null;
  }

  editUser(user: User): void {
    this.formData = { ...user };
    this.isEditing = true;
    this.editingUserId = user.id;
  }
}

@Component({
  selector: 'app-user-detail',
  template: `
    <div class="user-detail" *ngIf="user">
      <h2>User Details</h2>
      <p><strong>ID:</strong> {{ user.id }}</p>
      <p><strong>Name:</strong> {{ user.name }}</p>
      <p><strong>Email:</strong> {{ user.email }}</p>
      <p><strong>Status:</strong> {{ user.active ? 'Active' : 'Inactive' }}</p>
      <button (click)="onDelete()">Delete User</button>
    </div>
    <div *ngIf="!user">
      <p>No user selected</p>
    </div>
  `,
  styles: [`
    .user-detail {
      padding: 20px;
      border: 1px solid #ccc;
      border-radius: 8px;
      background-color: #f9f9f9;
    }
    .user-detail button {
      background-color: #dc3545;
      color: white;
      border: none;
      padding: 8px 16px;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class UserDetailComponent {
  user: User | null = null;

  constructor(
    private userService: UserService,
    private notificationService: NotificationService
  ) {}

  setUser(user: User): void {
    this.user = user;
  }

  onDelete(): void {
    if (this.user) {
      this.userService.deleteUser(this.user.id);
      this.notificationService.addNotification('User deleted successfully');
      this.user = null;
    }
  }
}
