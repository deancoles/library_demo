CREATE TABLE book (
    book_id             INT PRIMARY KEY AUTO_INCREMENT,
    book_title          VARCHAR(150) NOT NULL,
    book_author         VARCHAR(100) NOT NULL,
    book_series         VARCHAR(50),
    book_year_published INT,
	    CONSTRAINT uq_book UNIQUE (book_title, book_author)
);

CREATE TABLE patron (
    patron_id         INT PRIMARY KEY AUTO_INCREMENT,
    patron_first_name VARCHAR(50) NOT NULL,
    patron_last_name  VARCHAR(50) NOT NULL,
    patron_join_date  DATE NOT NULL
);

CREATE TABLE loan (
    loan_id          INT PRIMARY KEY AUTO_INCREMENT,
    loan_book_id     INT NOT NULL,
    loan_patron_id   INT NOT NULL,
    loan_date        DATE NOT NULL,
    loan_due_date    DATE NOT NULL,
    loan_return_date DATE,
        FOREIGN KEY (loan_book_id) REFERENCES book(book_id),
        FOREIGN KEY (loan_patron_id) REFERENCES patron(patron_id),
        CONSTRAINT chk_due_after_loan CHECK (loan_due_date >= loan_date),
        CONSTRAINT chk_return_after_loan CHECK (loan_return_date IS NULL OR loan_return_date >= loan_date)
);

CREATE INDEX idx_loan_book   ON loan(loan_book_id, loan_return_date);
CREATE INDEX idx_loan_patron ON loan(loan_patron_id, loan_date); 