<template>
  <div>
    <h2>Vue自定义指令示例 - 自动聚焦输入框</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会在页面加载时自动获得焦点" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有自动聚焦指令" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素挂载到DOM时...
      mounted(el) {
        // 聚焦到元素
        el.focus();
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
input {
  padding: 10px;
  margin: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #42b983;
  outline: none;
}
</style>