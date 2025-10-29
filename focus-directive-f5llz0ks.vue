<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-click type="text" placeholder="点击按钮来聚焦这个输入框" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      focused: false
    }
  },
  methods: {
    focusInput() {
      this.focused = true;
    }
  },
  directives: {
    // 自定义聚焦指令 - 页面加载时自动聚焦
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 点击时聚焦指令
    focusOnClick: {
      mounted(el, binding) {
        const vm = binding.instance;
        // 监听data变化来决定是否聚焦
        vm.$watch(() => vm.focused, (focused) => {
          if (focused) {
            el.focus();
            vm.focused = false; // 重置状态
          }
        });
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
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 12px;
  margin-left: 10px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #0056b3;
}
</style>