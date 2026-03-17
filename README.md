# 🎨 Virtual AI Interior Designer

A professional web application for AI-powered interior design with camera integration, chatbot assistance, and architectural inspiration from Indian landmarks.

## Features

✨ **Core Features:**
- 👤 User Authentication (Login/Signup)
- 🎨 Interactive Design Canvas with Drawing Tools
- 🎥 Camera Integration for Real-time Design
- 💬 AI Chatbot Assistant for Design Advice
- 🏛️ Architectural Inspiration Database (Indian Buildings)
- 📐 Design Management & Export
- 🎯 Color Palette Suggestions
- 📊 Dashboard & Design History

## Tech Stack

**Frontend:**
- HTML5
- CSS3 (Responsive Design)
- JavaScript (ES6+)
- Canvas API for Drawing

**Backend:**
- Python 3.8+
- Flask (Web Framework)
- Flask-CORS (Cross-Origin Support)
- PyMongo (MongoDB Integration)
- NLTK & TextBlob (Chatbot NLP)

**Database:**
- MongoDB (NoSQL)

## Project Structure

```
AI DESIGN/
├── backend/
│   ├── app.py                 # Main Flask application
│   ├── config.py              # Configuration settings
│   ├── models.py              # Database models
│   ├── chatbot.py             # AI Chatbot logic
│   ├── architectural_data.py  # Indian buildings database
│   ├── requirements.txt        # Python dependencies
│   └── .env                   # Environment variables
└── frontend/
    ├── index.html             # Login page
    ├── dashboard.html         # Main dashboard
    ├── designer.html          # Design studio
    ├── style.css              # Styling
    ├── script.js              # Main JavaScript
    └── designer.js            # Designer page logic
```

## Installation & Setup

### Prerequisites
- Python 3.8 or higher
- MongoDB (Local or Cloud - MongoDB Atlas)
- Modern web browser
- Git (optional)

### Step 1: Install MongoDB

**Option A: Local MongoDB**
- Download from: https://www.mongodb.com/try/download/community
- Install and start MongoDB service

**Option B: MongoDB Atlas (Cloud)**
- Create account at: https://www.mongodb.com/cloud/atlas
- Create a cluster and get connection string
- Update MONGO_URI in .env file

### Step 2: Backend Setup

1. Navigate to backend folder:
```bash
cd backend
```

2. Create virtual environment:
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# macOS/Linux
python3 -m venv venv
source venv/bin/activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Ensure .env file exists with proper configuration:
```
MONGO_URI=mongodb://localhost:27017/ai_interior_designer
SECRET_KEY=your-secret-key-change-in-production
DEBUG=True
HOST=127.0.0.1
PORT=5000
```

5. Run the Flask server:
```bash
python app.py
```

Server should start at: http://127.0.0.1:5000

### Step 3: Frontend Setup

1. Navigate to frontend folder:
```bash
cd ../frontend
```

2. Start a local web server (Python):
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000
```

3. Or use any other web server (Apache, Nginx, etc.)

4. Open browser and go to:
```
http://localhost:8000
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Designs
- `POST /api/designs/save` - Save design
- `GET /api/designs/user/<user_id>` - Get user designs
- `PUT /api/designs/update/<design_id>` - Update design

### Chatbot
- `POST /api/chat/message` - Send message to chatbot
- `POST /api/chat/design-suggestion` - Get design suggestions
- `GET /api/chat/history/<user_id>` - Get chat history

### Buildings (Inspiration)
- `GET /api/buildings/all` - Get all buildings
- `GET /api/buildings/<building_name>` - Get specific building details
- `GET /api/buildings/color-palette` - Get color palettes

### Utilities
- `POST /api/image/process` - Process uploaded image
- `GET /api/health` - Health check

## Usage Guide

### 1. Login/Registration
- Create account or login with credentials
- Demo account: email: demo@example.com, password: demo123

### 2. Dashboard
- View overview of all features
- Access your saved designs
- Browse architectural inspirations
- Chat with AI assistant

### 3. Design Studio
- **Canvas**: Draw shapes (rectangle, circle, line, text)
- **Colors**: Select from color picker or Indian building palettes
- **Camera**: Capture images directly from webcam
- **Tools**: Rectangle, Circle, Line, Text, Image
- **Export**: Download designs as PNG

### 4. Inspiration
- Browse 10+ famous Indian architectural landmarks
- Explore color schemes and materials
- Apply inspiration to your designs

### 5. Chatbot
- Ask design questions
- Get personalized suggestions
- Learn about colors, furniture, layouts

## Database Collections

### Users Collection
```json
{
  "_id": ObjectId,
  "email": "user@example.com",
  "password": "hashed_password",
  "name": "User Name",
  "created_at": ISODate(),
  "designs": []
}
```

### Designs Collection
```json
{
  "_id": ObjectId,
  "user_id": "string",
  "name": "Design Name",
  "description": "Design description",
  "image": "base64_image",
  "elements": [],
  "created_at": ISODate(),
  "updated_at": ISODate()
}
```

### Chats Collection
```json
{
  "_id": ObjectId,
  "user_id": "string",
  "message": "user message",
  "response": "bot response",
  "category": "general",
  "created_at": ISODate()
}
```

## Indian Architectural Buildings Included

1. ✨ Taj Mahal - Agra, Uttar Pradesh
2. 🏰 Hawa Mahal (Palace of Winds) - Jaipur, Rajasthan
3. 🎪 India Gate - New Delhi
4. 👑 Mysore Palace - Mysore, Karnataka
5. 🕌 Qutub Minar - Delhi
6. 🏛️ Charminar - Hyderabad, Telangana
7. 🎨 Jaipur City Palace - Jaipur, Rajasthan
8. 🛕 Khajuraho Temples - Madhya Pradesh
9. 🏛️ Sri Meenakshi Temple - Madurai, Tamil Nadu
10. 🏰 Amer Fort - Jaipur, Rajasthan

Each building includes:
- Historical information
- Architectural style & period
- Color schemes
- Materials used
- Design inspirations

## Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running locally or connection string is correct
- Check MONGO_URI in .env file
- Verify MongoDB port (default: 27017)

### CORS Error
- Backend already has CORS enabled
- Ensure frontend and backend are on allowed origins
- Check Flask app configuration

### Camera Not Working
- Grant browser permission to access webcam
- Check HTTPS (required for camera access in some browsers)
- Ensure camera is not in use by other applications

### Python Module Not Found
- Activate virtual environment
- Run: pip install -r requirements.txt
- Check Python version (3.8+)

## Features Details

### 🎥 Camera Integration
- Real-time webcam access
- Capture and add images to designs
- Image processing and enhancement

### 💬 Chatbot
- NLP-based responses
- Design-specific advice
- Color and furniture suggestions
- Layout recommendations

### 🎨 Design Tools
- Multiple shape tools
- Color customization
- Layer management
- Element properties (opacity, stroke width)

### 🏛️ Architectural Inspiration
- 10+ Indian landmarks
- Color palettes extracted from architecture
- Historical and cultural information
- Design element suggestions

## Future Enhancements

- [ ] 3D Design Preview
- [ ] Augmented Reality (AR) Integration
- [ ] Team Collaboration
- [ ] Advanced Image Recognition
- [ ] Material & Texture Library
- [ ] Budget Calculator
- [ ] Furniture Marketplace Integration
- [ ] Social Sharing
- [ ] Advanced Chatbot with ML
- [ ] Mobile App (React Native)

## Performance Tips

1. **Browser Optimization:**
   - Clear cache regularly
   - Use modern browsers (Chrome, Firefox, Edge)
   - Disable extensions if experiencing slowness

2. **Backend Optimization:**
   - Use MongoDB indexes
   - Implement caching
   - Optimize image processing

3. **Network Optimization:**
   - Compress images before upload
   - Use CDN for static files
   - Enable gzip compression

## Security Considerations

⚠️ **Important Security Notes:**
- Change SECRET_KEY in production
- Use environment variables for sensitive data
- Implement password hashing (currently using plain text for demo)
- Enable HTTPS in production
- Implement rate limiting
- Add input validation & sanitization
- Use JWT for authentication tokens
- Implement proper CORS policies

## License

This project is open source and available under the MIT License.

## Support & Contact

For issues, bugs, or feature requests:
1. Check existing issues
2. Create detailed bug reports
3. Test on different browsers

## Credits

- Architectural data sourced from historical records
- Color palettes extracted from building imagery
- Built with Python, Flask, MongoDB, and Vanilla JavaScript

---

**Happy Designing! 🎨✨**

Last Updated: February 22, 2026
