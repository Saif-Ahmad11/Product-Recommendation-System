🛍️ AI Product Recommendation System

An intelligent content-based product recommendation system built using Streamlit, Machine Learning, and MySQL.
This application suggests similar products based on user-selected items using TF-IDF vectorization and cosine similarity.

🚀 Features
🔍 Search products by name
📦 View product details (image, category, price, rating)
🧠 Get AI-based product recommendations
⭐ Rate products and store feedback in database
👤 User-based interaction via User ID
⚡ Fast and interactive UI using Streamlit

🧠 How It Works
Combines product name, category, and description
Converts text into numerical form using TF-IDF Vectorizer
Calculates similarity using Cosine Similarity
Recommends top similar products instantly
🛠️ Tech Stack
Frontend: Streamlit
Backend: Python
Database: MySQL (PyMySQL)
Machine Learning: Scikit-learn
Data Processing: Pandas

📂 Project Structure

├── app.py                # Main Streamlit application
├── database/
│   ├── products.sql     # Products table
│   ├── ratings.sql      # Ratings table
├── requirements.txt
└── README.md


⚙️ Installation & Setup

1.Clone the repository
git clone https://github.com/your-username/repo-name.git
cd repo-name

2. Install dependencies
pip install -r requirements.txt

3. Setup MySQL database
Create database: recommender_db
Import tables: products and ratings

4.Update database credentials in app.py
host="localhost",
user="root",
password="",
port=3308

5. Run the application
streamlit run app.py
