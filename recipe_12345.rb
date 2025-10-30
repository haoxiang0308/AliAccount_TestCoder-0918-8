# Recipe to install a package
# This is a sample Chef recipe for installing a package

package 'curl' do
  action :install
end

# You can add more packages as needed
# Example:
# package 'wget' do
#   action :install
# end