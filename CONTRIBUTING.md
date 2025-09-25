# Contributing to Insurance Analytics Platform

Thank you for your interest in contributing to the Insurance Analytics Platform! This
document provides guidelines for contributing to the project.

## Development Setup

### Prerequisites

- Node.js 16+ and npm
- Python 3.8+ and pip
- Git

### Local Setup

1. Fork the repository on GitHub
2. Clone your fork locally:

   ```bash
   git clone https://github.com/YOUR_USERNAME/insurance-analytics.git
   cd insurance-analytics
   ```

3. Install dependencies:

   ```bash
   npm install
   pip install flask flask-cors joblib numpy pandas scikit-learn
   ```

4. Start the development servers:

   ```bash
   npm run start-all
   ```

## Development Workflow

### Branch Naming

- Use descriptive branch names: `feature/claim-validation`, `fix/ml-server-cors`, `docs/api-examples`
- For Devin contributions: `devin/TIMESTAMP-description`

### Making Changes

1. Create a new branch from `master`:

   ```bash
   git checkout -b feature/your-feature-name
   ```

2. Make your changes following the coding standards below
3. Test your changes locally
4. Commit with descriptive messages
5. Push to your fork and create a Pull Request

## Coding Standards

### Frontend (React/TypeScript)

- Use TypeScript for all new components
- Follow existing Material-UI patterns and component structure
- Use functional components with hooks
- Maintain consistent file organization:
  - Components in `src/components/`
  - Pages in `src/pages/`
  - Services in `src/services/`
  - Types in `src/types/`

### Backend (Python)

- Follow PEP 8 style guidelines
- Use type hints where appropriate
- Maintain error handling and logging
- Keep ML model logic in separate functions

### Code Quality

- Run tests before submitting: `npm test`
- Ensure TypeScript compilation passes: `npm run build`
- Follow existing code patterns and naming conventions
- Add comments for complex business logic

## Testing

### Frontend Tests

- Use Jest and React Testing Library
- Test user interactions and component behavior
- Mock external API calls

### ML Server Testing

- Test fraud detection endpoints manually
- Verify model loading and prediction accuracy
- Test error handling for invalid inputs

## Pull Request Guidelines

### Before Submitting

- [ ] Code follows project style guidelines
- [ ] Tests pass locally
- [ ] Changes are documented (README updates if needed)
- [ ] No console errors or warnings
- [ ] ML server functionality tested if applicable

### PR Description Template

```markdown
## Summary
Brief description of changes and motivation

## Changes Made
- List of specific changes
- Files modified
- New features added

## Testing
- [ ] Frontend tests pass
- [ ] Manual testing completed
- [ ] ML server endpoints tested (if applicable)

## Screenshots
Include screenshots for UI changes
```

### Review Process

- All PRs require review before merging
- Address feedback promptly
- Keep PRs focused and reasonably sized
- Link related issues when applicable

## Issue Reporting

### Bug Reports

Include:

- Steps to reproduce
- Expected vs actual behavior
- Browser/environment details
- Console errors or logs
- Screenshots if applicable

### Feature Requests

Include:

- Clear description of the feature
- Use case and business value
- Proposed implementation approach
- Any relevant mockups or examples

## Development Tips

### Common Tasks

```bash
# Start only frontend
$ npm start

# Start only ML server
$ python ml_server/app.py

# Build for production
$ npm run build

# Run tests
$ npm test
```

### Debugging

- Use browser dev tools for frontend debugging
- Check ML server logs for backend issues
- Verify environment variables in `.env`
- Test API endpoints with curl or Postman

### Working with ML Models

- Models are pre-trained and stored as `.pkl` files
- Retrain models if needed: `python ml_server/train_model.py`
- Test fraud detection with sample data from `mockApi.ts`

## Getting Help

- Check existing issues and documentation first
- Ask questions in PR comments or issues
- Review the codebase for similar implementations
- Test changes thoroughly before submitting

## Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help maintain a welcoming environment
- Follow GitHub's community guidelines

Thank you for contributing to the Insurance Analytics Platform!
