import { Component, Input, Output, EventEmitter } from '@angular/core';
import { User } from '../models/user.interface';

@Component({
  selector: 'app-user-list',
  template: `
    <div class="user-list">
      <div 
        *ngFor="let user of users" 
        class="user-item"
        [class.selected]="user.id === selectedUser?.id"
        (click)="selectUser(user)"
      >
        <h3>{{ user.name }}</h3>
        <p>{{ user.email }}</p>
      </div>
    </div>
  `,
  styleUrls: ['./user-list.component.css']
})
export class UserListComponent {
  @Input() users: User[] = [];
  @Output() userSelected = new EventEmitter<User>();
  selectedUser: User | null = null;

  selectUser(user: User): void {
    this.selectedUser = user;
    this.userSelected.emit(user);
  }
}