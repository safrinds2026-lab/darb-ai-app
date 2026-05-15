# 🚀 Quick Start Guide - Darib AI

Get up and running with Darib AI in just **5 minutes**!

## ⚡ System Requirements

- **Node.js**: v18.0.0 or higher
- **npm**: v9.0.0 or higher
- **Internet Connection**: For Google Gemini API
- **4GB RAM** (minimum)
- **500MB Disk Space** (for dependencies)

Check your versions:
```bash
node -v    # Should show v18.0.0 or higher
npm -v     # Should show v9.0.0 or higher
```

## 🛠 Installation (3 Steps)

### Step 1: Clone the Repository
```bash
git clone https://github.com/safrinds2026-lab/darb-ai-app.git
cd darb-ai-app
```

### Step 2: Install Dependencies
```bash
npm install
```

### Step 3: Setup Environment Variables

Create `.env.local` file:
```bash
cp .env.example .env.local
```

Edit `.env.local` and add your Gemini API key:
```env
VITE_GEMINI_API_KEY=your_api_key_here
```

**Get your API key:**
1. Visit: https://aistudio.google.com/app/apikey
2. Click "Create API Key"
3. Copy and paste into `.env.local`

## ▶️ Run the Application

Start the development server:
```bash
npm run dev
```

Open your browser and go to: **http://localhost:3000**

---

## 📁 Project Structure

```
darb-ai-app/
├── App.tsx              ← Main application component
├── index.tsx            ← Entry point
├── types.ts             ← TypeScript type definitions
├── services/            ← Business logic
├── package.json         ← Dependencies
├── vite.config.ts       ← Build configuration
└── .env.local           ← API keys (local only)
```

---

## 🎯 Common Tasks

### Build for Production
```bash
npm run build
```

### Preview Production Build
```bash
npm run preview
```

### Format Code
```bash
npm run format
```

### Run Tests
```bash
npm test
```

---

## ❓ Troubleshooting

### Error: "Cannot find module 'react'"
**Solution:** Run `npm install`

### Error: "VITE_GEMINI_API_KEY is undefined"
**Solution:**
1. Create `.env.local` file
2. Add your API key: `VITE_GEMINI_API_KEY=your_key`
3. Restart dev server: `npm run dev`

### Error: "Port 3000 is already in use"
**Solution:** Kill the process or use a different port
```bash
# Linux/Mac
lsof -i :3000
kill -9 <PID>

# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### Slow Performance
**Solutions:**
- Increase RAM allocation
- Close unnecessary applications
- Clear npm cache: `npm cache clean --force`

---

## 🔗 Useful Links

- 📚 [Full Documentation](./README.md)
- 👨‍💻 [Developer Guide](./DEVELOPER.md)
- 🤝 [Contributing Guide](./CONTRIBUTING.md)
- 🐛 [Report a Bug](https://github.com/safrinds2026-lab/darb-ai-app/issues)
- 💬 [Discussions](https://github.com/safrinds2026-lab/darb-ai-app/discussions)

---

## ✅ Next Steps

1. ✅ Start the dev server
2. 🎓 Explore the student section
3. 👨‍🏫 Try the teacher section
4. 📚 Read the [full documentation](./README.md)
5. 🤝 Consider [contributing](./CONTRIBUTING.md)

---

<div align="center">

**🎉 You're ready to go! Start exploring Darib AI now!**

For more help, visit our [Discussions](https://github.com/safrinds2026-lab/darb-ai-app/discussions)

</div>
