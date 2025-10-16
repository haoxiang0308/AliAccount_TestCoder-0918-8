<template>
  <div>
    <h2>Advanced Vue Focus Directive Example</h2>
    <input v-advanced-focus type="text" placeholder="This input gets focused with delay" />
    <br><br>
    <input v-advanced-focus="{ delay: 2000 }" type="text" placeholder="This input gets focused after 2 seconds" />
    <br><br>
    <input type="text" placeholder="This input is not focused by directive" />
  </div>
</template>

<script>
export default {
  name: 'AdvancedFocusDirectiveExample',
  directives: {
    advancedFocus: {
      // More advanced directive definition with options
      mounted(el, binding) {
        const delay = binding.value?.delay || 0;
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>