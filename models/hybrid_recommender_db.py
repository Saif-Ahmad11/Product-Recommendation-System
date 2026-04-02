from models.content_recommender_db import ContentRecommenderDB
from models.collab_recommender_db import CollabRecommenderDB
import pandas as pd

class HybridRecommenderDB:
    def __init__(self, engine=None):
        self.content = ContentRecommenderDB(engine)
        self.collab = CollabRecommenderDB(engine)

    def recommend(self, user_id, product_id, topn=10, alpha=0.6):
        content_list = self.content.recommend(product_id, topn=200)
        content_scores = {int(x['productId']): (200-i) for i,x in enumerate(content_list)}
        collab_scores_series = self.collab.predict_scores_for_user(user_id)
        collab_scores = {int(k): float(v) for k,v in collab_scores_series.to_dict().items()}
        candidate_ids = set(list(content_scores.keys()) + list(collab_scores.keys()))
        combined = []
        for mid in candidate_ids:
            c = content_scores.get(mid, 0)
            cf = collab_scores.get(mid, 0)
            score = alpha * c + (1-alpha) * cf
            combined.append((mid, score))
        combined = sorted(combined, key=lambda x: x[1], reverse=True)[:topn]
        movies = pd.read_sql('SELECT productId, name FROM products WHERE productId IN ({})'.format(','.join(str(x[0]) for x in combined)), self.content.engine).set_index('productId')
        results = []
        for mid, sc in combined:
            if mid in movies.index:
                results.append({'productId': int(mid), 'name': movies.loc[mid]['name'], 'score': float(sc)})
        return results
