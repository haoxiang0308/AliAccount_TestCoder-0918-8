<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-with-condition :type="inputType" :placeholder="placeholderText" />
    <br><br>
    <button @click="toggleFocus">切换聚焦到条件输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    },
    // 带条件的聚焦指令
    focusWithCondition: {
      mounted(el, binding) {
        // 可以根据条件决定是否聚焦
        if (binding.value !== false) {
          el.focus();
        }
      },
      updated(el, binding) {
        // 当绑定值更新时，再次检查是否需要聚焦
        if (binding.value !== false) {
          el.focus();
        }
      }
    }
  },
  data() {
    return {
      inputType: 'text',
      placeholderText: '带条件的聚焦输入框',
      shouldFocus: true
    }
  },
  methods: {
    toggleFocus() {
      // 更新聚焦状态
      this.shouldFocus = !this.shouldFocus;
    }
  },
  computed: {
    // 为指令提供动态值
    focusCondition() {
      return this.shouldFocus;
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #45a049;
}
</style>