import { Component, OnInit } from '@angular/core';
import { UserService } from './user.service';
import { User } from './models/user.interface';

@Component({
  selector: 'app-user',
  template: `
    <div class="user-container">
      <h2>Users</h2>
      <app-user-list [users]="users" (userSelected)="onUserSelected($event)"></app-user-list>
      <app-user-profile *ngIf="selectedUser" [user]="selectedUser"></app-user-profile>
    </div>
  `,
  styleUrls: ['./user.component.css']
})
export class UserComponent implements OnInit {
  users: User[] = [];
  selectedUser: User | null = null;

  constructor(private userService: UserService) { }

  ngOnInit(): void {
    this.loadUsers();
  }

  loadUsers(): void {
    this.userService.getUsers().subscribe(
      (data: User[]) => {
        this.users = data;
      },
      error => {
        console.error('Error loading users:', error);
      }
    );
  }

  onUserSelected(user: User): void {
    this.selectedUser = user;
  }
}