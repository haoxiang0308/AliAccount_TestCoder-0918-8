# Chef recipe to install a package
# This recipe installs a common utility package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install any package you need
# For example, you could replace 'curl' with 'git', 'vim', 'nginx', etc.