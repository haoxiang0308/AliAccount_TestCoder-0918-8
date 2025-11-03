# Recipe to install curl package
#
# Cookbook Name:: my_cookbook
# Recipe:: curl

# Install curl package
package 'curl' do
  action :install
end