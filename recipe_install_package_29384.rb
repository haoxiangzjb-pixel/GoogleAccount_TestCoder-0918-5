#
# Cookbook:: my_cookbook
# Recipe:: install_package
#
# Copyright:: 2025, Your Name
#

# Install a package (using 'curl' as an example package)
package 'curl' do
  action :install
end

# Example of installing different packages based on platform
case node['platform_family']
when 'debian'
  package 'wget' do
    action :install
  end
when 'rhel', 'fedora'
  package 'wget' do
    action :install
  end
end

# You can also install packages with specific options
package 'vim' do
  action :install
  # You could add options like version, response_file, etc.
end