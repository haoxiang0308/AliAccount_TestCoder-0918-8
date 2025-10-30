# Chef recipe to create a user

# Create a user with specified attributes
user 'chef_user' do
  comment 'User created by Chef recipe'
  uid 1001
  gid 'users'
  home '/home/chef_user'
  shell '/bin/bash'
  password '$1$somepassword$hash' # This is a placeholder hash
  manage_home true
  action [:create]
end

# Create the user's group as well
group 'chef_user' do
  gid 1001
  members 'chef_user'
  action [:create]
end