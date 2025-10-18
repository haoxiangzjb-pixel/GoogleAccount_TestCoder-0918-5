# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure => running,
    enable => true,
    require => Package['apache2'],
  }

  # Basic configuration file
  file { '/etc/apache2/sites-available/000-default.conf':
    content => template('apache/000-default.conf.erb'),
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_install