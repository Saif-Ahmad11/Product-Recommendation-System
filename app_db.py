import streamlit as st
import pandas as pd
import pymysql
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import linear_kernel

# -----------------------------
# Database Connection
# -----------------------------
def get_connection():
    return pymysql.connect(
        host="localhost",
        user="root",
        password="",  # Change this if needed
        database="recommender_db",
        port=3308,
    )

# -----------------------------
# Fetch Data
# -----------------------------
@st.cache_data
def load_data():
    conn = get_connection()
    query = "SELECT * FROM products"
    df = pd.read_sql(query, conn)
    conn.close()
    return df

@st.cache_data
def load_ratings():
    conn = get_connection()
    query = "SELECT * FROM ratings"
    df = pd.read_sql(query, conn)
    conn.close()
    return df

# -----------------------------
# Recommend Products
# -----------------------------
def get_recommendations(product_name, products_df, top_n=5):
    products_df = products_df.dropna(subset=['description', 'category', 'name'])
    products_df['content'] = (
        products_df['name'] + " " + products_df['category'] + " " + products_df['description']
    )

    tfidf = TfidfVectorizer(stop_words='english')
    tfidf_matrix = tfidf.fit_transform(products_df['content'])

    cosine_sim = linear_kernel(tfidf_matrix, tfidf_matrix)

    indices = pd.Series(products_df.index, index=products_df['name']).drop_duplicates()

    if product_name not in indices:
        return None

    idx = indices[product_name]
    sim_scores = list(enumerate(cosine_sim[idx]))
    sim_scores = sorted(sim_scores, key=lambda x: x[1], reverse=True)
    sim_scores = sim_scores[1:top_n+1]
    product_indices = [i[0] for i in sim_scores]

    return products_df.iloc[product_indices]

# -----------------------------
# Save Rating
# -----------------------------
def save_rating(userid, productid, rating):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO ratings (userid, productid, rating) VALUES (%s, %s, %s)",
        (userid, productid, rating)
    )
    conn.commit()
    conn.close()

# -----------------------------
# Streamlit UI
# -----------------------------
st.set_page_config(page_title="AI Product Recommender", layout="wide")

st.title("🛍️ Product Recommendation System")
st.markdown("Get personalized product recommendations instantly!")

# Load Data
products = load_data()

# Sidebar for user interaction
st.sidebar.header("🔐 User Panel")
user_id = st.sidebar.number_input("Enter your User ID", min_value=1, step=1)
st.sidebar.write("👋 Welcome User", user_id)

# Show Products
st.subheader("📦 Available Products")
search_query = st.text_input("Search for a product by name")

if search_query:
    filtered = products[products['name'].str.contains(search_query, case=False, na=False)]
else:
    filtered = products.copy()

for _, row in filtered.iterrows():
    with st.expander(f"{row['name']} - ${row['price']} ⭐{row['rating']}"):
        st.image(row['image_url'], width=250)
        st.write(f"**Category:** {row['category']}")
        st.write(f"**Description:** {row['description']}")
        st.write(f"**Price:** ${row['price']}")
        st.write(f"**Rating:** {row['rating']}")
        if st.button(f"Recommend Similar to {row['name']}", key=row['id']):
            recommendations = get_recommendations(row['name'], products)
            if recommendations is not None:
                st.subheader("🧠 Recommended Products")
                for _, rec in recommendations.iterrows():
                    st.markdown(f"**{rec['name']}** - {rec['category']} (${rec['price']}) ⭐{rec['rating']}")
                    st.image(rec['image_url'], width=200)
            else:
                st.warning("No similar products found.")

        rating = st.slider(f"Rate {row['name']}", 1, 5, 3, key=f"rating_{row['id']}")
        if st.button(f"Submit Rating for {row['name']}", key=f"rate_{row['id']}"):
            save_rating(user_id, row['id'], rating)
            st.success(f"✅ You rated {row['name']} {rating}/5!")

st.markdown("---")
st.caption("📊 Powered by AI Content-Based Filtering | Developed with ❤️ in Streamlit")
