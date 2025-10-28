<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会在挂载时自动获得焦点" 
      class="focus-input"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有使用聚焦指令" 
      class="normal-input"
    />
    <br><br>
    <input 
      v-focus="{ delay: 2000 }"
      type="text" 
      placeholder="这个输入框会在2秒后获得焦点" 
      class="delayed-focus-input"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el, binding) {
        // 检查元素是否为可聚焦元素
        if (el && typeof el.focus === 'function') {
          const delay = binding.value?.delay || 0;
          
          // 如果有延迟设置，则在指定时间后聚焦
          if (delay > 0) {
            setTimeout(() => {
              el.focus();
            }, delay);
          } else {
            // 立即聚焦
            el.focus();
          }
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.focus-input, .normal-input, .delayed-focus-input {
  padding: 10px;
  margin: 10px 0;
  width: 300px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

.focus-input:focus, .delayed-focus-input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
</style>