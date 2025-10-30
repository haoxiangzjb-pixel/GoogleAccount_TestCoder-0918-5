package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
	}
}

func main() {
	// 启动一个goroutine来打印数字
	go printNumbers()
	
	// 等待goroutine完成执行
	time.Sleep(100 * time.Millisecond)
}