import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  address?: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          alt="{{user.firstName}} {{user.lastName}}" 
          class="profile-avatar">
        <div class="default-avatar" *ngIf="!user.avatar">
          {{user.firstName.charAt(0)}}{{user.lastName.charAt(0)}}
        </div>
        <div class="profile-basic-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="user-email">{{user.email}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{user.phone || 'Not provided'}}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{user.address || 'Not provided'}}</span>
        </div>
        
        <div class="detail-item">
          <label>Member since:</label>
          <span>{{user.joinDate | date}}</span>
        </div>
        
        <div class="detail-item bio-section" *ngIf="user.bio">
          <label>About:</label>
          <p>{{user.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .user-email {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 12px;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 120px;
      color: #555;
    }
    
    .bio-section {
      flex-direction: column;
    }
    
    .bio-section label {
      margin-bottom: 5px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}