-- Table to store FAQ questions and answers
CREATE TABLE faq (
    id SERIAL PRIMARY KEY,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Insert some sample FAQs
INSERT INTO faq (question, answer) VALUES
('What are your working hours?', 'Our working hours are 9 AM to 6 PM, Monday to Friday.'),
('Where are you located?', 'We are located in Lahore, Pakistan.'),
('Do you offer online consultations?', 'Yes, online consultations are available by appointment.');

-- Table to log user queries and responses
CREATE TABLE qa_logs (
    id SERIAL PRIMARY KEY,
    user_query TEXT NOT NULL,
    matched_answer TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
