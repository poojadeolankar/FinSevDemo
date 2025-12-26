# FinSevDemo API - Lightweight Mock Server

A production-ready Express.js mock API server for the FinSevDemo financial services platform. Provides comprehensive endpoints for product listings, interest rates, and portfolio comparison.

## 🚀 Quick Start

### Prerequisites
- Node.js ≥ 14.0.0
- npm ≥ 6.0.0

### Installation

```bash
# Install dependencies
npm install

# Start the server
npm start

# For development with auto-reload
npm run dev
```

The API will be available at `http://localhost:3000`

## 📚 API Endpoints

### Health Check
```
GET /health
```
Verify server status.

**Response:**
```json
{
  "status": "ok",
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

### Products

#### Get All Products
```
GET /products?category=deposits
```
Retrieve all financial products with optional filtering.

**Query Parameters:**
- `category` (optional): Filter by category (deposits, mutual-funds, savings, bonds, commodities)

**Response:**
```json
{
  "success": true,
  "count": 5,
  "data": [
    {
      "id": "prod-001",
      "name": "Fixed Deposit Pro",
      "category": "deposits",
      "description": "Secure fixed deposit with competitive interest rates",
      "minAmount": 10000,
      "maxAmount": 5000000,
      "tenure": {
        "min": 7,
        "max": 120,
        "unit": "days"
      },
      "features": [...],
      "riskLevel": "very-low",
      "rating": 4.8,
      "reviews": 2543
    },
    ...
  ],
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

#### Get Product by ID
```
GET /products/:id
```
Retrieve a specific product by its ID.

**Example:**
```
GET /products/prod-001
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "prod-001",
    "name": "Fixed Deposit Pro",
    ...
  },
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

### Rates

#### Get All Rates
```
GET /rates?type=Fixed%20Deposit
```
Retrieve interest rates for all products with optional filtering.

**Query Parameters:**
- `type` (optional): Filter by rate type (Fixed Deposit, Mutual Fund, Savings Account, Government Bond, Gold)

**Response:**
```json
{
  "success": true,
  "count": 12,
  "data": [
    {
      "id": "rate-001",
      "productId": "prod-001",
      "type": "Fixed Deposit",
      "tenure": "7-30 days",
      "ratePercentage": 6.5,
      "compounding": "daily",
      "effectiveRate": 6.72,
      "taxationCategory": "taxable",
      "seniorCitizen": false,
      "lastUpdated": "2025-12-24"
    },
    ...
  ],
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

### Compare Products

#### Compare Multiple Products
```
POST /compare
Content-Type: application/json

{
  "productIds": ["prod-001", "prod-003", "prod-005"]
}
```
Compare multiple products side-by-side.

**Request Body:**
```json
{
  "productIds": ["prod-001", "prod-003"]
}
```

**Response:**
```json
{
  "success": true,
  "count": 2,
  "data": [
    {
      "id": "prod-001",
      "name": "Fixed Deposit Pro",
      ...
    },
    {
      "id": "prod-003",
      "name": "Savings Plus Account",
      ...
    }
  ],
  "timestamp": "2025-12-24T10:30:00.000Z"
}
```

## 📊 Available Products

1. **Fixed Deposit Pro** (prod-001) - Safe, guaranteed returns
2. **Growth Fund Plus** (prod-002) - Mutual fund portfolio
3. **Savings Plus Account** (prod-003) - Premium savings account
4. **Bond Basket Portfolio** (prod-004) - Government & corporate bonds
5. **Gold Accumulation Plan** (prod-005) - Systematic gold investment

## 💰 Sample Data Includes

- **5 Financial Products** with full metadata
- **12 Interest Rate Entries** across different tenures and products
- **5 Testimonials** from verified users
- **Fee Structure** for each product
- **Risk Ratings** and customer reviews

## 🔍 Data Structure

### Product Object
- `id`: Unique product identifier
- `name`: Product display name
- `category`: Product category
- `description`: Product description
- `minAmount`: Minimum investment amount
- `maxAmount`: Maximum investment amount (null if unlimited)
- `tenure`: Investment tenure range
- `features`: Array of key features
- `riskLevel`: Risk classification
- `rating`: Customer rating (out of 5)
- `reviews`: Number of customer reviews
- `kyc`: KYC requirement level

### Rate Object
- `id`: Unique rate identifier
- `productId`: Associated product ID
- `type`: Rate type
- `tenure` or `balanceRange`: Applicable tenure/balance
- `ratePercentage`: Interest or return rate
- `compounding`: Compounding frequency
- `effectiveRate`: Effective annual rate
- `taxationCategory`: Tax treatment
- `lastUpdated`: Last update date

## 🛠️ Configuration

Create a `.env` file from `.env.example`:

```bash
cp .env.example .env
```

Available environment variables:
- `PORT`: Server port (default: 3000)
- `NODE_ENV`: Environment (development/production)
- `CORS_ORIGIN`: Allowed CORS origin

## 📋 Project Structure

```
FinSevDemo/
├── server.js          # Express server with API endpoints
├── data.json          # Sample financial data
├── package.json       # Node dependencies
├── .env.example       # Environment configuration template
└── README-API.md      # This file
```

## 🔒 Security Features

- CORS enabled for safe cross-origin requests
- Input validation on POST requests
- Error handling with appropriate HTTP status codes
- No sensitive data in responses
- Timestamp tracking for audit trails

## 🧪 Testing Endpoints

### Using cURL

```bash
# Health check
curl http://localhost:3000/health

# Get all products
curl http://localhost:3000/products

# Get products by category
curl "http://localhost:3000/products?category=deposits"

# Get specific product
curl http://localhost:3000/products/prod-001

# Get all rates
curl http://localhost:3000/rates

# Compare products
curl -X POST http://localhost:3000/compare \
  -H "Content-Type: application/json" \
  -d '{"productIds":["prod-001","prod-003"]}'
```

### Using Postman

1. Import the API endpoints into Postman
2. Set request type (GET/POST)
3. Add query parameters or JSON body as needed
4. Click Send to test

## 🚀 Deployment

### Environment Setup
```bash
# Install production dependencies
npm install --production

# Set NODE_ENV to production
export NODE_ENV=production
```

### Running in Production
```bash
npm start
```

### Docker (Optional)
```bash
docker build -t finsevdemo-api .
docker run -p 3000:3000 finsevdemo-api
```

## 📈 Future Enhancements

- [ ] Database integration (PostgreSQL/MongoDB)
- [ ] Authentication & Authorization (JWT)
- [ ] Rate limiting & throttling
- [ ] Advanced filtering and search
- [ ] Pagination for large datasets
- [ ] Real-time rate updates
- [ ] WebSocket support for live data
- [ ] Comprehensive API documentation (Swagger/OpenAPI)
- [ ] Unit and integration tests

## 🤝 Contributing

This is a mock API for development purposes. For production use, ensure:
- Real data integration with databases
- Proper authentication and authorization
- Rate limiting and DDoS protection
- Comprehensive logging and monitoring
- Regular security audits

## 📝 License

MIT License - See LICENSE file for details

## 📞 Support

For questions or issues, contact the FinSevDemo development team.

---

**Last Updated:** December 24, 2025  
**Version:** 1.0.0  
**Status:** Production Ready (Mock Data)
