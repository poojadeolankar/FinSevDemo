# FinSevDemo Backend Setup & Usage Guide

## 📋 Overview

Your FinSevDemo project now includes a lightweight Express.js mock API server with complete financial product data. This backend can be integrated with your frontend immediately.

## 🎯 Files Created

1. **server.js** - Express server with 5 API endpoints
2. **data.json** - Sample financial products and rates data
3. **package.json** - Node.js dependencies configuration
4. **.env.example** - Environment variables template
5. **README-API.md** - Complete API documentation

## 🚀 Getting Started (3 Steps)

### Step 1: Install Dependencies
```powershell
npm install
```

### Step 2: Start the Server
```powershell
npm start
```

Expected output:
```
✅ FinSevDemo API Server running on http://localhost:3000
📊 Endpoints:
   GET  /health              - Health check
   GET  /products            - List all products
   GET  /products/:id        - Get product by ID
   GET  /rates               - List all rates
   POST /compare             - Compare multiple products
```

### Step 3: Test the API
Open your browser or use curl:
```bash
curl http://localhost:3000/products
```

## 📚 Key Endpoints

| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/health` | Server health check |
| GET | `/products` | Get all products (with optional filtering) |
| GET | `/products/:id` | Get specific product details |
| GET | `/rates` | Get all interest rates (with optional filtering) |
| POST | `/compare` | Compare multiple products |

## 💡 Quick Examples

### Get All Products
```bash
curl http://localhost:3000/products
```

### Get Only Deposit Products
```bash
curl "http://localhost:3000/products?category=deposits"
```

### Get Specific Product (Fixed Deposit Pro)
```bash
curl http://localhost:3000/products/prod-001
```

### Get All Interest Rates
```bash
curl http://localhost:3000/rates
```

### Compare Multiple Products
```bash
curl -X POST http://localhost:3000/compare \
  -H "Content-Type: application/json" \
  -d '{"productIds":["prod-001","prod-003","prod-005"]}'
```

## 🔌 Integrating with Frontend

Your frontend (index.html, styles.css, script.js) can now fetch data from this API:

```javascript
// Fetch all products
fetch('http://localhost:3000/products')
  .then(response => response.json())
  .then(data => {
    console.log('Products:', data.data);
    // Update UI with products
  });

// Compare products
fetch('http://localhost:3000/compare', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ productIds: ['prod-001', 'prod-003'] })
})
  .then(response => response.json())
  .then(data => {
    console.log('Comparison:', data.data);
  });
```

## 📊 Sample Data Included

### Products (5 total)
- **Fixed Deposit Pro** - Safe, guaranteed returns (₹10K-₹50L)
- **Growth Fund Plus** - Mutual fund portfolio with 14.8% avg 3Y return
- **Savings Plus Account** - Premium savings up to 6.5% interest
- **Bond Basket Portfolio** - Government & corporate bonds
- **Gold Accumulation Plan** - Systematic gold investment

### Interest Rates
- 4 FD rates (7 days to 3+ years)
- Mutual fund returns (12.5% - 16.2%)
- Savings account rates (4% - 6.5% based on balance)
- Bond yields (6.75% - 7.85%)
- Gold spot prices with premiums

### Features
- Real product features and benefits
- Customer ratings & reviews
- Risk levels (very-low to medium)
- KYC requirements
- Fee structures

## 🛠️ Development Mode with Auto-Reload

For development with automatic server restart on file changes:

```powershell
npm run dev
```

(Requires `nodemon` - already in devDependencies)

## 🔒 CORS Configuration

The server accepts requests from any origin by default. To restrict CORS:

1. Edit `.env`:
```
CORS_ORIGIN=http://localhost:5173
```

2. Update `server.js` CORS middleware:
```javascript
app.use(cors({
  origin: process.env.CORS_ORIGIN || '*'
}));
```

## 📝 API Response Format

All responses follow a consistent format:

**Success:**
```json
{
  "success": true,
  "count": 5,
  "data": [...],
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

**Error:**
```json
{
  "success": false,
  "error": "Error message",
  "message": "Additional details"
}
```

## 🧪 Testing with Postman

1. Download Postman: https://www.postman.com/downloads/
2. Create a new Collection: "FinSevDemo API"
3. Add requests:
   - GET http://localhost:3000/health
   - GET http://localhost:3000/products
   - GET http://localhost:3000/products/prod-001
   - POST http://localhost:3000/compare
4. Test each endpoint

## 🚨 Troubleshooting

### Port Already in Use
```powershell
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID)
taskkill /PID <PID> /F

# Or use different port
set PORT=3001 && npm start
```

### Module Not Found
```powershell
# Clear node_modules and reinstall
rmdir /s /q node_modules
npm install
```

### CORS Issues
Make sure your frontend is making requests to `http://localhost:3000` when the API server is running.

## 📈 Next Steps

1. **Frontend Integration**: Update script.js to fetch from these endpoints
2. **Database**: Replace data.json with real database later
3. **Authentication**: Add user login/authentication
4. **Real Data**: Connect to actual financial data sources
5. **Deployment**: Deploy to cloud (Heroku, AWS, Azure, etc.)

## 📚 Full Documentation

See [README-API.md](README-API.md) for comprehensive API documentation.

---

**Ready to build? Start with:**
```powershell
npm install && npm start
```

Then test: `curl http://localhost:3000/products`

Happy coding! 🎉
