<!-- Vue自定义指令：聚焦输入框 -->
<template>
  <div class="focus-input-demo">
    <h2>Vue自定义指令 - 聚焦输入框示例</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会在挂载时自动聚焦"
    />
    <br><br>
    <input 
      type="text" 
      v-focus:delay="1000"
      placeholder="这个输入框会在1秒后聚焦"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义聚焦自定义指令
    focus: {
      // 在绑定元素的父组件被挂载后调用
      mounted(el, binding) {
        // 如果没有参数或参数为true，则立即聚焦
        if (!binding.arg) {
          el.focus();
          return;
        }
        
        // 如果有延迟参数，则延迟聚焦
        const delay = parseInt(binding.value) || 0;
        if (delay > 0) {
          setTimeout(() => {
            el.focus();
          }, delay);
        } else {
          el.focus();
        }
      },
      // 每次更新时重新聚焦
      updated(el, binding) {
        if (!binding.arg && binding.value !== binding.oldValue) {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-input-demo {
  padding: 20px;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>