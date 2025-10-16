# Chef recipe to create a user

# Create a user with specified attributes
user 'newuser' do
  comment 'New User Account'
  uid 1001
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$1$hashed$passwd'  # This should be a properly hashed password
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'newuser'
  append true
end