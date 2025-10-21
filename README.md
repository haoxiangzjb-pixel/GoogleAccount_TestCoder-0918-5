# Vue Focus Directive

This repository contains Vue custom directives for automatically focusing input elements.

## Files

1. `focus-directive.vue` - A complete Vue component demonstrating the focus directive in use
2. `focus-directive-plugin.js` - A reusable plugin that can be installed globally in your Vue application

## Usage

### Method 1: Using the plugin
```javascript
// For Vue 3:
import { createApp } from 'vue'
import FocusDirective from './focus-directive-plugin.js'
const app = createApp(App)
app.use(FocusDirective)

// For Vue 2:
import Vue from 'vue'
import { FocusDirectiveVue2 } from './focus-directive-plugin.js'
Vue.use(FocusDirectiveVue2)
```

After installing the plugin, you can use the `v-focus` directive in your templates:

```html
<template>
  <div>
    <!-- Focus immediately -->
    <input v-focus type="text" placeholder="Auto-focused input" />
    
    <!-- Focus after a delay (in milliseconds) -->
    <input v-focus="1000" type="text" placeholder="Focused after 1 second" />
  </div>
</template>
```

### Method 2: Using the directive locally in a component
See the `focus-directive.vue` file for an example of how to define and use the directive within a single component.

## Features

- Automatically focuses elements when they are mounted
- Supports optional delay before focusing
- Works with Vue 3 and Vue 2
- Can refocus when the binding value changes