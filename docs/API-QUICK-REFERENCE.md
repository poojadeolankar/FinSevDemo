# FinSevDemo API - Quick Reference & Testing Guide

## 🎯 At a Glance

**Server**: Node.js + Express  
**Port**: 3000 (configurable)  
**Data**: JSON file-based (production-ready for DB migration)  
**Status**: ✅ Ready to use

---

## 🚀 Get Started in 2 Commands

```powershell
npm install              # Install dependencies
npm start               # Start API server on http://localhost:3000
```

---

## 📡 API Endpoints (Quick Test)

### 1. Health Check
```bash
curl http://localhost:3000/health
```
✅ Response: `{"status":"ok","timestamp":"..."}`

### 2. List All Products (5 products)
```bash
curl http://localhost:3000/products
```
✅ Response: Products array with all financial offerings

### 3. Get Single Product
```bash
curl http://localhost:3000/products/prod-001
```
✅ Response: Fixed Deposit Pro details

### 4. Filter Products by Category
```bash
curl "http://localhost:3000/products?category=deposits"
curl "http://localhost:3000/products?category=mutual-funds"
curl "http://localhost:3000/products?category=savings"
curl "http://localhost:3000/products?category=bonds"
curl "http://localhost:3000/products?category=commodities"
```
✅ Response: Filtered product list

### 5. Get All Interest Rates (12 rates)
```bash
curl http://localhost:3000/rates
```
✅ Response: Rates array with all interest/return data

### 6. Filter Rates by Type
```bash
curl "http://localhost:3000/rates?type=Fixed%20Deposit"
curl "http://localhost:3000/rates?type=Mutual%20Fund"
curl "http://localhost:3000/rates?type=Savings%20Account"
curl "http://localhost:3000/rates?type=Government%20Bond"
curl "http://localhost:3000/rates?type=Gold"
```
✅ Response: Filtered rates array

### 7. Compare Multiple Products
```bash
curl -X POST http://localhost:3000/compare \
  -H "Content-Type: application/json" \
  -d "{\"productIds\":[\"prod-001\",\"prod-003\",\"prod-005\"]}"
```
✅ Response: Array of compared products

---

## 📊 Data Summary

### Products Available
| ID | Name | Category | Min Amount | Risk |
|--|--|--|--|--|
| prod-001 | Fixed Deposit Pro | deposits | ₹10,000 | Very Low |
| prod-002 | Growth Fund Plus | mutual-funds | ₹500 | Medium |
| prod-003 | Savings Plus Account | savings | ₹1,000 | Very Low |
| prod-004 | Bond Basket Portfolio | bonds | ₹5,000 | Low |
| prod-005 | Gold Accumulation Plan | commodities | ₹1,000 | Medium |

### Interest Rates Included
- 4x Fixed Deposit rates (7-90 days, 6-12 months, 1-3 years)
- 1x Mutual Fund returns (12.5% - 16.2% across periods)
- 3x Savings Account rates (4% - 6.5% based on balance)
- 2x Bond yields (Government 6.75%, Corporate 7.85%)
- 1x Gold spot pricing

### Additional Data
- Customer testimonials (5 reviews)
- Fee structures (per product)
- Senior citizen rates
- Tax information
- KYC requirements

---

## 🔧 Development Mode (Auto-Reload)

```powershell
npm run dev
```

Auto-restarts server when code changes (requires nodemon).

---

## 💻 JavaScript Integration Examples

### Fetch All Products
```javascript
fetch('http://localhost:3000/products')
  .then(res => res.json())
  .then(result => {
    console.log('Products:', result.data);
    result.data.forEach(product => {
      console.log(`- ${product.name}: ${product.category}`);
    });
  });
```

### Fetch Single Product
```javascript
fetch('http://localhost:3000/products/prod-001')
  .then(res => res.json())
  .then(result => {
    const product = result.data;
    console.log(`Product: ${product.name}`);
    console.log(`Description: ${product.description}`);
    console.log(`Rating: ${product.rating}/5 (${product.reviews} reviews)`);
  });
```

### Get Rates for a Product Type
```javascript
fetch('http://localhost:3000/rates?type=Fixed Deposit')
  .then(res => res.json())
  .then(result => {
    console.log(`Available rates: ${result.count}`);
    result.data.forEach(rate => {
      console.log(`- ${rate.tenure}: ${rate.ratePercentage}% APY (${rate.effectiveRate}% effective)`);
    });
  });
```

### Compare Products
```javascript
const productsToCompare = ['prod-001', 'prod-003', 'prod-005'];

fetch('http://localhost:3000/compare', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ productIds: productsToCompare })
})
  .then(res => res.json())
  .then(result => {
    console.log(`Comparing ${result.count} products:`);
    result.data.forEach(p => {
      console.log(`${p.name} - ₹${p.minAmount} to ₹${p.maxAmount || 'unlimited'}`);
    });
  });
```

### Filter Products by Category
```javascript
const categories = ['deposits', 'mutual-funds', 'savings', 'bonds', 'commodities'];

Promise.all(
  categories.map(cat => 
    fetch(`http://localhost:3000/products?category=${cat}`)
      .then(r => r.json())
  )
)
  .then(results => {
    results.forEach((result, idx) => {
      console.log(`${categories[idx]}: ${result.count} products`);
    });
  });
```

---

## 🧪 Testing with Tools

### Postman Steps
1. Download Postman: https://www.postman.com/downloads/
2. New Request → GET → http://localhost:3000/products
3. Click Send
4. View response in pretty JSON format

### VS Code REST Client Extension
```rest
### Health Check
GET http://localhost:3000/health

### Get All Products
GET http://localhost:3000/products

### Get Deposits Only
GET http://localhost:3000/products?category=deposits

### Get Specific Product
GET http://localhost:3000/products/prod-001

### Get All Rates
GET http://localhost:3000/rates

### Compare Products
POST http://localhost:3000/compare
Content-Type: application/json

{"productIds":["prod-001","prod-003","prod-005"]}
```

---

## 📁 File Breakdown

| File | Size | Purpose |
|------|------|---------|
| server.js | 380 lines | Express API with 5 endpoints |
| data.json | 380+ lines | Products, rates, testimonials, fees |
| package.json | 30 lines | Dependencies & scripts |
| .env.example | 20 lines | Configuration template |

### Documentation
| File | Purpose |
|------|---------|
| README-API.md | Complete API reference |
| BACKEND-SETUP.md | Integration & setup guide |
| BACKEND-SUMMARY.md | Implementation overview |
| API-QUICK-REFERENCE.md | This file |

---

## 🔒 Response Format

### Success Response
```json
{
  "success": true,
  "count": 5,
  "data": [...],
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

### Error Response
```json
{
  "success": false,
  "error": "Error message",
  "message": "Additional details"
}
```

---

## ⚙️ Configuration

### Default Settings
- **Port**: 3000
- **Host**: localhost
- **CORS**: All origins allowed
- **Environment**: development

### Change Port
```powershell
$env:PORT=5000; npm start
```

Or in `.env` file:
```
PORT=5000
```

---

## 🐛 Troubleshooting

**Port 3000 already in use?**
```powershell
netstat -ano | findstr :3000
taskkill /PID <PID> /F
# Then start with different port:
$env:PORT=3001; npm start
```

**Module not found error?**
```powershell
rm node_modules -r
npm install
npm start
```

**CORS errors in browser?**
- Make sure API is running on http://localhost:3000
- Check that frontend URL matches CORS_ORIGIN setting
- Default allows all origins (*)

---

## 🎁 What You Get

✅ **5 Complete Products**
- Real financial product data
- All fields populated
- Customer ratings & reviews
- Features & benefits listed

✅ **12 Interest Rates**
- FD rates for different tenures
- Mutual fund returns
- Savings account rates
- Bond yields
- Commodity pricing

✅ **Production Features**
- Error handling
- Input validation
- CORS support
- Timestamp tracking
- Proper HTTP status codes

✅ **Developer Tools**
- Auto-reload with nodemon
- Example requests
- Integration guide
- Full API documentation

---

## 🚀 Next Steps

1. **Start the server**: `npm start`
2. **Test endpoints**: Use curl or Postman
3. **Check responses**: Verify data structure
4. **Integrate frontend**: Update script.js to fetch from API
5. **Deploy**: Push to production (Heroku, AWS, etc.)

---

**Status**: ✅ Ready to Use  
**Version**: 1.0.0  
**Created**: December 24, 2025

For detailed documentation, see **README-API.md**  
For setup help, see **BACKEND-SETUP.md**
