# A Chef recipe to install a package
# This is a simple recipe that installs the curl package

package 'curl' do
  action :install
end

# Additional example with conditional installation
package 'git' do
  action :install
  not_if { ::File.exist?('/usr/bin/git') } # Only install if git is not already installed
end

# Example of installing a package with a specific version
# package 'nginx' do
#   version '1.14.0'
#   action :install
# end