import argparse, random, csv
import numpy as np

def generate_products(path, num_products=5000):
    categories = ['Electronics','Fashion','Books','Home','Beauty','Sports','Toys','Grocery']
    with open(path, 'w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(['productId','name','category','description'])
        for i in range(1, num_products+1):
            name = f'Product_{i}'
            cat = random.choice(categories)
            desc = f'This is a {cat} product named {name} with features and specs.'
            writer.writerow([i, name, cat, desc])
    print(f'Wrote {num_products} products to {path}')

def generate_ratings(path, num_users=50000, num_products=5000, interactions=1000000):
    with open(path, 'w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(['userId','productId','rating','ts'])
        for _ in range(interactions):
            user = np.random.randint(1, num_users+1)
            prod = np.random.randint(1, num_products+1)
            rating = int(np.random.choice([1,2,3,4,5], p=[0.05,0.1,0.2,0.4,0.25]))
            ts = random.randint(978307200, 1700000000)
            writer.writerow([user, prod, rating, ts])
    print(f'Wrote {interactions} ratings to {path}')

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--products', default='data/products_large.csv')
    parser.add_argument('--ratings', default='data/ratings_large.csv')
    parser.add_argument('--num_products', type=int, default=5000)
    parser.add_argument('--num_users', type=int, default=50000)
    parser.add_argument('--interactions', type=int, default=1000000)
    args = parser.parse_args()
    generate_products(args.products, num_products=args.num_products)
    generate_ratings(args.ratings, num_users=args.num_users, num_products=args.num_products, interactions=args.interactions)
