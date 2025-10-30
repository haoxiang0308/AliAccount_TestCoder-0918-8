# Recipe to install git package
#
# Cookbook Name:: random_cookbook
# Recipe:: default

# Install the git package
package 'git' do
  action :install
end