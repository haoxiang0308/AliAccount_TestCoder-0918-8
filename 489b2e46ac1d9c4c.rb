# Chef recipe to install a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# You can customize this recipe by changing the package name
# or adding additional configuration as needed