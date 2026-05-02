package com.assignment.bookstore.service;

import com.assignment.bookstore.entity.Author;
import com.assignment.bookstore.repository.AuthorRepository;
import jakarta.persistence.EntityNotFoundException;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    @Test
    public void testGetAllAuthors() {
        Author a1 = new Author();
        a1.setName("Author A");
        Author a2 = new Author();
        a2.setName("Author B");
        when(authorRepository.findAll()).thenReturn(Arrays.asList(a1, a2));

        List<Author> result = authorService.getAllAuthors();
        assertEquals(2, result.size());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    public void testGetAuthorById_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(EntityNotFoundException.class, () -> authorService.getAuthorById(99L));
    }

    @Test
    public void testSaveAuthor() {
        Author author = new Author();
        author.setName("New Author");
        when(authorRepository.save(author)).thenReturn(author);

        Author saved = authorService.saveAuthor(author);
        assertNotNull(saved);
        verify(authorRepository).save(author);
    }
}
