-- ==========================================
-- INITIAL DATA SEEDS
-- ==========================================

-- 1. Insert Software Owner (SaaS Admin)
INSERT INTO auth_schema.global_user (id, name, email, password, account_type)
VALUES ('11111111-1111-1111-1111-111111111111', 'SuperSaaS Admin', 'admin@aquasertao.com', crypt('admin123', gen_salt('bf')), 'SAAS_ADMIN');

-- 2. Insert SaaS Plans (Monetization)
INSERT INTO billing_schema.saas_plan (id, name, max_tanks, max_users, price_monthly) VALUES
('22222222-2222-2222-2222-222222222221', 'Free', 3, 2, 0.00),
('22222222-2222-2222-2222-222222222222', 'Basic', 10, 5, 29.90),
('22222222-2222-2222-2222-222222222223', 'Professional', 30, 15, 59.90),
('22222222-2222-2222-2222-222222222224', 'Enterprise', 100, 50, 99.90);

-- 3. Insert Main Client User (Farm Owner)
INSERT INTO auth_schema.global_user (id, name, email, password, account_type)
VALUES ('44444444-4444-4444-4444-444444444444', 'John Doe', 'john@testfarm.com', crypt('password123', gen_salt('bf')), 'CLIENT');

-- 4. Create Tenant (Farm) for the Main Client
INSERT INTO auth_schema.farm_tenant (id, name, cnpj, owner_id)
VALUES ('55555555-5555-5555-5555-555555555555', 'Clear Waters Farm', '98.765.432/0001-11', '44444444-4444-4444-4444-444444444444');

-- 5. Link Main Client as the Owner of his Farm
INSERT INTO auth_schema.user_farm_link (user_id, farm_id, access_role)
VALUES ('44444444-4444-4444-4444-444444444444', '55555555-5555-5555-5555-555555555555', 'FARM_OWNER');
