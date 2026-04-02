import pandas as pd
from sqlalchemy import text
from sklearn.metrics.pairwise import cosine_similarity

class CollabRecommender:
    def __init__(self, engine):
        self.engine = engine
        self.matrix = None
        self.df = None

    def load_data(self):
        query = "SELECT userId, productId, rating FROM ratings"
        self.df = pd.read_sql(query, self.engine)
        return self.df

    def fit(self):
        if self.df is None:
            self.load_data()

        pivot = self.df.pivot_table(index='userId', columns='productId', values='rating').fillna(0)
        self.matrix = cosine_similarity(pivot.T)
        self.sim_df = pd.DataFrame(self.matrix, index=pivot.columns, columns=pivot.columns)

    def recommend(self, product_id, topn=5):
        if self.df is None or self.matrix is None:
            self.fit()

        if product_id not in self.sim_df.columns:
            raise ValueError(f"Product ID {product_id} not found.")

        scores = self.sim_df[product_id].sort_values(ascending=False)[1:topn+1]
        recs = pd.DataFrame({'productId': scores.index, 'similarity': scores.values})
        return recs
