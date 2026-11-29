-- EPICS: AI-assisted health referral system
-- Prototype database using SQLite. Use only synthetic test data.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    display_name TEXT,
    preferred_language TEXT DEFAULT 'unknown',
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS conversations (
    conversation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    channel TEXT NOT NULL CHECK(channel IN ('telegram','ivr','web','other')),
    started_at TEXT DEFAULT CURRENT_TIMESTAMP,
    ended_at TEXT,
    FOREIGN KEY(user_id) REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS messages (
    message_id INTEGER PRIMARY KEY AUTOINCREMENT,
    conversation_id INTEGER NOT NULL,
    sender TEXT NOT NULL CHECK(sender IN ('user','bot','system')),
    message_text TEXT NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(conversation_id) REFERENCES conversations(conversation_id)
);

CREATE TABLE IF NOT EXISTS facilities (
    facility_id INTEGER PRIMARY KEY AUTOINCREMENT,
    facility_name TEXT NOT NULL,
    village_or_area TEXT NOT NULL,
    contact_phone TEXT,
    services TEXT
);

CREATE TABLE IF NOT EXISTS referrals (
    referral_id INTEGER PRIMARY KEY AUTOINCREMENT,
    conversation_id INTEGER,
    facility_id INTEGER,
    referral_reason TEXT,
    status TEXT NOT NULL DEFAULT 'pending'
      CHECK(status IN ('pending','accepted','completed','cancelled')),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(conversation_id) REFERENCES conversations(conversation_id),
    FOREIGN KEY(facility_id) REFERENCES facilities(facility_id)
);

CREATE INDEX IF NOT EXISTS idx_messages_conversation
  ON messages(conversation_id);
CREATE INDEX IF NOT EXISTS idx_referrals_status
  ON referrals(status);
CREATE INDEX IF NOT EXISTS idx_conversations_user
  ON conversations(user_id);

-- Synthetic sample records
INSERT INTO users(display_name, preferred_language)
VALUES ('Demo User 1','Hindi'), ('Demo User 2','English');

INSERT INTO facilities(facility_name, village_or_area, contact_phone, services)
VALUES ('Demo Primary Health Centre','Demo Village','0000000000','General consultation'),
       ('Demo Community Clinic','Demo Town','0000000000','General consultation');

INSERT INTO conversations(user_id, channel)
VALUES (1,'telegram'), (2,'ivr');

INSERT INTO messages(conversation_id, sender, message_text)
VALUES (1,'user','I need help finding a nearby health facility.'),
       (1,'bot','I can help provide general information and referral options.'),
       (2,'user','I would like information about clinic services.');

INSERT INTO referrals(conversation_id, facility_id, referral_reason, status)
VALUES (1,1,'Demo referral reason','pending');

-- Report: referral status summary
SELECT status, COUNT(*) AS total
FROM referrals
GROUP BY status;

-- Report: messages for a conversation
SELECT sender, message_text, created_at
FROM messages
WHERE conversation_id = 1
ORDER BY created_at;

-- Report: referrals with destination
SELECT r.referral_id, f.facility_name, f.village_or_area,
       r.referral_reason, r.status, r.created_at
FROM referrals r
LEFT JOIN facilities f ON r.facility_id = f.facility_id
ORDER BY r.created_at DESC;
