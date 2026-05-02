package com.assignment.bookstore.repository;

import com.assignment.bookstore.entity.Author;
import com.assignment.bookstore.entity.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    public void testSaveBook() {
        Author author = new Author();
        author.setName("Author X");
        author.setEmail("x@example.com");
        author = authorRepository.save(author);

        Book book = new Book();
        book.setTitle("Test Book");
        book.setIsbn("978-0-00-000000-0");
        book.setAuthor(author);
        Book saved = bookRepository.save(book);

        assertNotNull(saved.getId());
        assertEquals("Test Book", saved.getTitle());
    }

    @Test
    public void testFindBooksByAuthorId() {
        Author author = new Author();
        author.setName("Author Y");
        author.setEmail("y@example.com");
        author = authorRepository.save(author);

        Book b1 = new Book();
        b1.setTitle("Book 1");
        b1.setIsbn("111");
        b1.setAuthor(author);

        Book b2 = new Book();
        b2.setTitle("Book 2");
        b2.setIsbn("222");
        b2.setAuthor(author);

        bookRepository.save(b1);
        bookRepository.save(b2);

        List<Book> result = bookRepository.findBooksByAuthorId(author.getId());
        assertEquals(2, result.size());
    }

    @Test
    public void testFindAllBooksWithAuthorDetails() {
        Author author = new Author();
        author.setName("Author Z");
        author.setEmail("z@example.com");
        author.setNationality("Indian");
        author = authorRepository.save(author);

        Book book = new Book();
        book.setTitle("Inner Join Book");
        book.setGenre("Test Genre");
        book.setPublishedYear(2024);
        book.setIsbn("333");
        book.setAuthor(author);
        bookRepository.save(book);

        List<Object[]> results = bookRepository.findAllBooksWithAuthorDetails();
        assertFalse(results.isEmpty());
        boolean found = results.stream()
            .anyMatch(row -> "Inner Join Book".equals(row[0]) && "Author Z".equals(row[3]));
        assertTrue(found, "Expected to find 'Inner Join Book' by 'Author Z' in inner join results");
    }
}
