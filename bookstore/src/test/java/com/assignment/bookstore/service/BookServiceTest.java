package com.assignment.bookstore.service;

import com.assignment.bookstore.entity.Book;
import com.assignment.bookstore.repository.AuthorRepository;
import com.assignment.bookstore.repository.BookRepository;
import jakarta.persistence.EntityNotFoundException;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    public void testGetAllBooks() {
        Book b1 = new Book();
        b1.setTitle("Book A");
        Book b2 = new Book();
        b2.setTitle("Book B");
        when(bookRepository.findAll()).thenReturn(Arrays.asList(b1, b2));

        List<Book> result = bookService.getAllBooks();
        assertEquals(2, result.size());
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    public void testGetBookById_NotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(EntityNotFoundException.class, () -> bookService.getBookById(99L));
    }

    @Test
    public void testSaveBook() {
        Book book = new Book();
        book.setTitle("New Book");
        when(bookRepository.save(book)).thenReturn(book);

        Book saved = bookService.saveBook(book);
        assertNotNull(saved);
        verify(bookRepository).save(book);
    }

    @Test
    public void testGetBooksWithAuthorDetails() {
        Object[] row = {"Title", "Genre", 2024, "Author", "Indian"};
        List<Object[]> mockResult = new ArrayList<>();
        mockResult.add(row);
        when(bookRepository.findAllBooksWithAuthorDetails()).thenReturn(mockResult);

        List<Object[]> result = bookService.getBooksWithAuthorDetails();
        assertEquals(1, result.size());
        assertEquals("Title", result.get(0)[0]);
    }
}
