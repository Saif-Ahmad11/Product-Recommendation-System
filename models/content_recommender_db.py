import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import linear_kernel
from sqlalchemy import text

class ContentRecommender:
    def __init__(self, engine):
        self.engine = engine
        self.df = None
        self.tfidf = TfidfVectorizer(stop_words='english')
        self.matrix = None

    def load_data(self):
        query = "SELECT id as productId, name, category, description FROM products"
        self.df = pd.read_sql(query, self.engine)
        self.df['text'] = self.df['name'].fillna('') + " " + self.df['category'].fillna('') + " " + self.df['description'].fillna('')
        return self.df

    def fit(self):
        if self.df is None:
            self.load_data()
        self.matrix = self.tfidf.fit_transform(self.df['text'].astype(str))

    def recommend(self, product_id, topn=5):
        if self.df is None or self.matrix is None:
            self.fit()

        if product_id not in self.df['productId'].values:
            raise ValueError(f"Product ID {product_id} not found.")

        idx = self.df[self.df['productId'] == product_id].index[0]
        cosine_sim = linear_kernel(self.matrix[idx:idx+1], self.matrix).flatten()
        sim_scores = list(enumerate(cosine_sim))
        sim_scores = sorted(sim_scores, key=lambda x: x[1], reverse=True)[1:topn+1]

        rec_indices = [i[0] for i in sim_scores]
        return self.df.iloc[rec_indices][['productId', 'name', 'category']]
