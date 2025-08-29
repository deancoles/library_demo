INSERT INTO book (book_title, book_author, book_series, book_year_published) VALUES
('The Mysterious Affair at Styles',    'Agatha Christie', 'Poirot', 1920),
('Murder on the Orient Express',       'Agatha Christie', 'Poirot', 1934),
('Death on the Nile',                  'Agatha Christie', 'Poirot', 1937),
('Hercule Poirot''s Christmas',        'Agatha Christie', 'Poirot', 1938),
('Five Little Pigs',                   'Agatha Christie', 'Poirot', 1942),
('Curtain: Poirot''s Last Case',       'Agatha Christie', 'Poirot', 1975),
('The Murder at the Vicarage',         'Agatha Christie', 'Marple', 1930),
('The Body in the Library',            'Agatha Christie', 'Marple', 1942),
('A Murder is Announced',              'Agatha Christie', 'Marple', 1950),
('They Do It with Mirrors',            'Agatha Christie', 'Marple', 1952),
('4.50 from Paddington',               'Agatha Christie', 'Marple', 1957),
('Nemesis',                            'Agatha Christie', 'Marple', 1971),
('A Study in Scarlet',                 'Arthur Conan Doyle', 'Sherlock Holmes', 1887),
('The Sign of Four',                   'Arthur Conan Doyle', 'Sherlock Holmes', 1890),
('The Adventures of Sherlock Holmes',  'Arthur Conan Doyle', 'Sherlock Holmes', 1892),
('The Hound of the Baskervilles',      'Arthur Conan Doyle', 'Sherlock Holmes', 1902),
('The Valley of Fear',                 'Arthur Conan Doyle', 'Sherlock Holmes', 1915),
('His Last Bow',                       'Arthur Conan Doyle', 'Sherlock Holmes', 1917);

INSERT INTO patron (patron_first_name, patron_last_name, patron_join_date) VALUES
('Alice', 'Johnson', '2024-01-15'),
('Ben',   'Miller',  '2024-02-20'),
('Chloe', 'Smith',   '2024-03-05'),
('David', 'Brown',   '2024-04-12'),
('Ella',  'Wilson',  '2024-05-30'),
('Frank', 'Moore',   '2024-07-10'),
('Grace', 'Taylor',  '2024-08-03'),
('Harry', 'Clark',   '2024-09-18');

INSERT INTO loan (loan_book_id, loan_patron_id, loan_date, loan_due_date, loan_return_date) VALUES
(1,  1, '2025-08-01', '2025-08-15', NULL),
(7,  2, '2025-08-05', '2025-08-19', '2025-08-17'),
(13, 3, '2025-08-10', '2025-08-24', NULL),
(6,  4, '2025-08-12', '2025-08-26', NULL),
(15, 5, '2025-08-20', '2025-09-03', NULL),
(3,  1, '2025-07-01', '2025-07-15', '2025-07-12'),
(10, 6, '2025-08-02', '2025-08-16', '2025-08-15'),
(4,  7, '2025-08-18', '2025-09-01', NULL),
(18, 8, '2025-08-03', '2025-08-17', '2025-08-17');

