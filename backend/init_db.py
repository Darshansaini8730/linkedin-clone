from app import app, db, User, Post
from flask_bcrypt import Bcrypt
from datetime import datetime

bcrypt = Bcrypt(app)

def init_database():
    with app.app_context():
        # Create tables
        db.create_all()
        
        # Check if demo users already exist
        if User.query.filter_by(email='demo@example.com').first():
            print("Demo users already exist!")
            return
        
        # Create demo users
        demo_user = User(
            name='Demo User',
            email='demo@example.com',
            password_hash=bcrypt.generate_password_hash('demo123').decode('utf-8'),
            bio='This is a demo account for testing the LinkedIn clone platform.'
        )
        
        admin_user = User(
            name='Admin User',
            email='admin@example.com',
            password_hash=bcrypt.generate_password_hash('admin123').decode('utf-8'),
            bio='Administrator account with full access to the platform.'
        )
        
        # Add users to database
        db.session.add(demo_user)
        db.session.add(admin_user)
        db.session.commit()
        
        # Create sample posts
        sample_posts = [
            {
                'content': 'Just joined this amazing LinkedIn clone platform! Looking forward to connecting with professionals here. #networking #community',
                'user_id': demo_user.id
            },
            {
                'content': 'Excited to share my thoughts and experiences with this community. Let\'s build meaningful connections together!',
                'user_id': demo_user.id
            },
            {
                'content': 'Welcome everyone to our LinkedIn clone platform! This is a great place to share your professional insights and connect with others.',
                'user_id': admin_user.id
            },
            {
                'content': 'As an admin, I\'m here to help ensure this platform runs smoothly. Feel free to reach out if you need any assistance!',
                'user_id': admin_user.id
            },
            {
                'content': 'The best way to predict the future is to create it. What are your thoughts on this quote?',
                'user_id': demo_user.id
            }
        ]
        
        for post_data in sample_posts:
            post = Post(**post_data)
            db.session.add(post)
        
        db.session.commit()
        
        print("Database initialized successfully!")
        print("Demo users created:")
        print("- Email: demo@example.com, Password: demo123")
        print("- Email: admin@example.com, Password: admin123")
        print(f"Created {len(sample_posts)} sample posts")

if __name__ == '__main__':
    init_database()
