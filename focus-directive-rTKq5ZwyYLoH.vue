<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动获得焦点" />
    <br><br>
    <input v-model="inputValue" type="text" placeholder="普通输入框" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只会获得一次焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      inputValue: ''
    }
  },
  directives: {
    // 自定义聚焦指令 - 每次元素更新时都会聚焦
    focus: {
      mounted(el) {
        el.focus();
      },
      updated(el) {
        el.focus();
      }
    },
    // 自定义聚焦指令 - 只在挂载时聚焦一次
    focusOnce: {
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
}

input {
  padding: 8px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>