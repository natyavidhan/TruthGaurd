# TruthGuard: AI-Powered Fact Checking for Social Media

TruthGuard is a browser extension and API service that helps users verify the truthfulness of content they encounter on social media platforms. Using advanced AI models including Groq's LLM, TruthGuard analyzes posts, identifies claims, and provides factual evaluations in real-time.

![TruthGuard Logo](extension/icons/icon48.png)

## Features

- **Claim Analysis**: Automatically extracts and verifies factual claims from social media posts
- **Multi-Platform Support**: Works across YouTube, Reddit, LinkedIn, and Instagram
- **Community Notes**: Collaborative verification through user-contributed notes
- **AI Detection**: Identifies potentially AI-generated media content
- **Real-time Feedback**: Instant visual indicators for content reliability
- **User Accounts**: Personal dashboard and contribution tracking

## Project Structure

```
truthgaurd/
├── extension/             # Browser extension files
│   ├── background.js      # Extension background script
│   ├── content.js         # Content script injected into web pages
│   ├── manifest.json      # Extension configuration
│   ├── popup.html         # Extension popup UI
│   ├── popup.js           # Extension popup logic
│   ├── styles.css         # Extension styles
│   └── icons/             # Extension icons
├── truthgaurd/            # Backend API service
│   ├── main.py            # Flask API entry point
│   ├── groq_classifier.py # AI-powered fact checking
│   └── requirements.txt   # Python dependencies
└── Dockerfile             # Containerization configuration
```

## Installation

### Backend API

1. **Environment Setup**:
   ```bash
   # Clone the repository
   git clone https://github.com/yourusername/truthgaurd.git
   cd truthgaurd
   
   # Set up virtual environment (optional but recommended)
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   
   # Install dependencies
   pip install -r truthgaurd/requirements.txt
   ```

2. **Environment Variables**:
   Create a `.env` file in the project root with:
   ```
   MONGO_URI=mongodb://localhost:27017/
   SECRET_KEY=your_secret_key_here
   GROQ_API_KEY=your_groq_api_key_here
   ```

3. **Database**:
   Install MongoDB and ensure it's running on the default port (27017).

4. **Run the API**:
   ```bash
   python -m flask --app truthgaurd/main.py run --debug
   ```
   The API will be available at `http://127.0.0.1:5000/`.

### Browser Extension

1. **Install in Chrome**:
   - Open Chrome and go to `chrome://extensions/`
   - Enable "Developer mode" in the top-right corner
   - Click "Load unpacked" and select the `extension` directory from this repository

2. **Configure the Extension**:
   - By default, the extension connects to `http://127.0.0.1:5000/`
   - For custom configurations, modify the host permissions in `manifest.json`

## Using Docker

You can also run the backend using Docker:

```bash
# Build the Docker image
docker build -t truthgaurd .

# Run the container
docker run -p 5000:5000 --env-file .env truthgaurd
```

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/health` | GET | Health check for service status |
| `/api/register` | POST | Register a new user account |
| `/api/login` | POST | Authenticate and create session |
| `/api/me` | GET | Get current user information |
| `/api/logout` | GET | End user session |
| `/api/analyze` | POST | Analyze text content for truthfulness |
| `/api/evaluation/<site>/<post_id>` | GET | Retrieve existing analysis |
| `/api/notes/<post_id>` | GET | Get community notes for content |
| `/api/notes/<post_id>` | POST | Add a community note |
| `/api/notes/<post_id>/vote` | POST | Vote on a community note |

## AI Models

TruthGuard uses two AI approaches for fact verification:

1. **Primary**: Groq's LLMs for advanced fact checking and claim extraction
2. **Fallback**: HuggingFace Transformers zero-shot classification model

## Development

### Requirements

- Python 3.9+
- MongoDB
- Groq API key (for enhanced fact checking)
- Node.js (for extension development)

### Extension Development

The extension is built using vanilla JavaScript and the Chrome Extension Manifest V3.
To modify the extension:

1. Edit files in the `extension/` directory
2. Reload the extension in Chrome to test changes

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Groq for providing API access to their LLM models
- HuggingFace for transformer models
- The open-source community for various libraries used in this project