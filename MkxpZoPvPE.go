package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var wg sync.WaitGroup
	
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go func(num int) {
			defer wg.Done()
			time.Sleep(time.Millisecond * 10) // 小延迟确保按顺序打印
			fmt.Println(num)
		}(i)
	}
	
	wg.Wait()
}