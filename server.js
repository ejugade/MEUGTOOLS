const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 8080;

// Serve static files (for purdue_logo.png, etc.)
app.use(express.static(__dirname));

// Main landing page route
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

app.listen(PORT, () => {
  console.log(`\n🚀 MEUGTOOLS Landing Page`);
  console.log(`\n📍 Landing Page: http://localhost:${PORT}`);
  console.log(`\n📱 Make sure each app is running on its port:`);
  console.log(`   → Study Abroad:      http://localhost:5174`);
  console.log(`   → UTA:               http://localhost:3000`);
  console.log(`   → Policy Exception:  http://localhost:3001`);
  console.log(`   → Senior Design:     http://localhost:5175`);
  console.log(`\n✅ Use ./start-all.sh to start everything\n`);
});
