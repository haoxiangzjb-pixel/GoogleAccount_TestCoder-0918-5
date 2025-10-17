# A Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['primary_mac'] ? {
    /./ => $facts['networking']['routes'].filter |$route| { $route['network'] == '0.0.0.0' }.first['gateway'],
    default => undef,
  }

  # Example network configuration resources
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interface.erb'),
    notify  => Exec['restart_network'],
    require => Package['network-manager'],
  }

  # Install required package
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/resolv.conf.epp'),
  }
}

# A more specific network configuration example
class puppet_network_config::interface (
  String $name,
  String $ip,
  String $netmask,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
) {
  # Network interface configuration
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/ifcfg.epp', {
      interface_name => $name,
      ip_address     => $ip,
      netmask        => $netmask,
      gateway        => $gateway,
      dns_servers    => $dns_servers,
    }),
    notify  => Service['network'],
  }

  service { 'network':
    ensure  => running,
    enable  => true,
  }
}