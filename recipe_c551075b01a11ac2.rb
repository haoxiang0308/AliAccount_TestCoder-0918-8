# A simple Chef recipe to install a package

package 'curl' do
  action :install
end

# This recipe installs the curl package on the system
# It works on both Debian/Ubuntu (where it's curl) and RHEL/CentOS (where it's also curl)
