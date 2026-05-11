# Crystal 示例程序 - 使用 Shard 包管理器
#
# 此示例演示如何在 Crystal 项目中使用 Shard 依赖管理
#
# 使用方法:
# 1. 创建 shard.yml 文件定义依赖
# 2. 运行 shards install 安装依赖
# 3. 运行 crystal run 文件名.cr 执行

require "json"

# 一个简单的用户结构
struct User
  include JSON::Serializable
  
  property id : Int32
  property name : String
  property email : String
end

# 主程序
class Application
  def initialize
    @users = [] of User
  end

  def add_user(id : Int32, name : String, email : String)
    user = User.new(id: id, name: name, email: email)
    @users << user
    puts "用户 #{name} 添加成功!"
  end

  def list_users
    puts "\n=== 用户列表 ==="
    @users.each do |user|
      puts "ID: #{user.id}, 姓名: #{user.name}, 邮箱: #{user.email}"
    end
    puts "================\n"
  end

  def to_json
    @users.to_json
  end
end

# 示例：使用 HTTP 客户端（通常需要 shard 如 http-client 扩展）
def fetch_example
  # 这是一个示例，展示如何使用外部库
  # 在实际项目中，您会在 shard.yml 中添加依赖
  # 例如:
  # dependencies:
  #   http_client_ext:
  #     github: some-user/http_client_ext
  #     version: ~> 1.0.0
  
  puts "提示：要使用第三方库，请创建 shard.yml 并运行 shards install"
end

# 程序入口
app = Application.new

# 添加一些示例用户
app.add_user(1, "张三", "zhangsan@example.com")
app.add_user(2, "李四", "lisi@example.com")
app.add_user(3, "王五", "wangwu@example.com")

# 列出所有用户
app.list_users

# 输出 JSON 格式
puts "\nJSON 输出:"
puts app.to_json

# 展示 Shard 使用提示
puts "\n"
fetch_example

puts "\nCrystal 程序执行完成!"
