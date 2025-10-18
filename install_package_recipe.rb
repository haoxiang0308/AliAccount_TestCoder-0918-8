# Chef recipe to install a package
# This recipe installs the 'curl' package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install any package you need
# For example, to install multiple packages:
#
# %w[git vim curl wget].each do |pkg|
#   package pkg do
#     action :install
#   end
# end