# Puppet manifest to install Nginx server

class nginx_install {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure    => running,
    enable    => true,
    require   => Package['nginx'],
    subscribe => Package['nginx'],
  }

  # Basic configuration file for Nginx
  file { '/etc/nginx/sites-available/default':
    content => template('/workspace/nginx_default_site.erb'),
    require => Package['nginx'],
    notify  => Service['nginx'],
  }
}

# Apply the class
include nginx_install