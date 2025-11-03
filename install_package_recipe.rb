# A Chef recipe to install a package
# This example installs the 'curl' package, but can be modified for other packages

# For Ubuntu/Debian systems
package 'curl' do
  action :install
end

# Example of how to install different packages based on platform
case node['platform_family']
when 'rhel', 'fedora'
  package 'curl' do
    action :install
  end
when 'debian'
  package 'curl' do
    action :install
  end
when 'suse'
  package 'curl' do
    action :install
  end
end

# You can also install multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end