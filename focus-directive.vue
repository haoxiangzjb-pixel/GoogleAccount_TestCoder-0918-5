<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after a delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Global focus directive
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Directive with delay option
    focusDelay: {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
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
</style>