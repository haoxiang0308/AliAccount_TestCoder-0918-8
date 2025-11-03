import { Component, Input } from '@angular/core';
import { User } from '../models/user.interface';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>{{ user.name }}'s Profile</h2>
      <div class="profile-info">
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        <div *ngIf="user.address" class="address">
          <h3>Address</h3>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
        </div>
        <div *ngIf="user.company" class="company">
          <h3>Company</h3>
          <p>{{ user.company.name }}</p>
          <p>{{ user.company.catchPhrase }}</p>
        </div>
      </div>
    </div>
  `,
  styleUrls: ['./user-profile.component.css']
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}