(* OCaml数学模块接口 - 定义公共函数签名 *)
module Math : sig
  (* 基础运算 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float
  
  (* 幂运算 *)
  val power : float -> float -> float
  val square : float -> float
  val cube : float -> float
  
  (* 平方根 *)
  val sqrt : float -> float
  
  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  val asin : float -> float
  val acos : float -> float
  val atan : float -> float
  val atan2 : float -> float -> float
  
  (* 指数和对数 *)
  val exp : float -> float
  val log : float -> float  (* 自然对数 *)
  val log10 : float -> float  (* 以10为底的对数 *)
  
  (* 绝对值 *)
  val abs : float -> float
  
  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float
  
  (* 取整函数 *)
  val floor : float -> float
  val ceil : float -> float
  val round : float -> float
  
  (* 符号函数 *)
  val sign : float -> float
  
  (* 常数 *)
  val pi : float
  val e : float  (* 自然对数的底 *)
  
  (* 弧度与度数转换 *)
  val radians_to_degrees : float -> float
  val degrees_to_radians : float -> float
  
  (* 阶乘函数 *)
  val factorial : int -> int
  
  (* 模运算 *)
  val modulo : float -> float -> float
  
  (* 距离计算 *)
  val distance_2d : float -> float -> float -> float -> float
  
  (* 生成指定范围内的随机数 *)
  val random_range : float -> float -> float
end