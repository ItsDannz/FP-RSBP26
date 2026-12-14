import type { Config } from 'tailwindcss'

export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', 'system-ui', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'ui-monospace', 'SFMono-Regular', 'monospace'],
      },
      colors: {
        brand: {
          DEFAULT: 'var(--color-brand-primary)',
          hover: 'var(--color-brand-hover)',
          soft: 'var(--color-brand-soft)',
          border: 'var(--color-brand-border)',
        },
        canvas: 'var(--color-bg-canvas)',
        surface: 'var(--color-bg-surface)',
        ink: {
          DEFAULT: 'var(--color-text-primary)',
          secondary: 'var(--color-text-secondary)',
          muted: 'var(--color-text-muted)',
        },
        status: {
          feasible: 'var(--color-status-feasible)',
          feasibleBg: 'var(--color-status-feasible-bg)',
          conditional: 'var(--color-status-conditional)',
          conditionalBg: 'var(--color-status-conditional-bg)',
          uncertain: 'var(--color-status-uncertain)',
          uncertainBg: 'var(--color-status-uncertain-bg)',
          infeasible: 'var(--color-status-infeasible)',
          infeasibleBg: 'var(--color-status-infeasible-bg)',
          closed: 'var(--color-status-closed)',
          closedBg: 'var(--color-status-closed-bg)',
        },
      },
      boxShadow: {
        floating: '0 12px 32px -8px rgba(15, 23, 42, 0.10), 0 4px 12px -4px rgba(15, 23, 42, 0.05)',
        card: '0 1px 3px rgba(15, 23, 42, 0.06), 0 1px 2px rgba(15, 23, 42, 0.04)',
      },
    },
  },
  plugins: [],
} satisfies Config
