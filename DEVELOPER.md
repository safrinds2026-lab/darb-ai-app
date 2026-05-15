# 👨‍💻 Developer Guide - Darib AI

Complete guide for developers working on the Darib AI codebase.

---

## 🏗 Architecture Overview

### Project Structure
```
darb-ai-app/
├── App.tsx                 # Main React component
├── index.tsx              # Entry point
├── types.ts               # TypeScript interfaces & enums
├── services/
│   └── geminiService.ts   # Google Gemini API integration
├── styles/               # CSS and styling
├── public/               # Static assets
├── package.json          # Dependencies
├── vite.config.ts        # Build configuration
└── tsconfig.json         # TypeScript configuration
```

### Component Hierarchy
```
App (Main Component)
├── Navbar (Header Navigation)
├── Header (Hero Section)
├── Main Layout
│   ├── InputColumn
│   │   ├── FileUpload
│   │   ├── TextArea
│   │   ├── ModeSelector
│   │   └── AnalyzeButton
│   └── OutputColumn
│       ├── ResultDisplay
│       ├── Explanation
│       ├── MindMap
│       └── MinisterialTip
├── Footer
└── ImpactModal
```

---

## 📝 Code Standards

### Naming Conventions

**Files:**
- Components: `PascalCase` (e.g., `App.tsx`, `Header.tsx`)
- Utilities: `camelCase` (e.g., `geminiService.ts`)
- Types: `types.ts`

**Functions:**
- Regular functions: `camelCase` (e.g., `handleAnalyze`)
- Event handlers: `handle{Action}` (e.g., `handleFileChange`)
- Getters: `get{Property}` (e.g., `getAnalysisResult`)

**Variables:**
- Constants: `UPPER_SNAKE_CASE` (e.g., `MAX_FILE_SIZE`)
- Regular variables: `camelCase` (e.g., `imageData`)
- Boolean variables: `is{Property}` or `has{Property}` (e.g., `isLoading`, `hasError`)

**CSS Classes:**
- Utility-based (Tailwind): Use existing utilities
- Custom classes: `kebab-case` (e.g., `glass-card`)

### Code Formatting

**Indentation:** 2 spaces

**Line Length:** Maximum 100 characters

**Quotes:** Single quotes for strings (unless needed)

**Semicolons:** Always required

**Trailing Commas:** Yes, for multi-line objects/arrays

Example:
```typescript
const config = {
  timeout: 5000,
  retries: 3,
};
```

---

## 💬 Comments & Documentation

### Function Documentation
```typescript
/**
 * Analyzes biology content using Gemini AI
 * @param image - Base64 encoded image (optional)
 * @param text - Text content to analyze
 * @param mode - Type of analysis mode
 * @returns Promise with analysis result
 * @throws Error if API fails
 */
export async function analyzeBiologyContent(
  image: string | undefined,
  text: string,
  mode: AnalysisMode,
): Promise<AnalysisResult> {
  // Implementation
}
```

### Inline Comments
```typescript
// Use for complex logic
if (mode === AnalysisMode.GENERAL) {
  // Build comprehensive analysis prompt
  const prompt = buildGeneralPrompt(text);
  // ...
}
```

### Section Comments
```typescript
// ============= State Management =============
const [loading, setLoading] = useState(false);
const [error, setError] = useState<string | null>(null);
```

---

## 🛡 Error Handling

### Try-Catch Pattern
```typescript
try {
  const result = await analyzeBiologyContent(image, text, mode);
  setResult(result);
} catch (error) {
  const message = error instanceof Error 
    ? error.message 
    : 'An unknown error occurred';
  setError(message);
  console.error('Analysis failed:', error);
}
```

### Error Messages
- Always provide clear, actionable messages
- Use Arabic for user-facing messages
- Log technical details for debugging

```typescript
setError("يرجى إضافة صورة أو نص للتحليل"); // User message
console.error("Validation failed:", details); // Dev message
```

---

## 🧪 Testing

### Unit Tests
```typescript
describe('analyzeBiologyContent', () => {
  it('should return analysis result for valid input', async () => {
    const result = await analyzeBiologyContent(
      undefined,
      'Biology lesson content',
      AnalysisMode.GENERAL,
    );
    expect(result).toHaveProperty('lessonTitle');
  });
});
```

### Integration Tests
```typescript
describe('App Component', () => {
  it('should display results after analysis', async () => {
    render(<App />);
    // Simulate user interactions
    // Assert results are displayed
  });
});
```

---

## 📊 State Management

### Using React Hooks
```typescript
// State
const [loading, setLoading] = useState(false);
const [result, setResult] = useState<AnalysisResult | null>(null);

// Side effects
useEffect(() => {
  // Cleanup or initialization
}, [dependency]);

// Callbacks for performance
const handleAnalyze = useCallback(async () => {
  setLoading(true);
  try {
    // Analysis logic
  } finally {
    setLoading(false);
  }
}, [dependencies]);
```

---

## 🔌 API Integration

### Gemini Service Pattern
```typescript
// 1. Initialize client
const client = new GoogleGenerativeAI(apiKey);

// 2. Get model
const model = client.getGenerativeModel({ model: 'gemini-pro-vision' });

// 3. Generate content
const response = await model.generateContent([...content]);

// 4. Extract and process result
const result = response.response.text();
```

### Error Recovery
```typescript
// Implement retry logic
async function analyzeWithRetry(
  image: string | undefined,
  text: string,
  mode: AnalysisMode,
  retries = 3,
): Promise<AnalysisResult> {
  for (let i = 0; i < retries; i++) {
    try {
      return await analyzeBiologyContent(image, text, mode);
    } catch (error) {
      if (i === retries - 1) throw error;
      await delay(1000 * (i + 1)); // Exponential backoff
    }
  }
}
```

---

## 🎨 Styling Guidelines

### Tailwind CSS
- Use utility-first approach
- Keep class names organized
- Use responsive prefixes: `md:`, `lg:`, `sm:`

```typescript
<div className="
  w-full max-w-4xl
  px-4 md:px-8 lg:px-16
  py-8 md:py-12
  bg-white rounded-lg
  shadow-md hover:shadow-lg
  transition-shadow duration-300
">
```

### Color Palette
- Primary: Sky Blue (`sky-600`)
- Secondary: Teal (`teal-600`)
- Success: Green (`emerald-600`)
- Error: Red (`red-500`)
- Neutral: Slate (`slate-600`)

---

## 🚀 Performance Optimization

### Code Splitting
```typescript
import { lazy, Suspense } from 'react';

const ImpactModal = lazy(() => import('./ImpactModal'));

// Use with Suspense
<Suspense fallback={<Loading />}>
  <ImpactModal />
</Suspense>
```

### Memoization
```typescript
import { memo, useCallback } from 'react';

const ModeButton = memo(({ mode, label, onClick }) => {
  return <button onClick={onClick}>{label}</button>;
});

// Use useCallback for stable references
const handleClick = useCallback(() => {
  setMode(mode);
}, [mode]);
```

### Image Optimization
```typescript
// Use appropriate formats and sizes
<img 
  src={imagePath}
  alt="Description"
  loading="lazy"
  width={400}
  height={300}
/>
```

---

## 🐛 Debugging

### Browser DevTools
- Use React DevTools extension
- Check Network tab for API calls
- Monitor Console for errors

### Logging Patterns
```typescript
// Debug flag
const DEBUG = import.meta.env.VITE_DEBUG === 'true';

// Conditional logging
if (DEBUG) {
  console.log('[DEBUG] Analysis started:', { image: !!image, text });
}

// Error logging
console.error('[ERROR] Analysis failed:', error);
```

### Environment Variables
```typescript
// Access in code
const apiKey = import.meta.env.VITE_GEMINI_API_KEY;
const env = import.meta.env.VITE_ENV;

// Type-safe access
const isDevelopment = env === 'development';
```

---

## 📦 Dependencies Management

### Adding Dependencies
```bash
npm install package-name
npm install --save-dev dev-package-name
```

### Updating Dependencies
```bash
npm outdated              # Check for updates
npm update               # Update all packages
npm update package-name  # Update specific package
```

### Security
```bash
npm audit              # Check for vulnerabilities
npm audit fix          # Fix vulnerabilities
npm audit fix --force  # Force fixes (may break compatibility)
```

---

## 🌐 Environment Configuration

### Development
```env
VITE_ENV=development
VITE_DEBUG=true
VITE_GEMINI_API_KEY=dev_key_xxx
```

### Production
```env
VITE_ENV=production
VITE_DEBUG=false
VITE_GEMINI_API_KEY=prod_key_xxx
```

---

## 📚 Useful Commands

```bash
# Development
npm run dev           # Start dev server
npm run build         # Build for production
npm run preview       # Preview production build

# Code quality
npm run format        # Format code
npm run lint          # Check for errors
npm test              # Run tests

# Other
npm run type-check    # Check TypeScript types
npm list              # List dependencies
npm outdated          # Check for updates
```

---

## 🔗 Resources

- [React Documentation](https://react.dev)
- [TypeScript Handbook](https://www.typescriptlang.org/docs)
- [Vite Guide](https://vitejs.dev/guide)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Google Gemini API](https://ai.google.dev/docs)

---

## ❓ FAQ

**Q: How do I add a new analysis mode?**
A: 
1. Add enum value in `types.ts`
2. Update prompts in `geminiService.ts`
3. Add UI button in `App.tsx`
4. Add result rendering in output section

**Q: How do I improve performance?**
A:
1. Use `useCallback` for event handlers
2. Implement code splitting with `lazy`
3. Optimize images and assets
4. Monitor performance with DevTools

**Q: How do I debug API issues?**
A:
1. Check API key in `.env.local`
2. Monitor Network tab in DevTools
3. Log request/response in console
4. Check API rate limits

---

<div align="center">

**Happy Coding! 🚀**

For questions, open an [issue](https://github.com/safrinds2026-lab/darb-ai-app/issues) or start a [discussion](https://github.com/safrinds2026-lab/darb-ai-app/discussions)

</div>
