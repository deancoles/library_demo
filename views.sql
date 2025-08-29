-- Availability view
CREATE OR REPLACE VIEW v_book_availability AS
SELECT
  book.book_id,
  book.book_title,
  book.book_author,
  book.book_series,
  CASE
    WHEN EXISTS (
      SELECT 1 FROM loan
      WHERE loan.loan_book_id = book.book_id
        AND loan.loan_return_date IS NULL
    ) THEN 'On loan'
    ELSE 'Available'
  END AS availability
FROM book;

-- Patron activity
CREATE OR REPLACE VIEW v_patron_activity AS
SELECT
  patron.patron_id,
  patron.patron_first_name,
  patron.patron_last_name,
  COUNT(loan.loan_id) AS total_loans,
  MAX(loan.loan_date) AS last_loan_date
FROM patron
LEFT JOIN loan ON loan.loan_patron_id = patron.patron_id
GROUP BY patron.patron_id, patron.patron_first_name, patron.patron_last_name;

-- Series counts
CREATE OR REPLACE VIEW v_series_counts AS
SELECT
  book.book_series,
  COUNT(*) AS total_books_in_series
FROM book
GROUP BY book.book_series;