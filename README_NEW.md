# Insurance Analytics Platform


> A comprehensive web application for managing insurance claims and detecting fraud using
> machine learning. Built for insurance companies and administrators to streamline claim
> processing, automate fraud detection, and provide actionable analytics.

## Table of Contents

- [Overview](#overview)
- [Quickstart](#quickstart)
- [Configuration](#configuration)
- [Usage](#usage)
- [Architecture](#architecture)
- [Development](#development)
- [Deployment](#deployment)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

## Overview

The Insurance Analytics Platform serves two primary user types:

**Claims Administrators**: Review and approve/deny claims, run fraud analysis, manage
workflows, and access administrative tools for batch processing and reporting.

**Regular Users**: Submit new insurance claims through a guided multi-step process, track
claim status, and view personal claim history.

### Key Features

- **Multi-step Claim Submission**: Dynamic form process with fields that adapt based on
  claim type (AUTO, PROPERTY, HEALTH)
- **ML-Powered Fraud Detection**: Scikit-learn models analyze claim risk levels and identify
  suspicious patterns
- **Claims Management Dashboard**: Comprehensive interface for viewing, filtering, and managing
  claims with real-time status updates
- **Analytics & Visualization**: Interactive charts showing claim trends, metrics, and KPIs using Recharts
- **Role-based Access Control**: Secure authentication with admin and user roles
- **Real-time Notifications**: Live updates on claim status changes and system events

## Quickstart

### Prerequisites

- OS: macOS/Linux/Windows
- Runtime: Node.js 16+ / Python 3.8+
- Tools: npm, pip

### Setup

```bash
git clone https://github.com/RBC-Workshop/insurance-analytics.git
cd insurance-analytics
npm install
pip install flask flask-cors joblib numpy pandas scikit-learn
```

### Run Application

```bash
npm run start-all
```

This starts both the React frontend (<http://localhost:3000>) and Python ML server
(<http://localhost:5000>) concurrently using the `start-servers.js` script.

### Verify Installation

```bash
curl -i http://localhost:3000
```

**Note**: The ML server at localhost:5000 is currently not functional due to scikit-learn model 
compatibility issues. The frontend works fully without it, but fraud detection features will be 
unavailable until models are retrained.

## Configuration

| Name | Required | Default | Description |
| --- | --- | --- | --- |
| REACT_APP_ML_SERVER_URL | yes | <http://localhost:5000> | ML server endpoint for fraud detection |
| PORT | no | 3000 | Frontend development server port |

Configuration is managed through `.env` file in the project root.

## Usage

### For Regular Users

#### Submit a New Claim

1. Navigate to "Submit Claim" from the main dashboard
2. **Step 1 - Basic Information**: Enter policy number (6-10 digits), claimant name, and
   select insurance type (AUTO/PROPERTY/HEALTH)
3. **Step 2 - Claim Details**: Enter claim amount, date, description, and type-specific fields:
   - **AUTO**: Vehicle model/year, accident location, damage type
   - **PROPERTY**: Property address, damage type (Fire/Water/Weather/Theft), incident date
   - **HEALTH**: Treatment type, hospital name, treatment date
4. **Step 3 - Documents**: Upload supporting documents (images/PDFs, max 5MB each)
5. Submit for review

#### Track Claim Status

- Navigate to "Claims List" to view all submitted claims
- Filter by status: Submitted, Under Review, Approved, Denied
- Click individual claims to view details and fraud analysis results

### For Administrators

#### Review Claims

1. Access Admin Panel from navigation
2. View pending claims queue
3. Run fraud analysis on suspicious claims
4. Approve or deny claims with comments

#### Fraud Detection API

**TODO**: ML server currently unavailable due to model compatibility issues.

```bash
# TODO: This endpoint will be available after model retraining
curl -X POST http://localhost:5000/predict \
  -H "Content-Type: application/json" \
  -d '{
    "claimAmount": 15000,
    "insurance_type": "AUTO",
    "age": 35,
    "policy_state": "CA",
    "months_as_customer": 24,
    "policy_deductable": 500,
    "policy_annual_premium": 1200,
    "incident_severity": "MAJOR",
    "witnesses": 0
  }'
```

#### Response Format

```json
{
  "probability": 0.75,
  "riskLevel": "HIGH",
  "featureContributions": [
    {"feature": "claim_amount", "contribution": 0.35},
    {"feature": "witnesses", "contribution": 0.28}
  ],
  "anomalyIndicators": ["High claim amount", "No witnesses reported"]
}
```

## Architecture

```mermaid
graph TD
    A[React Frontend<br/>TypeScript + Material-UI] --> B[Authentication Context]
    A --> C[Claims Management]
    A --> D[Analytics Dashboard]
    
    C --> E[Python Flask API<br/>ML Server]
    E --> F[Scikit-learn Models<br/>Fraud Detection]
    E --> G[Feature Engineering<br/>Data Preprocessing]
    
    A --> H[Mock API Service<br/>Development Data]
    
    style A fill:#e1f5fe
    style E fill:#f3e5f5
    style F fill:#fff3e0
```

### Key Components

- **Frontend (React 18 + TypeScript)**: Material-UI components, React Router, Recharts visualization
- **Authentication**: Context-based auth with role-based access control (admin/user)
- **Claims System**: Multi-step forms, document upload, status tracking
- **ML Backend (Python Flask)**: Fraud detection models, feature engineering, risk assessment
- **Data Flow**: Frontend → Flask API → ML Models → Risk Analysis → UI Updates

## Development

### Install Dependencies

```bash
npm install
cd ml_server && pip install flask flask-cors joblib numpy pandas scikit-learn
```

### Development Commands

```bash
npm start              # Frontend only (localhost:3000)
npm run start-all      # Both frontend and ML server (recommended)
npm run start-dev      # Alternative: concurrently run both servers
npm run build          # Production build
npm test               # Run Jest tests with React Testing Library
npm run eject          # Eject from Create React App (not recommended)
```

### ML Server Development

```bash
# TODO: ML server currently unavailable - models need retraining
# python ml_server/app.py          # Start ML server (localhost:5000)
python ml_server/train_model.py  # Retrain fraud detection models first
```

### Testing & Quality

- **Frontend Tests**: Jest + React Testing Library (`@testing-library/react`)
- **Linting**: ESLint with `react-app` configuration
- **Type Checking**: TypeScript with strict mode enabled

### Project Structure

```text
insurance-analytics/
├── src/
│   ├── components/      # Reusable UI components
│   ├── pages/          # Main application pages
│   ├── services/       # API and ML service integrations
│   ├── contexts/       # React contexts (auth, etc.)
│   └── types/          # TypeScript interface definitions
├── ml_server/          # Python Flask ML server
│   ├── app.py          # Main Flask application
│   ├── train_model.py  # Model training script
│   └── *.pkl           # Trained ML models and scalers
├── public/             # Static assets
└── screenshots/        # UI documentation
```

## Deployment

### Docker Deployment

```bash
# TODO: Add Dockerfile for containerized deployment
```

### Production Build

```bash
npm run build
serve -s build -l 3000
```

### ML Server Production

```bash
cd ml_server
python app.py  # Consider using gunicorn for production
```

- **Frontend**: Static build served via web server (nginx, Apache)
- **ML Server**: Flask application (consider gunicorn/uwsgi for production)
- **Ports**: 3000 (frontend), 5000 (ML API)
- **Health Checks**: Frontend serves at `/`, ML server at `/predict`

## Troubleshooting

### Frontend Issues

- **Build fails**: Check Node.js version (16+ required), run `npm install`
- **Port 3000 in use**: Set `PORT=3001` in `.env` file or kill existing process
- **TypeScript errors**: Check `tsconfig.json` and ensure all dependencies are installed

### ML Server Issues

- **Model loading errors**: Models may need retraining due to scikit-learn version compatibility

  ```bash
  python ml_server/train_model.py
  ```

- **Import errors**: Install missing Python dependencies:

  ```bash
  pip install flask flask-cors joblib numpy pandas scikit-learn
  ```

- **Port 5000 in use**: Update `REACT_APP_ML_SERVER_URL` in `.env` or kill existing process

### Common Issues

- **CORS errors**: Ensure ML server is running with `flask-cors` enabled
- **Authentication fails**: Default credentials are `admin/adminpass` and `user/userpass`
- **Charts not loading**: Verify Recharts dependency and check browser console for errors
- **File upload fails**: Check file size (max 5MB) and type (images/PDFs only)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development setup and contribution guidelines.

## License

This project's license information is not currently available. Please contact the maintainers for licensing details.
