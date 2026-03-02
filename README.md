# MEUGTOOLS Landing Page

## Quick Start

### Start Everything
```bash
./start-all.sh
```

This starts all services:

**Landing Page:** http://localhost:8080

**Individual Apps:**
- **Study Abroad** (Vite): http://localhost:5174 + backend on 9200
- **UTA** (React): http://localhost:3000 + backend on 5000  
- **Policy Exception** (React): http://localhost:3001 + backend on 8000
- **Senior Design** (Vite): http://localhost:5175 + backend on 9500

### Start Landing Page Only
```bash
npm install
npm start
```
Visit: `http://localhost:8080`

The landing page has links to all 4 apps. Each app runs independently.
