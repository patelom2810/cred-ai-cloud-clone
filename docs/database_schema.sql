-- ============================================================
-- CRED CLONE — SQLite APP DATABASE SCHEMA
-- Exclusively Mapped to Core Validated UI Screens
-- ============================================================

-- ============================================================
-- SCREEN 1 & 2: SplashScreen & DashboardScreen (Core Profile)
-- ============================================================

CREATE TABLE app_config (
    config_id       INTEGER         PRIMARY KEY AUTOINCREMENT,
    key_name        VARCHAR(50)     NOT NULL UNIQUE,
    key_value       VARCHAR(255)    NOT NULL,
    last_updated    TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id         INTEGER         PRIMARY KEY AUTOINCREMENT,
    mobile_number   VARCHAR(10)     NOT NULL UNIQUE,
    pan_number      VARCHAR(10)     NOT NULL UNIQUE,
    full_name       VARCHAR(100),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- SCREEN 3: UpiSetupScreen
--    Stores UPI identities & bank information
-- ============================================================

CREATE TABLE upi_accounts (
    upi_id          INTEGER         PRIMARY KEY AUTOINCREMENT,
    user_id         INTEGER         NOT NULL,
    upi_address     VARCHAR(100)    NOT NULL UNIQUE,  -- e.g. ompatel@okhdfc
    linked_phone    VARCHAR(10)     NOT NULL,
    bank_name       VARCHAR(50)     NOT NULL,
    is_verified     BOOLEAN         NOT NULL DEFAULT 0,
    linked_at       TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE
);


-- ============================================================
-- SCREEN 4: SpendAnalyzerScreen
--    Supports category progress bars and transaction lists
-- ============================================================

CREATE TABLE spend_categories (
    category_id     INTEGER         PRIMARY KEY AUTOINCREMENT,
    name            VARCHAR(50)     NOT NULL UNIQUE,  -- 'Food', 'Travel'
    icon_name       VARCHAR(50),                      -- Material Icon map
    color_hex       VARCHAR(10),                      -- flex custom color
    display_order   INTEGER         NOT NULL DEFAULT 0
);

CREATE TABLE transactions (
    txn_id          INTEGER         PRIMARY KEY AUTOINCREMENT,
    user_id         INTEGER         NOT NULL,
    merchant_name   VARCHAR(100)    NOT NULL,
    category_id     INTEGER         NOT NULL,
    amount          DECIMAL(12, 2)  NOT NULL,
    txn_date        DATE            NOT NULL,
    description     TEXT,
    FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY(category_id) REFERENCES spend_categories(category_id)
);


-- ============================================================
-- SCREEN 5: LowScoreScreen
--    Source of truth for credit scores < 700 
-- ============================================================

CREATE TABLE credit_scores (
    score_id        INTEGER         PRIMARY KEY AUTOINCREMENT,
    user_id         INTEGER         NOT NULL,
    score_value     INTEGER         NOT NULL CHECK (score_value BETWEEN 300 AND 900),
    bureau_name     VARCHAR(20)     NOT NULL DEFAULT 'CIBIL',
    fetched_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE
);


-- ============================================================
-- SCREEN 6: AiCreditCoachScreen
--    Drives the radial gauge, insights, and trend lines
-- ============================================================

CREATE TABLE ai_health_reports (
    report_id           INTEGER         PRIMARY KEY AUTOINCREMENT,
    user_id             INTEGER         NOT NULL,
    score_id            INTEGER         NOT NULL,
    report_week         INTEGER         NOT NULL,        -- e.g. 12
    utilisation_pct     DECIMAL(5, 2),                   -- e.g. 42.00
    on_time_payments    INTEGER         NOT NULL DEFAULT 0,
    generated_at        TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY(score_id) REFERENCES credit_scores(score_id)
);

CREATE TABLE ai_coach_tips (
    tip_id          INTEGER         PRIMARY KEY AUTOINCREMENT,
    report_id       INTEGER         NOT NULL,
    title           VARCHAR(150)    NOT NULL,
    description     TEXT            NOT NULL,
    impact_points   INTEGER,                           -- e.g. +18
    FOREIGN KEY(report_id) REFERENCES ai_health_reports(report_id) ON DELETE CASCADE
);


-- ============================================================
-- SAMPLE SEED DATA INSERTS
-- ============================================================

INSERT INTO app_config (key_name, key_value) VALUES 
    ('app_version', '1.0.0'),
    ('first_launch', 'false');

INSERT INTO users (mobile_number, pan_number, full_name) VALUES
    ('9876543210', 'ABCDE1234F', 'Om Patel');

INSERT INTO upi_accounts (user_id, upi_address, linked_phone, bank_name, is_verified) VALUES
    (1, 'ompatel@okhdfc', '9876543210', 'HDFC Bank', 1);

INSERT INTO spend_categories (name, icon_name, color_hex, display_order) VALUES
    ('Food & Dining', 'local_pizza',        '#EF5350', 1),
    ('Shopping',      'shopping_bag',       '#42A5F5', 2),
    ('Travel',        'flight_takeoff',     '#FFCA28', 3);

INSERT INTO transactions (user_id, merchant_name, category_id, amount, txn_date, description) VALUES
    (1, 'Swiggy', 1, 3200.00, '2026-03-22', 'Food delivery'),
    (1, 'Amazon', 2, 4899.00, '2026-03-14', 'Electronics purchase'),
    (1, 'IndiGo Airlines', 3, 6200.00, '2026-03-18', 'Flight');

INSERT INTO credit_scores (user_id, score_value, bureau_name) VALUES
    (1, 612, 'Experian'), -- Under 700 to force LowScoreScreen checks if needed
    (1, 762, 'CIBIL');

INSERT INTO ai_health_reports (user_id, score_id, report_week, utilisation_pct, on_time_payments) VALUES
    (1, 2, 12, 42.00, 12);

INSERT INTO ai_coach_tips (report_id, title, description, impact_points) VALUES
    (1, 'Pay down HDFC Regalia balance', 'Your utilisation on this card is 58%. A ₹6,000 payment this week could drop it to 28%.', 18);
