<template>
  <div>
    <h2>Vue自定义指令示例 - 聚焦输入框</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义指令
    focus: {
      mounted(el) {
        // 当元素挂载时自动聚焦
        el.focus();
      }
    }
  },
  mounted() {
    // 另一种实现方式：通过全局指令
    // Vue.directive('focus', {
    //   mounted(el) {
    //     el.focus();
    //   }
    // })
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 2px solid #42b983;
  border-radius: 4px;
}

input:focus {
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}
</style>