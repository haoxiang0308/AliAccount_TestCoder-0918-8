package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var wg sync.WaitGroup
	
	// 使用协程打印数字1到10
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go func(num int) {
			defer wg.Done()
			time.Sleep(time.Millisecond * 100) // 添加短暂延迟以显示并发效果
			fmt.Println(num)
		}(i)
	}
	
	// 等待所有协程完成
	wg.Wait()
	fmt.Println("All numbers printed!")
}