-- Starter content for the portfolio.
-- Import this file after schema.sql. It resets profile, projects, skills, and
-- experience to these starter values; messages and admins are left untouched.

USE portfolio_ads;

SET NAMES utf8mb4;

TRUNCATE TABLE profile;
TRUNCATE TABLE projects;
TRUNCATE TABLE skills;
TRUNCATE TABLE experience;

-- Profile
-- Email, GitHub, and LinkedIn were not provided, so they start empty and can
-- be filled in from the admin panel.
INSERT INTO profile (id, name, title, bio, photo_url, email, github_url, linkedin_url) VALUES
(1,
 'Justin Rae S. Beduya',
 '3rd Year BS Computer Science Student',
 '3rd year Computer Science student who enjoys building web apps and hardware projects, with experience in software development and embedded systems. I''ve completed an ACT internship and am working on a software engineering project. I like turning ideas into working products, whether that means wiring sensors on a breadboard or shaping a clean, reliable interface. Right now I''m sharpening my software engineering skills through hands-on coursework and personal projects.',
 NULL,
 '',
 NULL,
 NULL
);

-- Projects
INSERT INTO projects (id, title, slug, short_description, long_description, cover_image, tech_tags, github_url, demo_url, featured) VALUES
(1,
 'ESP32 Water Quality Monitor',
 'esp32-water-quality-monitor',
 'An ESP32-based water quality monitoring system with turbidity and pH sensors that serves a live web dashboard over WiFi.',
 'An ESP32-based water quality monitoring system built around turbidity and pH sensors and programmed in Arduino/C++. The microcontroller reads the sensors, processes the measurements, and serves a real-time web dashboard over WiFi.\n\nThe dashboard runs in the browser and shows live sensor readings, so water quality can be checked without connecting to a serial monitor.',
 NULL,
 'ESP32, Arduino/C++, HTML/CSS/JS',
 NULL,
 NULL,
 1
),
(2,
 'HugaTiera',
 'hugatiera',
 'An ongoing software engineering project: a web application that connects gardeners and customers through separate dashboards, with a React frontend and a backend connected to a MySQL database.',
 'HugaTiera is an ongoing software engineering project: a web application with a React frontend and a backend connected to a MySQL database (run locally with XAMPP), with separate gardener and customer dashboards. I also redesigned its UI in Figma.\n\nStatus: In progress.',
 NULL,
 'React, MySQL, XAMPP, Figma',
 NULL,
 NULL,
 1
),
(3,
 'Gaming Habits Analysis',
 'gaming-habits-analysis',
 'A Jupyter notebook project that explores gaming habits using Python, pandas, and matplotlib.',
 'A data analysis project completed in a Jupyter notebook, focused on understanding gaming habits. The notebook uses Python with pandas and matplotlib to clean and explore the data, then presents the findings through clear visualizations and notes.',
 NULL,
 'Python, Jupyter, pandas, matplotlib',
 NULL,
 NULL,
 0
);

-- Skills
INSERT INTO skills (id, category, name) VALUES
(1, 'Languages', 'C++'),
(2, 'Languages', 'Java'),
(3, 'Languages', 'Python'),
(4, 'Languages', 'PHP'),
(5, 'Languages', 'SQL'),
(6, 'Web & Frameworks', 'React'),
(7, 'Web & Frameworks', 'Django'),
(8, 'Database', 'MySQL'),
(9, 'Hardware', 'Arduino/C++ (ESP32)'),
(10, 'Tools & Design', 'Figma'),
(11, 'Tools & Design', 'Jupyter'),
(12, 'Web & Frameworks', 'HTML'),
(13, 'Web & Frameworks', 'CSS');

-- Experience (dates were not provided and can be added from the admin panel)
INSERT INTO experience (id, title, organization, start_date, end_date, description) VALUES
(1,
 'ACT Internship',
 'ACT',
 NULL,
 NULL,
 'Completed an internship at ACT, gaining practical experience in a professional software development environment.'
),
(2,
 'Software Engineering Project',
 'Ongoing coursework',
 NULL,
 NULL,
 'Currently working on a software engineering project, planning, building, and documenting an application from idea to implementation.'
);
