# 示例 Crystal 代码，展示如何使用 Shard 包管理器
# 首先需要在项目根目录创建 shard.yml 文件
# 然后运行 `shards install` 安装依赖

require "json"
# 假设我们使用了一个名为 "some_shard" 的第三方库
# require "some_shard" 

# 定义一个简单的用户结构体
struct User
  include JSON::Serializable

  property id : Int32
  property name : String
  property email : String

  def initialize(@id : Int32, @name : String, @email : String)
  end
end

# 应用程序主类
class Application
  getter users : Array(User)

  def initialize
    @users = [] of User
  end

  def add_user(id : Int32, name : String, email : String)
    user = User.new(id, name, email)
    @users << user
    puts "用户 #{name} 添加成功!"
  end

  def list_users
    puts "\n当前用户列表:"
    @users.each do |user|
      puts "ID: #{user.id}, 姓名: #{user.name}, 邮箱: #{user.email}"
    end
  end

  def to_json
    @users.to_json
  end
end

# 主程序入口
app = Application.new
app.add_user(1, "张三", "zhangsan@example.com")
app.add_user(2, "李四", "lisi@example.com")
app.list_users

puts "\nJSON 输出:"
puts app.to_json

# 提示：要使用 Shard 包管理器
# 1. 在项目目录运行 `shards init` 创建 shard.yml
# 2. 编辑 shard.yml 添加依赖，例如:
#    dependencies:
#      some_shard:
#        github: user/some_shard
#        version: ~> 1.0
# 3. 运行 `shards install` 安装依赖
# 4. 在代码中使用 require "some_shard"
