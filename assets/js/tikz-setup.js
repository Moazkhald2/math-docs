/**
 * TikZ diagram rendering for math-docs using TikZJax
 * 
 * Renders TikZ code blocks in the browser to SVG geometry figures.
 * 
 * Usage in .qmd files:
 * 
 * ```{tikz}
 * \begin{tikzpicture}
 *   \draw (0,0) circle (1);
 *   \draw[->] (-1.5,0) -- (1.5,0) node[right] {$x$};
 *   \draw[->] (0,-1.5) -- (0,1.5) node[above] {$y$};
 *   \filldraw[blue] (0,0) circle (2pt);
 * \end{tikzpicture}
 * ```
 */

(function () {
  'use strict';

  function loadTikZJax() {
    return new Promise((resolve, reject) => {
      // Check if already loaded
      if (document.querySelector('script[src*="tikzjax"]')) {
        // Wait for any pending renders
        const check = setInterval(() => {
          const imgs = document.querySelectorAll('img.tikz-rendered');
          const scripts = document.querySelectorAll('script[type="text/tikz"]');
          if (imgs.length > 0 || scripts.length === 0) {
            clearInterval(check);
            resolve();
          }
        }, 500);
        setTimeout(() => { clearInterval(check); resolve(); }, 5000);
        return;
      }

      // Load CSS
      const link = document.createElement('link');
      link.rel = 'stylesheet';
      link.href = 'https://cdn.jsdelivr.net/npm/@planktimerr/tikzjax@1.0.7/dist/fonts.css';
      document.head.appendChild(link);

      // Load JS
      const script = document.createElement('script');
      script.src = 'https://cdn.jsdelivr.net/npm/@planktimerr/tikzjax@1.0.7/dist/tikzjax.js';
      script.onload = resolve;
      script.onerror = reject;
      document.head.appendChild(script);
    });
  }

  // Convert code blocks with class 'tikz' into TikZJax script tags
  function setupTikZBlocks() {
    const blocks = document.querySelectorAll('pre code.tikz');
    blocks.forEach((codeBlock) => {
      const pre = codeBlock.closest('pre');
      if (!pre) return;

      const wrapper = document.createElement('div');
      wrapper.className = 'tikz-container';
      wrapper.style.cssText = 'text-align: center; margin: 1rem 0; overflow-x: auto;';

      const script = document.createElement('script');
      script.type = 'text/tikz';
      script.textContent = codeBlock.textContent;

      wrapper.appendChild(script);
      pre.parentNode.replaceChild(wrapper, pre);
    });
  }

  async function init() {
    setupTikZBlocks();
    
    const hasTikZ = document.querySelectorAll('script[type="text/tikz"]').length > 0;
    if (hasTikZ) {
      try {
        await loadTikZJax();
      } catch (err) {
        console.warn('TikZJax failed to load:', err.message);
      }
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }

  // Re-run on Quarto page navigation
  document.addEventListener('quarto:page-loaded', () => {
    setupTikZBlocks();
    // Trigger TikZJax to re-process
    const event = new Event('DOMContentLoaded');
    document.dispatchEvent(event);
  });

})();
