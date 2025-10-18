# Chef recipe to install web server packages
# This recipe installs the 'nginx' package as an example

package 'nginx' do
  action :install
end

# Additional configuration could be added here
service 'nginx' do
  action [:enable, :start]
end