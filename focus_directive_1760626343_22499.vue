<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮后这个输入框会获得焦点" ref="dynamicFocusInput" />
    <br><br>
    <button @click="focusInput">聚焦第三个输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        // mounted 钩子在绑定元素的父组件
        // 及他自己的所有子节点都挂载完成后调用
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        // 在包含组件的 VNode 及其子组件的 VNode 更新后调用
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  methods: {
    focusInput() {
      // 通过修改数据来触发聚焦指令
      this.$refs.dynamicFocusInput.focus();
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
button {
  padding: 8px 16px;
  background-color: #409eff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #66b1ff;
}
</style>