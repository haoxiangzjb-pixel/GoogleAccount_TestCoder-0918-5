// Vue 3 Focus Directive Plugin
const FocusDirective = {
  // Default installation function
  install(app) {
    // Register the focus directive globally
    app.directive('focus', {
      // Called after the element is inserted into the DOM
      mounted(el, binding) {
        // Check if a delay is specified in the binding value
        const delay = binding.value || 0;
        
        if (delay > 0) {
          // Focus after the specified delay
          setTimeout(() => {
            el.focus();
          }, delay);
        } else {
          // Focus immediately
          el.focus();
        }
      },
      
      // Called when the component updates but before children update
      updated(el, binding) {
        // Only refocus if the binding value has changed and is true
        if (binding.value && binding.oldValue !== binding.value) {
          el.focus();
        }
      }
    });
  }
};

// For Vue 2 compatibility
const FocusDirectiveVue2 = {
  install(Vue) {
    Vue.directive('focus', {
      bind() {},
      inserted(el, binding) {
        const delay = binding.value || 0;
        
        if (delay > 0) {
          setTimeout(() => {
            el.focus();
          }, delay);
        } else {
          el.focus();
        }
      },
      update(el, binding) {
        if (binding.value && binding.oldValue !== binding.value) {
          el.focus();
        }
      }
    });
  }
};

// Export both versions
export { FocusDirective as default, FocusDirectiveVue2 };

// Example usage:
// For Vue 3:
// import { createApp } from 'vue'
// import FocusDirective from './focus-directive-plugin.js'
// const app = createApp(App)
// app.use(FocusDirective)

// For Vue 2:
// import Vue from 'vue'
// import { FocusDirectiveVue2 } from './focus-directive-plugin.js'
// Vue.use(FocusDirectiveVue2)