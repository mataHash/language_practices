<script setup lang="ts">
const msg: string = 'Hello mf world'
const log_msg: string = 'this is a log'

function log() {
  console.log(log_msg)
}
</script>

<template>
  <h1>
    {{ msg }}
  </h1>
  <button @click="log">
    {{ log_msg }}
  </button>
</template>

<style scoped>
h1 {
  color: red;
}
</style>
