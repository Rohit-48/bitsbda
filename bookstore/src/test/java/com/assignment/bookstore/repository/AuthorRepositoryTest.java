package com.assignment.bookstore.repository;

import com.assignment.bookstore.entity.Author;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    public void testSaveAndFindAuthor() {
        Author author = new Author();
        author.setName("Test Author");
        author.setEmail("test@example.com");
        author.setNationality("Indian");
        author.setBirthYear(1990);

        Author saved = authorRepository.save(author);
        assertNotNull(saved.getId());
        assertEquals("Test Author", saved.getName());
    }

    @Test
    public void testFindByEmail() {
        Author author = new Author();
        author.setName("Find Me");
        author.setEmail("findme@example.com");
        authorRepository.save(author);

        Optional<Author> found = authorRepository.findByEmail("findme@example.com");
        assertTrue(found.isPresent());
        assertEquals("Find Me", found.get().getName());
    }

    @Test
    public void testFindByNationality() {
        Author a = new Author();
        a.setName("Desi Writer");
        a.setEmail("desi@example.com");
        a.setNationality("Indian");
        authorRepository.save(a);

        List<Author> result = authorRepository.findByNationality("Indian");
        assertFalse(result.isEmpty());
    }
}
