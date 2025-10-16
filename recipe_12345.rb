# A Chef recipe to install a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# Additional example with conditional logic
package 'wget' do
  action :install
  not_if 'which wget'  # Only install if wget is not already present
end