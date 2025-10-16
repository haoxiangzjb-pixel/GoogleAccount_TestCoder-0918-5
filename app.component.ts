import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <h1>User Profile Example</h1>
    <app-user-profile [user]="sampleUser"></app-user-profile>
  `,
})
export class AppComponent {
  sampleUser: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    bio: 'Software developer with 5 years of experience specializing in Angular and TypeScript.',
    joinDate: new Date('2020-05-15'),
    avatar: 'https://via.placeholder.com/100x100/007bff/ffffff?text=JD'
  };
}