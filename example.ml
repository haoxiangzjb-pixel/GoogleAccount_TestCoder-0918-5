(* 示例程序 - 演示Math模块的使用 *)
open Math_module

let () =
  Printf.printf "OCaml Math Module 示例\n";
  Printf.printf "========================\n";
  
  (* 基础运算 *)
  Printf.printf "基础运算:\n";
  Printf.printf "2.5 + 3.7 = %f\n" (Math.add 2.5 3.7);
  Printf.printf "10.0 - 4.2 = %f\n" (Math.subtract 10.0 4.2);
  Printf.printf "3.0 * 4.5 = %f\n" (Math.multiply 3.0 4.5);
  Printf.printf "15.0 / 3.0 = %f\n" (Math.divide 15.0 3.0);
  
  (* 幂运算和平方根 *)
  Printf.printf "\n幂运算和平方根:\n";
  Printf.printf "2.0^8 = %f\n" (Math.power 2.0 8.0);
  Printf.printf "平方根(16.0) = %f\n" (Math.sqrt 16.0);
  Printf.printf "2.5的平方 = %f\n" (Math.square 2.5);
  Printf.printf "2.0的立方 = %f\n" (Math.cube 2.0);
  
  (* 三角函数 *)
  Printf.printf "\n三角函数 (使用π/4, 即45度):\n";
  let angle = Math.pi /. 4.0 in
  Printf.printf "sin(π/4) = %f\n" (Math.sin angle);
  Printf.printf "cos(π/4) = %f\n" (Math.cos angle);
  Printf.printf "tan(π/4) = %f\n" (Math.tan angle);
  
  (* 对数和指数 *)
  Printf.printf "\n对数和指数:\n";
  Printf.printf "e^2 = %f\n" (Math.exp 2.0);
  Printf.printf "ln(e) = %f\n" (Math.log Math.e);
  Printf.printf "log10(100) = %f\n" (Math.log10 100.0);
  
  (* 取整函数 *)
  Printf.printf "\n取整函数:\n";
  Printf.printf "floor(3.7) = %f\n" (Math.floor 3.7);
  Printf.printf "ceil(3.2) = %f\n" (Math.ceil 3.2);
  Printf.printf "round(3.7) = %f\n" (Math.round 3.7);
  Printf.printf "round(3.2) = %f\n" (Math.round 3.2);
  
  (* 常数 *)
  Printf.printf "\n数学常数:\n";
  Printf.printf "π = %f\n" Math.pi;
  Printf.printf "e = %f\n" Math.e;
  
  (* 角度转换 *)
  Printf.printf "\n角度转换:\n";
  Printf.printf "90度 = %f 弧度\n" (Math.degrees_to_radians 90.0);
  Printf.printf "π/2 弧度 = %f 度\n" (Math.radians_to_degrees (Math.pi /. 2.0));
  
  (* 阶乘 *)
  Printf.printf "\n阶乘:\n";
  Printf.printf "5! = %d\n" (Math.factorial 5);
  
  (* 距离计算 *)
  Printf.printf "\n距离计算:\n";
  Printf.printf "点(0,0)到点(3,4)的距离 = %f\n" (Math.distance_2d 0.0 0.0 3.0 4.0);
  
  (* 随机数 *)
  Printf.printf "\n随机数 [1.0, 10.0]:\n";
  for i = 1 to 5 do
    Printf.printf "随机数 %d: %f\n" i (Math.random_range 1.0 10.0)
  done;
  
  Printf.printf "\n示例执行完成!\n"