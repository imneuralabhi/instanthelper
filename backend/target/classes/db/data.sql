-- Pronto Seed Data

-- Workers (password: pronto123, BCrypt encoded)
INSERT INTO workers (worker_id, password_hash, name, phone, email, is_available, is_verified, rating, total_jobs) VALUES
('WRK1024', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Rajesh Kumar', '9876543210', 'rajesh@pronto.com', true, true, 4.8, 342),
('WRK1025', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Priya Sharma', '9876543211', 'priya@pronto.com', false, true, 4.9, 521);

-- Services (10 services across 5 categories)
INSERT INTO services (name, category, description, image_url, base_price, discounted_price, duration_minutes, rating, is_active, is_hot) VALUES
('Full Home Cleaning', 'Cleaning', 'Complete home cleaning including dusting, mopping, vacuuming, and bathroom sanitization.', 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400', 1499.00, 999.00, 120, 4.8, true, true),
('Kitchen Deep Clean', 'Cleaning', 'Deep cleaning of kitchen including stove, chimney, countertops, and sink.', 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400', 999.00, 799.00, 90, 4.6, true, false),
('Bathroom Sanitization', 'Cleaning', 'Complete bathroom cleaning and sanitization including tiles, fixtures, and drains.', 'https://images.unsplash.com/photo-1552321554-5fefe8c9ef14?w=400', 699.00, 499.00, 60, 4.7, true, true),
('Wash & Fold Laundry', 'Laundry', 'Professional wash, dry, and fold service for your everyday laundry.', 'https://images.unsplash.com/photo-1545173168-9f1947eebb7f?w=400', 399.00, 299.00, 45, 4.5, true, false),
('Dry Cleaning Pickup', 'Laundry', 'Convenient dry cleaning pickup and delivery for delicate garments.', 'https://images.unsplash.com/photo-1489274495321-974a0b64c835?w=400', 599.00, 449.00, 30, 4.4, true, false),
('AC Service & Repair', 'AC Repair', 'Complete AC servicing including filter cleaning, gas top-up, and performance check.', 'https://images.unsplash.com/photo-1635048424329-a9bfb146d4cc?w=400', 799.00, 599.00, 60, 4.9, true, true),
('AC Installation', 'AC Repair', 'Professional AC installation with proper mounting and electrical setup.', 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400', 1999.00, 1499.00, 90, 4.7, true, false),
('Plumbing Repair', 'Repairs', 'Expert plumbing repair for leaks, clogs, pipe replacement, and fixture installation.', 'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?w=400', 499.00, 349.00, 60, 4.6, true, false),
('Electrical Repair', 'Repairs', 'Safe and reliable electrical repair for wiring, switches, outlets, and fixtures.', 'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=400', 599.00, 399.00, 60, 4.5, true, true),
('Painting & Touch-up', 'Painting', 'Professional wall painting, touch-ups, and decorative finishes for your home.', 'https://images.unsplash.com/photo-1562259929-b4e1fd3aef09?w=400', 2999.00, 2499.00, 180, 4.8, true, false);

-- Offer Banners
INSERT INTO offer_banners (title, subtitle, image_url, cta_text, cta_action, is_active, display_order) VALUES
('Summer Cleaning Sale!', 'Get 40% off on all cleaning services this season. Book now!', 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800', 'Book Now', '/services/category/Cleaning', true, 0),
('Refer & Earn ₹50', 'Share your code with friends and earn wallet cashback on every booking.', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 'Share Now', '/referral', true, 1),
('AC Service Special', 'Beat the heat! AC servicing starting at just ₹599. Limited slots available.', 'https://images.unsplash.com/photo-1635048424329-a9bfb146d4cc?w=800', 'Book AC Service', '/services/category/AC Repair', true, 2);
