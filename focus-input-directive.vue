<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="This input will be automatically focused" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="This input will NOT be focused" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // When the bound element is inserted into the DOM...
      mounted: function (el) {
        // Focus the element
        el.focus()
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
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}
</style>