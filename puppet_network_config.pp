# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']

  # Example: Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Exec['restart_network'],
  }

  # Example: Set hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Exec['set_hostname'],
  }

  # Example: Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Set hostname after file changes
  exec { 'set_hostname':
    command     => "hostname ${facts['hostname']}",
    refreshonly => true,
  }
}

# Define a network interface resource type
define network_interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  String $method = 'static'
) {
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Exec["restart_interface_${name}"],
  }

  # Restart specific interface
  exec { "restart_interface_${name}":
    command     => "/sbin/ifdown ${name} && /sbin/ifup ${name}",
    refreshonly => true,
  }
}