# Chef recipe to create a user

user 'testuser' do
  comment 'Test User'
  uid 12345
  gid 'users'
  home '/home/testuser'
  shell '/bin/bash'
  password '$1$hashedpassword$example'  # This is a placeholder hash
  action [:create, :manage]
end

# Ensure the user's home directory is created
directory '/home/testuser' do
  owner 'testuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end