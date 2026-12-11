/* Clean Design System: preset per Tailwind CSS v3.
   Uso: tailwind.config.js -> presets: [require('./preset.js')]
   Importa tokens.css nel CSS globale: ogni valore qui punta a una sua variabile con var(),
   così i quattro temi (light, dark, graphite, midnight) funzionano con data-theme.
   Gli stessi nomi di theme.css (Tailwind v4). Lo spacing di default (4 px) resta invariato.
   Nota v3: i colori sono var() semplici, quindi i modificatori di opacità (bg-page/50) non funzionano. */

const plugin = require('tailwindcss/plugin');

const v = (name) => `var(--${name})`;

const states = ['success', 'warning', 'danger', 'info', 'indigo'];
const stateColors = Object.fromEntries(
  states.flatMap((s) => [
    [s, v(`${s}-high-em`)],
    [`${s}-text`, v(`${s}-med-em`)],
    [`${s}-soft`, v(`${s}-low-em`)],
  ])
);

// [dimensione, interlinea, tracking, peso], uguali agli stili Figma e alle classi .t-*
const textStyles = {
  hero: ['56px', '60px', '-0.03em', '600'],
  'title-lg': ['34px', '41px', '-0.02em', '700'],
  'title-1': ['28px', '34px', '-0.015em', '600'],
  'title-2': ['22px', '28px', '-0.01em', '600'],
  'title-3': ['20px', '25px', '-0.01em', '600'],
  headline: ['17px', '22px', '-0.005em', '600'],
  body: ['17px', '24px', '-0.005em', '400'],
  callout: ['16px', '21px', '-0.003em', '400'],
  subhead: ['15px', '20px', '-0.002em', '400'],
  'subhead-e': ['15px', '20px', '-0.002em', '500'],
  footnote: ['13px', '18px', '0em', '400'],
  'footnote-e': ['13px', '18px', '0em', '500'],
  caption: ['12px', '16px', '0em', '500'],
};

const themes = ['light', 'dark', 'graphite', 'midnight'];

module.exports = {
  theme: {
    extend: {
      colors: {
        // Superfici
        page: v('surface-special-l1-d0'),
        surface: v('surface-special-l0-d1'),
        elevated: v('surface-special-l0-d2'),
        fill: v('surface-special-l2-d3'),
        'fill-hover': v('surface-special-l3-d4'),
        glass: v('surface-glass'),
        s0: v('surface-s0'),
        s1: v('surface-s1'),
        s2: v('surface-s2'),
        s3: v('surface-s3'),
        s4: v('surface-s4'),
        s5: v('surface-s5'),
        // Testo
        'ink-high': v('text-high-em'),
        'ink-med': v('text-med-em'),
        'ink-low': v('text-low-em'),
        'on-accent': v('text-on-accent'),
        inverse: v('text-inverse'),
        // Accento
        accent: v('accent-high-em'),
        'accent-hover': v('accent-high-em-hover'),
        'accent-text': v('accent-med-em'),
        'accent-soft': v('accent-low-em'),
        // Bordi e focus
        line: v('border-low-em'),
        'line-strong': v('border-med-em'),
        'line-high': v('border-high-em'),
        focus: v('border-focus'),
        // Stati
        ...stateColors,
        // Grafici
        'chart-1': v('chart-1'),
        'chart-2': v('chart-2'),
        'chart-3': v('chart-3'),
        'chart-4': v('chart-4'),
        'chart-5': v('chart-5'),
        'chart-6': v('chart-6'),
        'chart-grid': v('chart-grid'),
      },
      borderRadius: {
        none: v('radius-none'),
        xs: v('radius-xs'),
        sm: v('radius-sm'),
        md: v('radius-md'),
        lg: v('radius-lg'),
        xl: v('radius-xl'),
        '2xl': v('radius-2xl'),
        20: v('radius-20'),
        32: v('radius-32'),
        full: v('radius-full'),
      },
      boxShadow: {
        'elevation-1': v('elevation-1'),
        'elevation-2': v('elevation-2'),
        'elevation-3': v('elevation-3'),
        'elevation-4': v('elevation-4'),
        'elevation-5': v('elevation-5'),
        'elevation-6': v('elevation-6'),
      },
      fontFamily: {
        display: v('font-display'),
        sans: v('font-body'),
        mono: v('font-mono'),
      },
      fontWeight: {
        regular: v('font-weight-regular'),
        medium: v('font-weight-medium'),
        semibold: v('font-weight-semibold'),
        bold: v('font-weight-bold'),
      },
      fontSize: Object.fromEntries(
        Object.entries(textStyles).map(([name, [size, lineHeight, letterSpacing, fontWeight]]) => [
          name,
          [size, { lineHeight, letterSpacing, fontWeight }],
        ])
      ),
      // Altezze dei controlli: h-control-sm/md/lg (anche w-, size-, min-h-). La scala numerica resta quella di default.
      spacing: {
        'control-sm': v('control-sm'),
        'control-md': v('control-md'),
        'control-lg': v('control-lg'),
      },
      transitionTimingFunction: {
        panel: v('ease'),
        out: v('ease-out'),
        DEFAULT: v('ease-out'),
      },
      transitionDuration: {
        fast: v('dur-fast'),
        base: v('dur-base'),
        slow: v('dur-slow'),
        DEFAULT: v('dur-fast'),
      },
    },
  },
  plugins: [
    plugin(({ addUtilities, matchUtilities, addVariant, theme }) => {
      // Varianti di tema: theme-dark:, theme-graphite: ... (elemento o antenato con data-theme)
      themes.forEach((t) => {
        addVariant(`theme-${t}`, `&:where([data-theme=${t}], [data-theme=${t}] *)`);
      });

      addUtilities({
        // Vetro: solo barra superiore, tab bar, popover
        '.glass': {
          backgroundColor: v('surface-glass'),
          '-webkit-backdrop-filter': v('glass-blur'),
          backdropFilter: v('glass-blur'),
          '@media (prefers-reduced-transparency: reduce)': {
            backgroundColor: v('surface-special-l0-d1'),
            '-webkit-backdrop-filter': 'none',
            backdropFilter: 'none',
          },
        },
        // Corner smoothing come in Figma, solo dove supportato
        '@supports (corner-shape: squircle)': {
          '.squircle': { 'corner-shape': 'squircle' },
        },
        // Raggi concentrici: R figlio = max(0, R genitore - padding - bordo)
        '.nest': {
          '--nest-r': v('radius-xl'),
          '--nest-p': v('space-8'),
          '--nest-b': '0px',
          '--nest-child-r': 'max(0px, calc(var(--nest-r) - var(--nest-p) - var(--nest-b)))',
          borderRadius: 'var(--nest-r)',
          padding: 'var(--nest-p)',
        },
        '.nest-child': { borderRadius: 'var(--nest-child-r)' },
      });

      // nest-r-2xl, nest-p-3, nest-b-1 (stesse scale di rounded-*, p-*, border-*)
      matchUtilities({ 'nest-r': (value) => ({ '--nest-r': value }) }, { values: theme('borderRadius') });
      matchUtilities({ 'nest-p': (value) => ({ '--nest-p': value }) }, { values: theme('spacing') });
      matchUtilities({ 'nest-b': (value) => ({ '--nest-b': value }) }, { values: theme('borderWidth') });
    }),
  ],
};
