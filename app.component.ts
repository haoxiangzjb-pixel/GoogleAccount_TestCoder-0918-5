import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="app-container">
      <h1>User Profile Example</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  styles: [`
    .app-container {
      padding: 20px;
      max-width: 800px;
      margin: 0 auto;
    }
  `]
})
export class AppComponent {
  sampleUser: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer passionate about web technologies.',
    joinDate: new Date('2022-01-15'),
    location: 'San Francisco, CA'
  };
}