# A Chef recipe to install a package
# This recipe installs the 'curl' package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install any package by changing 'curl' 
# to the package name you need. The :install action ensures the package
# is present on the system.