class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, home_dir = nil)
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    # Simulamos la creación del usuario
    @users[username] = {
      password: password,
      home_dir: home_dir || "/home/#{username}",
      created_at: Time.now
    }
    
    puts "Usuario #{username} creado exitosamente."
    true
  end

  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def list_users
    puts "Usuarios del sistema:"
    @users.each do |username, details|
      puts "- #{username} (creado: #{details[:created_at]})"
    end
  end

  def user_exists?(username)
    @users.key?(username)
  end

  def change_password(username, new_password)
    if @users.key?(username)
      @users[username][:password] = new_password
      puts "Contraseña actualizada para el usuario #{username}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  puppet.create_user("juan", "mipassword123")
  puppet.create_user("ana", "otro_password", "/home/ana_personal")
  puppet.list_users()
  puppet.change_password("juan", "nuevo_password")
  puppet.delete_user("ana")
  puppet.list_users()
end