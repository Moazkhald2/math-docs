/**
 * Mindmap integration for math-docs using markmap
 * 
 * Usage: Add a code block with class `mindmap` in your markdown:
 * 
 * ```{mindmap}
 * # Quadratic Equations
 * ## Forms
 * - Standard: $ax^2 + bx + c = 0$
 * - Vertex: $a(x-h)^2 + k$
 * - Factored: $a(x-r_1)(x-r_2)$
 * ## Solutions
 * - Quadratic Formula: $x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}$
 * - Factoring
 * - Completing Square
 * ## Discriminant $D = b^2 - 4ac$
 * - $D > 0$: Two real roots
 * - $D = 0$: One real root
 * - $D < 0$: Complex roots
 * ```
 */

(function () {
  'use strict';

  // Load markmap dependencies dynamically
  function loadMarkmap() {
    return new Promise((resolve, reject) => {
      if (typeof markmap !== 'undefined') {
        resolve();
        return;
      }

      const link = document.createElement('link');
      link.rel = 'stylesheet';
      link.href = 'https://cdn.jsdelivr.net/npm/markmap-view@0.18.0/dist/style.css';
      document.head.appendChild(link);

      const script = document.createElement('script');
      script.src = 'https://cdn.jsdelivr.net/npm/markmap-lib@0.18.0/dist/browser/index.js';
      script.onload = () => {
        const viewScript = document.createElement('script');
        viewScript.src = 'https://cdn.jsdelivr.net/npm/markmap-view@0.18.0/dist/browser/index.js';
        viewScript.onload = resolve;
        viewScript.onerror = reject;
        document.head.appendChild(viewScript);
      };
      script.onerror = reject;
      document.head.appendChild(script);
    });
  }

  function setupMindmapBlocks() {
    const blocks = document.querySelectorAll('pre code.language-mindmap');
    blocks.forEach((codeBlock) => {
      const pre = codeBlock.closest('pre');
      if (!pre) return;

      const container = document.createElement('div');
      container.className = 'mindmap-container';

      const source = document.createElement('div');
      source.className = 'mindmap-source';
      source.textContent = codeBlock.textContent;

      container.appendChild(source);
      pre.parentNode.replaceChild(container, pre);
    });
  }

  // Render all mindmap containers on the page
  async function renderMindmaps() {
    try {
      setupMindmapBlocks();
      await loadMarkmap();

      const containers = document.querySelectorAll('.mindmap-container');
      if (containers.length === 0) return;

      const { Markmap } = window.markmap;
      const { Transformer } = window.markmap;

      for (const container of containers) {
        const source = container.querySelector('.mindmap-source');
        if (!source) continue;

        const markdown = source.textContent;
        const transformer = new Transformer();
        const { root } = transformer.transform(markdown);

        Markmap.create(container, {
          zoomEnable: true,
          zoomScaleMax: 5,
          panEvent: true,
          duration: 300,
          maxWidth: 300,
          colorFreezeLevel: 2,
          nodeMinHeight: 24,
          spacingVertical: 8,
          spacingHorizontal: 15,
          paddingX: 12,
          paddingY: 6,
          fitRatio: 1,
        }, root);
      }
    } catch (err) {
      console.warn('Mindmap rendering failed:', err.message);
    }
  }

  // Auto-render on DOMContentLoaded
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', renderMindmaps);
  } else {
    renderMindmaps();
  }

  // Also re-render when Quarto navigation updates content
  document.addEventListener('quarto:page-loaded', renderMindmaps);

})();
