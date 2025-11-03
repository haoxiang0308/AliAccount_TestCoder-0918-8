import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { UserService } from './user.service';
import { UserComponent } from './user.component';
import { UserProfileComponent } from './user-profile/user-profile.component';
import { UserListComponent } from './user-list/user-list.component';

@NgModule({
  declarations: [
    UserComponent,
    UserProfileComponent,
    UserListComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    UserService
  ],
  bootstrap: []
})
export class UserModule { }