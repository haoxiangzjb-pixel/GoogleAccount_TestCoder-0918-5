# Puppet class for network configuration
class puppet_network_config {
  # Define network interfaces
  define network_interface(
    String $ip_address,
    String $netmask = '255.255.255.0',
    String $gateway = undef,
    Boolean $enable = true
  ) {
    # Create network interface configuration
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Example usage - defining an interface
  network_interface { 'eth0':
    ip_address => '192.168.1.100',
    netmask    => '255.255.255.0',
    gateway    => '192.168.1.1',
  }
}