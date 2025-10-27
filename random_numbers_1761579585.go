package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 添加短暂延迟以观察协程效果
	}
}

func main() {
	// 使用协程执行printNumbers函数
	go printNumbers()

	// 主协程等待一段时间以确保其他协程完成
	time.Sleep(2 * time.Second)
}