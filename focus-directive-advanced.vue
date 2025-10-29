<template>
  <div>
    <h2>Vue自定义指令 - 高级聚焦功能</h2>
    
    <!-- 基础聚焦指令 -->
    <div>
      <label>基础聚焦输入框: </label>
      <input 
        type="text" 
        v-focus 
        placeholder="页面加载时自动获得焦点" 
      />
    </div>
    
    <!-- 条件聚焦指令 -->
    <div>
      <label>条件聚焦输入框: </label>
      <input 
        type="text" 
        v-focus="shouldFocus"
        placeholder="根据条件决定是否聚焦" 
      />
      <br>
      <button @click="toggleFocus">切换聚焦状态</button>
    </div>
    
    <!-- 延迟聚焦指令 -->
    <div>
      <label>延迟聚焦输入框: </label>
      <input 
        type="text" 
        v-focus="{ delay: 1000, value: true }"
        placeholder="1秒后自动获得焦点" 
      />
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdvancedFocusDirective',
  data() {
    return {
      shouldFocus: true
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
      // 为了演示效果，再次触发聚焦
      if(this.shouldFocus) {
        this.$nextTick(() => {
          // 这里可以触发重新聚焦
        });
      }
    }
  },
  directives: {
    // 定义名为 'focus' 的高级自定义指令
    focus: {
      mounted(el, binding) {
        // 根据绑定值决定是否聚焦
        let shouldFocus = true;
        
        if (typeof binding.value === 'boolean') {
          shouldFocus = binding.value;
        } else if (typeof binding.value === 'object') {
          shouldFocus = binding.value.value !== false;
        }
        
        if (shouldFocus) {
          const delay = typeof binding.value === 'object' ? binding.value.delay || 0 : 0;
          
          setTimeout(() => {
            el.focus();
          }, delay);
        }
      },
      updated(el, binding) {
        // 当绑定值更新时重新处理聚焦
        let shouldFocus = true;
        
        if (typeof binding.value === 'boolean') {
          shouldFocus = binding.value;
        } else if (typeof binding.value === 'object') {
          shouldFocus = binding.value.value !== false;
        }
        
        if (shouldFocus) {
          const delay = typeof binding.value === 'object' ? binding.value.delay || 0 : 0;
          
          setTimeout(() => {
            el.focus();
          }, delay);
        } else {
          el.blur(); // 如果不应该聚焦，则移除焦点
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
div > div {
  margin: 15px 0;
}
input {
  padding: 10px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #42b983;
  outline: none;
  background-color: #f8f9fa;
}
button {
  padding: 8px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin-top: 10px;
}
button:hover {
  background-color: #359c6d;
}
</style>