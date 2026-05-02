package com.assignment.bookstore.repository;

import com.assignment.bookstore.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    @Query("SELECT b FROM Book b JOIN b.author a WHERE a.id = :authorId")
    List<Book> findBooksByAuthorId(@Param("authorId") Long authorId);

    @Query("SELECT b.title, b.genre, b.publishedYear, a.name, a.nationality "
         + "FROM Book b INNER JOIN b.author a")
    List<Object[]> findAllBooksWithAuthorDetails();

    Optional<Book> findByIsbn(String isbn);
}
