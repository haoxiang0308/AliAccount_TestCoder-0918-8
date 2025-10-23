import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  location: string;
  website?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" [alt]="userProfile.name" class="profile-avatar">
          <div class="profile-basic-info">
            <h1>{{ userProfile.name }}</h1>
            <p class="profile-email">{{ userProfile.email }}</p>
            <p class="profile-join-date">Joined: {{ userProfile.joinDate | date:'longDate' }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Location:</strong>
            <span>{{ userProfile.location }}</span>
          </div>
          
          <div class="detail-item" *ngIf="userProfile.website">
            <strong>Website:</strong>
            <a [href]="userProfile.website" target="_blank">{{ userProfile.website }}</a>
          </div>
          
          <div class="detail-item">
            <strong>Bio:</strong>
            <p>{{ userProfile.bio }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      background-color: #fff;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .profile-email {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-join-date {
      color: #888;
      font-size: 14px;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 100px;
      color: #333;
    }
    
    .detail-item p {
      margin: 5px 0;
      color: #555;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100x100/4285f4/ffffff?text=JD',
    bio: 'Software developer passionate about creating amazing user experiences. I love working with Angular, TypeScript, and modern web technologies.',
    joinDate: new Date('2022-01-15'),
    location: 'San Francisco, CA',
    website: 'https://johndoe.example.com'
  };

  constructor() { }

  ngOnInit(): void {
    // Initialization logic can go here
  }
}