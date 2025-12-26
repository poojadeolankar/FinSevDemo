# FinSevDemo API

Express.js backend API for the FinSevDemo financial services platform. Provides RESTful endpoints for product data, rates, and health checks.

## Quick Start

### Prerequisites
- Node.js >= 14.0.0
- MySQL 5.7+ (for database)
- Environment variables configured (see `.env`)

### Installation

```bash
# Install dependencies
npm install

# Configure environment
cp .env.example .env
# Edit .env with your MySQL credentials
```

### Running

```bash
# Development (with auto-reload)
npm run dev

# Production
npm run start
```

The API will be available at `http://localhost:3000`.

## Environment Variables

Create a `.env` file in the `api/` directory:

```env
PORT=3000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASS=your_password_here
DB_NAME=finsevdemo_db
```

## API Endpoints

### Health Check
```http
GET /health
```
Verifies API and database connectivity.

**Response:**
```json
{
  "status": "up",
  "db": true
}
```

### Products
```http
GET /products
```
Fetches all active financial products from the database.

**Response:**
```json
[
  {
    "product_id": "equity_001",
    "product_name": "Diversified Equity Fund",
    "category_name": "MUTUAL FUND",
    "rate_percentage": 12.5,
    "fees": 0.5
  }
]
```

### Interest Rates
```http
GET /rates
```
Fetches all interest rates and returns from the database.

**Response:**
```json
[
  {
    "rate_id": "rate_fd_001",
    "product_id": "fd_001",
    "rate_type": "Fixed Deposit",
    "rate_percentage": 6.2
  }
]
```

## Database

The API connects to MySQL for all data. Ensure your database is initialized with migrations:

```bash
# From project root
npm run db:init
```

See `db/migrations/` for schema details.

### Database Tables
- `products`: Core product information
- `product_categories`: Product categorization
- `rates`: Interest rates and returns
- `risk_profiles`: Risk classification
- `product_features`: Product features and benefits
- `product_disclosures`: Regulatory disclosures
- `product_terms`: Terms and conditions
- `product_fees`: Fee structure

## CORS Configuration

The API allows requests from:
- `http://localhost:5500` (default web dev server)
- `http://127.0.0.1:5500`
- `http://localhost:3000`
- `http://127.0.0.1:3000`

Update `server.js` to add additional origins as needed.

## Development

### Scripts
- `npm run dev` - Start with nodemon (auto-reload)
- `npm run start` - Start server
- `npm test` - Run tests (currently a placeholder)

### Project Structure
```
api/
├── server.js      # Express app and route handlers
├── db.js          # MySQL pool connection
├── package.json   # Dependencies
├── .env           # Environment configuration
└── README.md      # This file
```

## Error Handling

All endpoints return consistent error responses:

```json
{
  "error": "Description of the error",
  "status": 500
}
```

## Deployment

The API is designed to work with the frontend served from `web/` at port 5500.

For production deployment:
1. Ensure `.env` points to your production MySQL database
2. Update CORS origins to match your frontend domain
3. Deploy using your hosting platform (Heroku, AWS, Azure, etc.)

## License

MIT
