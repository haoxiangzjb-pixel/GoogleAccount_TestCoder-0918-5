# Recipe to install a package
#
# This recipe installs a package using Chef's package resource.

package 'curl' do
  action :install
end