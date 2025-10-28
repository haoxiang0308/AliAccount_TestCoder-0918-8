# Recipe to install curl package

package 'curl' do
  action :install
end

# Alternative example with specific package manager
# package 'curl' do
#   case node['platform_family']
#   when 'debian'
#     package_name 'curl'
#   when 'rhel', 'fedora'
#     package_name 'curl'
#   end
#   action :install
# end