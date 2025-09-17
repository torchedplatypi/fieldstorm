INSERT INTO teams (name) VALUES
('Boston College'),
('California'),
('Clemson'),
('Duke'),
('Florida State'),
('Georgia Tech'),
('Louisville'),
('Miami'),
('North Carolina'),
('NC State'),
('Notre Dame'),
('Pittsburgh'),
('SMU'),
('Stanford'),
('Syracuse'),
('Virginia'),
('Virginia Tech'),
('Wake Forest'),

('Georgia State'),
('VMI'),
('Georgia'),
('Vanderbilt');

INSERT INTO games (home_team_id, away_team_id, home_score, away_score, game_date, week, season) VALUES
((SELECT id FROM teams WHERE name='Georgia Tech'), (SELECT id FROM teams WHERE name='Florida State'), 24, 21, '2024-08-24', 0, 2024),
((SELECT id FROM teams WHERE name='Georgia Tech'), (SELECT id FROM teams WHERE name='Georgia State'), 35, 12, '2024-08-31', 1, 2024),
((SELECT id FROM teams WHERE name='Syracuse'), (SELECT id FROM teams WHERE name='Georgia Tech'), 31, 28, '2024-09-07', 2, 2024),
((SELECT id FROM teams WHERE name='Georgia Tech'), (SELECT id FROM teams WHERE name='VMI'), 59, 7, '2024-09-14', 3, 2024),
((SELECT id FROM teams WHERE name='Louisville'), (SELECT id FROM teams WHERE name='Georgia Tech'), 31, 19, '2024-09-21', 4, 2024),
((SELECT id FROM teams WHERE name='Georgia Tech'), (SELECT id FROM teams WHERE name='Clemson'), 24, 21, '2024-10-06', 5, 2024),
((SELECT id FROM teams WHERE name='Georgia Tech'), (SELECT id FROM teams WHERE name='Miami'), 28, 23, '2024-11-09', 10, 2024),
((SELECT id FROM teams WHERE name='NC State'), (SELECT id FROM teams WHERE name='Georgia Tech'), 30, 29, '2024-11-21', 11, 2024),
((SELECT id FROM teams WHERE name='Georgia'), (SELECT id FROM teams WHERE name='Georgia Tech'), 42, 44, '2024-11-29', 12, 2024),
((SELECT id FROM teams WHERE name='Vanderbilt'), (SELECT id FROM teams WHERE name='Georgia Tech'), 35, 27, '2024-12-27', 14, 2024);

