<template>
  <div class="counter-container">
    <button @click="incrementCount" class="counter-button">
      Clicked {{ count }} times
    </button>
  </div>
</template>

<script>
export default {
  name: 'ClickCounter',
  data() {
    return {
      count: 0
    };
  },
  methods: {
    incrementCount() {
      this.count++;
    }
  }
};
</script>

<style scoped>
.counter-container {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 20px;
}

.counter-button {
  padding: 12px 24px;
  font-size: 16px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.counter-button:hover {
  background-color: #369970;
}
</style>
