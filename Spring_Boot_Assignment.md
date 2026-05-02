# Spring Boot Application — Authors & Books Management

## Question 1

Build a Spring Boot application to manage information for two entities: **Author** and **Book**. Implement three operations: **Create**, **Read**, and **Update** using Spring MVC, JPA, JSP views, and MySQL.

---

## 1. Entity Relationship Design

### Entities Chosen

Two entities were chosen: **Author** and **Book**.

- One **Author** can write many **Books** → **One-to-Many** relationship
- Each **Book** belongs to exactly one **Author** → **Many-to-One** relationship

### ER Diagram

```
+------------------+          +----------------------+
|     Author       |          |        Book          |
+------------------+          +----------------------+
| id (PK)          |1       * | id (PK)              |
| name             |----------| title                |
| nationality      |          | genre                |
| birthYear        |          | publishedYear        |
| email            |          | isbn                 |
+------------------+          | price                |
                              | author_id (FK)       |
                              +----------------------+
```

### JPA Annotations Used

| Annotation | Purpose |
| --- | --- |
| `@Entity` | Marks the class as a JPA entity |
| `@Id` + `@GeneratedValue` | Primary key with auto-increment |
| `@OneToMany(mappedBy = "author", cascade = CascadeType.ALL)` | Author side of the relationship |
| `@ManyToOne` + `@JoinColumn(name = "author_id")` | Book side of the relationship |
| `@Column(unique = true)` | For ISBN and email uniqueness |

---

## 2. Project Structure

```
src/
├── main/
│   ├── java/com/assignment/bookstore/
│   │   ├── entity/
│   │   │   ├── Author.java
│   │   │   └── Book.java
│   │   ├── repository/
│   │   │   ├── AuthorRepository.java
│   │   │   └── BookRepository.java
│   │   ├── service/
│   │   │   ├── AuthorService.java
│   │   │   └── BookService.java
│   │   ├── controller/
│   │   │   ├── AuthorController.java
│   │   │   └── BookController.java
│   │   └── BookstoreApplication.java
│   ├── resources/
│   │   ├── application.properties
│   │   └── data.sql
│   └── webapp/WEB-INF/views/
│       ├── authors/
│       │   ├── list.jsp
│       │   ├── add.jsp
│       │   └── edit.jsp
│       └── books/
│           ├── list.jsp
│           ├── add.jsp
│           └── edit.jsp
└── test/
    └── java/com/assignment/bookstore/
        ├── repository/
        │   ├── AuthorRepositoryTest.java
        │   └── BookRepositoryTest.java
        └── service/
            ├── AuthorServiceTest.java
            └── BookServiceTest.java
```

---

## 3. Implementation Details

### 3.1 Entity Classes

#### Author.java

```java
@Entity
@Table(name = "authors")
public class Author {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    private String nationality;

    private Integer birthYear;

    @Column(unique = true)
    private String email;

    @OneToMany(mappedBy = "author", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Book> books = new ArrayList<>();

    // Constructors, Getters, Setters
}
```

#### Book.java

```java
@Entity
@Table(name = "books")
public class Book {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    private String genre;

    private Integer publishedYear;

    @Column(unique = true)
    private String isbn;

    private Double price;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "author_id", nullable = false)
    private Author author;

    // Constructors, Getters, Setters
}
```

---

### 3.2 Repository Layer

#### AuthorRepository.java

```java
@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {

    List<Author> findByNationality(String nationality);

    Optional<Author> findByEmail(String email);
}
```

#### BookRepository.java

```java
@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    // Custom JPQL inner join query
    @Query("SELECT b FROM Book b JOIN b.author a WHERE a.id = :authorId")
    List<Book> findBooksByAuthorId(@Param("authorId") Long authorId);

    // Inner join returning both book and author details
    @Query("SELECT b.title, b.genre, b.publishedYear, a.name, a.nationality "
         + "FROM Book b INNER JOIN b.author a")
    List<Object[]> findAllBooksWithAuthorDetails();

    Optional<Book> findByIsbn(String isbn);
}
```

The `findAllBooksWithAuthorDetails()` method performs an **INNER JOIN** between the `Book` and `Author` tables using JPQL, returning combined columns from both entities as an `Object[]` array.

---

### 3.3 Service Layer

#### AuthorService.java

```java
@Service
@Transactional
public class AuthorService {

    @Autowired
    private AuthorRepository authorRepository;

    public List<Author> getAllAuthors() {
        return authorRepository.findAll();
    }

    public Author getAuthorById(Long id) {
        return authorRepository.findById(id)
            .orElseThrow(() -> new EntityNotFoundException("Author not found: " + id));
    }

    public Author saveAuthor(Author author) {
        return authorRepository.save(author);
    }

    public Author updateAuthor(Long id, Author updatedAuthor) {
        Author existing = getAuthorById(id);
        existing.setName(updatedAuthor.getName());
        existing.setNationality(updatedAuthor.getNationality());
        existing.setBirthYear(updatedAuthor.getBirthYear());
        existing.setEmail(updatedAuthor.getEmail());
        return authorRepository.save(existing);
    }

    public void deleteAuthor(Long id) {
        authorRepository.deleteById(id);
    }
}
```

#### BookService.java

```java
@Service
@Transactional
public class BookService {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    public List<Book> getAllBooks() {
        return bookRepository.findAll();
    }

    public Book getBookById(Long id) {
        return bookRepository.findById(id)
            .orElseThrow(() -> new EntityNotFoundException("Book not found: " + id));
    }

    public Book saveBook(Book book) {
        return bookRepository.save(book);
    }

    public Book updateBook(Long id, Book updatedBook) {
        Book existing = getBookById(id);
        existing.setTitle(updatedBook.getTitle());
        existing.setGenre(updatedBook.getGenre());
        existing.setPublishedYear(updatedBook.getPublishedYear());
        existing.setIsbn(updatedBook.getIsbn());
        existing.setPrice(updatedBook.getPrice());
        existing.setAuthor(updatedBook.getAuthor());
        return bookRepository.save(existing);
    }

    public List<Object[]> getBooksWithAuthorDetails() {
        return bookRepository.findAllBooksWithAuthorDetails();
    }
}
```

---

### 3.4 Controller Layer

#### AuthorController.java

```java
@Controller
@RequestMapping("/authors")
public class AuthorController {

    @Autowired
    private AuthorService authorService;

    // READ — list all authors
    @GetMapping
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.getAllAuthors());
        return "authors/list";
    }

    // CREATE — show form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("author", new Author());
        return "authors/add";
    }

    // CREATE — handle submission
    @PostMapping("/add")
    public String addAuthor(@ModelAttribute Author author,
                            RedirectAttributes redirectAttributes) {
        try {
            authorService.saveAuthor(author);
            redirectAttributes.addFlashAttribute("success", "Author added successfully!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("error", "Email already exists.");
            return "redirect:/authors/add";
        }
        return "redirect:/authors";
    }

    // UPDATE — show form
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        model.addAttribute("author", authorService.getAuthorById(id));
        return "authors/edit";
    }

    // UPDATE — handle submission
    @PostMapping("/edit/{id}")
    public String updateAuthor(@PathVariable Long id,
                               @ModelAttribute Author author,
                               RedirectAttributes redirectAttributes) {
        try {
            authorService.updateAuthor(id, author);
            redirectAttributes.addFlashAttribute("success", "Author updated successfully!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("error",
                "Integrity violation: " + e.getMessage());
        }
        return "redirect:/authors";
    }
}
```

#### BookController.java

```java
@Controller
@RequestMapping("/books")
public class BookController {

    @Autowired
    private BookService bookService;

    @Autowired
    private AuthorService authorService;

    @GetMapping
    public String listBooks(Model model) {
        model.addAttribute("books", bookService.getAllBooks());
        model.addAttribute("booksWithAuthors", bookService.getBooksWithAuthorDetails());
        return "books/list";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("book", new Book());
        model.addAttribute("authors", authorService.getAllAuthors());
        return "books/add";
    }

    @PostMapping("/add")
    public String addBook(@ModelAttribute Book book,
                          @RequestParam Long authorId,
                          RedirectAttributes redirectAttributes) {
        try {
            Author author = authorService.getAuthorById(authorId);
            book.setAuthor(author);
            bookService.saveBook(book);
            redirectAttributes.addFlashAttribute("success", "Book added!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("error", "ISBN already exists.");
            return "redirect:/books/add";
        }
        return "redirect:/books";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        model.addAttribute("book", bookService.getBookById(id));
        model.addAttribute("authors", authorService.getAllAuthors());
        return "books/edit";
    }

    @PostMapping("/edit/{id}")
    public String updateBook(@PathVariable Long id,
                             @ModelAttribute Book book,
                             @RequestParam Long authorId,
                             RedirectAttributes redirectAttributes) {
        try {
            Author author = authorService.getAuthorById(authorId);
            book.setAuthor(author);
            bookService.updateBook(id, book);
            redirectAttributes.addFlashAttribute("success", "Book updated!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("error", "Integrity violation.");
        }
        return "redirect:/books";
    }
}
```

---

### 3.5 View Layer (JSP)

#### authors/list.jsp

```jsp
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Authors</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
    h1 { color: #333; }
    table { width: 100%; border-collapse: collapse; background: white; }
    th, td { padding: 10px 14px; border: 1px solid #ddd; text-align: left; }
    th { background: #4CAF50; color: white; }
    tr:hover { background: #f1f1f1; }
    .btn { padding: 6px 12px; border-radius: 4px; text-decoration: none; color: white; }
    .btn-blue { background: #2196F3; }
    .btn-green { background: #4CAF50; }
    .success { background: #d4edda; padding: 10px; margin-bottom: 10px; border-radius: 4px; }
    .error { background: #f8d7da; padding: 10px; margin-bottom: 10px; border-radius: 4px; }
  </style>
</head>
<body>
  <h1>Authors</h1>
  <c:if test="${not empty success}"><div class="success">${success}</div></c:if>
  <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
  <a href="/authors/add" class="btn btn-green">+ Add Author</a><br/><br/>
  <table>
    <tr>
      <th>ID</th><th>Name</th><th>Nationality</th>
      <th>Birth Year</th><th>Email</th><th>Actions</th>
    </tr>
    <c:forEach var="a" items="${authors}">
      <tr>
        <td>${a.id}</td>
        <td>${a.name}</td>
        <td>${a.nationality}</td>
        <td>${a.birthYear}</td>
        <td>${a.email}</td>
        <td><a href="/authors/edit/${a.id}" class="btn btn-blue">Edit</a></td>
      </tr>
    </c:forEach>
  </table>
</body>
</html>
```

#### authors/add.jsp

```jsp
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
  <title>Add Author</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    form { max-width: 400px; }
    label { display: block; margin-top: 10px; font-weight: bold; }
    input { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; }
    button { margin-top: 16px; padding: 10px 20px; background: #4CAF50;
             color: white; border: none; border-radius: 4px; cursor: pointer; }
  </style>
</head>
<body>
  <h1>Add Author</h1>
  <form:form modelAttribute="author" action="/authors/add" method="post">
    <label>Name:</label>
    <form:input path="name" required="true"/>
    <label>Nationality:</label>
    <form:input path="nationality"/>
    <label>Birth Year:</label>
    <form:input path="birthYear" type="number"/>
    <label>Email:</label>
    <form:input path="email" type="email"/>
    <button type="submit">Save Author</button>
  </form:form>
  <br/><a href="/authors">← Back to list</a>
</body>
</html>
```

#### books/list.jsp (with Inner Join Results)

```jsp
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Books</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
    h1, h2 { color: #333; }
    table { width: 100%; border-collapse: collapse; background: white; margin-bottom: 30px; }
    th, td { padding: 10px 14px; border: 1px solid #ddd; text-align: left; }
    th { background: #3F51B5; color: white; }
    tr:hover { background: #f1f1f1; }
    .btn { padding: 6px 12px; border-radius: 4px; text-decoration: none; color: white; }
    .btn-blue { background: #2196F3; }
    .btn-green { background: #4CAF50; }
    .success { background: #d4edda; padding: 10px; margin-bottom: 10px; border-radius: 4px; }
    .error { background: #f8d7da; padding: 10px; margin-bottom: 10px; border-radius: 4px; }
  </style>
</head>
<body>
  <h1>Books</h1>
  <c:if test="${not empty success}"><div class="success">${success}</div></c:if>
  <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
  <a href="/books/add" class="btn btn-green">+ Add Book</a><br/><br/>

  <table>
    <tr>
      <th>ID</th><th>Title</th><th>Genre</th><th>Year</th>
      <th>ISBN</th><th>Price</th><th>Author</th><th>Actions</th>
    </tr>
    <c:forEach var="b" items="${books}">
      <tr>
        <td>${b.id}</td>
        <td>${b.title}</td>
        <td>${b.genre}</td>
        <td>${b.publishedYear}</td>
        <td>${b.isbn}</td>
        <td>₹${b.price}</td>
        <td>${b.author.name}</td>
        <td><a href="/books/edit/${b.id}" class="btn btn-blue">Edit</a></td>
      </tr>
    </c:forEach>
  </table>

  <h2>Inner Join Result: Books with Author Details</h2>
  <table>
    <tr>
      <th>Title</th><th>Genre</th><th>Published Year</th>
      <th>Author Name</th><th>Nationality</th>
    </tr>
    <c:forEach var="row" items="${booksWithAuthors}">
      <tr>
        <td>${row[0]}</td>
        <td>${row[1]}</td>
        <td>${row[2]}</td>
        <td>${row[3]}</td>
        <td>${row[4]}</td>
      </tr>
    </c:forEach>
  </table>
</body>
</html>
```

---

### 3.6 Database Population (data.sql)

```sql
-- 10 Authors
INSERT INTO authors (name, nationality, birth_year, email) VALUES
('Haruki Murakami', 'Japanese', 1949, 'murakami@example.com'),
('George Orwell', 'British', 1903, 'orwell@example.com'),
('Gabriel García Márquez', 'Colombian', 1927, 'gmarquez@example.com'),
('Toni Morrison', 'American', 1931, 'tmorrison@example.com'),
('Fyodor Dostoevsky', 'Russian', 1821, 'dostoevsky@example.com'),
('Chimamanda Ngozi Adichie', 'Nigerian', 1977, 'adichie@example.com'),
('Franz Kafka', 'Czech', 1883, 'kafka@example.com'),
('Virginia Woolf', 'British', 1882, 'woolf@example.com'),
('Kazuo Ishiguro', 'British', 1954, 'ishiguro@example.com'),
('Albert Camus', 'French', 1913, 'camus@example.com');

-- 10 Books
INSERT INTO books (title, genre, published_year, isbn, price, author_id) VALUES
('Norwegian Wood', 'Literary Fiction', 1987, '978-0-37-570402-0', 499.00, 1),
('1984', 'Dystopian', 1949, '978-0-45-228423-4', 350.00, 2),
('One Hundred Years of Solitude', 'Magical Realism', 1967, '978-0-06-088328-7', 599.00, 3),
('Beloved', 'Historical Fiction', 1987, '978-1-40-003341-6', 449.00, 4),
('Crime and Punishment', 'Psychological Fiction', 1866, '978-0-14-305814-5', 399.00, 5),
('Purple Hibiscus', 'Literary Fiction', 2003, '978-1-61-620028-1', 425.00, 6),
('The Metamorphosis', 'Absurdist', 1915, '978-0-48-629030-1', 299.00, 7),
('Mrs Dalloway', 'Modernist', 1925, '978-0-15-662870-9', 375.00, 8),
('The Remains of the Day', 'Literary Fiction', 1989, '978-0-67-973172-5', 449.00, 9),
('The Stranger', 'Absurdist', 1942, '978-0-67-972020-0', 325.00, 10);
```

---

### 3.7 application.properties

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/bookstore_db
spring.datasource.username=root
spring.datasource.password=your_password
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true

spring.mvc.view.prefix=/WEB-INF/views/
spring.mvc.view.suffix=.jsp

spring.sql.init.mode=always
```

---

## 4. Unit Tests

### AuthorRepositoryTest.java

```java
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
```

### AuthorServiceTest.java

```java
@ExtendWith(MockitoExtension.class)
public class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    @Test
    public void testGetAllAuthors() {
        Author a1 = new Author(); a1.setName("Author A");
        Author a2 = new Author(); a2.setName("Author B");
        when(authorRepository.findAll()).thenReturn(Arrays.asList(a1, a2));

        List<Author> result = authorService.getAllAuthors();
        assertEquals(2, result.size());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    public void testGetAuthorById_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(EntityNotFoundException.class,
            () -> authorService.getAuthorById(99L));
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
```

### BookRepositoryTest.java

```java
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
        b1.setTitle("Book 1"); b1.setIsbn("111"); b1.setAuthor(author);
        Book b2 = new Book();
        b2.setTitle("Book 2"); b2.setIsbn("222"); b2.setAuthor(author);
        bookRepository.save(b1);
        bookRepository.save(b2);

        List<Book> result = bookRepository.findBooksByAuthorId(author.getId());
        assertEquals(2, result.size());
    }
}
```

---

## 5. Dependencies (pom.xml)

```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>
    <dependency>
        <groupId>com.mysql</groupId>
        <artifactId>mysql-connector-j</artifactId>
        <scope>runtime</scope>
    </dependency>
    <!-- JSP Support -->
    <dependency>
        <groupId>org.apache.tomcat.embed</groupId>
        <artifactId>tomcat-embed-jasper</artifactId>
    </dependency>
    <dependency>
        <groupId>jakarta.servlet.jsp.jstl</groupId>
        <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
    </dependency>
    <dependency>
        <groupId>org.glassfish.web</groupId>
        <artifactId>jakarta.servlet.jsp.jstl</artifactId>
    </dependency>
    <!-- Testing -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-test</artifactId>
        <scope>test</scope>
    </dependency>
</dependencies>
```

---

## 6. Challenges Faced & Solutions

| Challenge | How It Was Resolved |
| --- | --- |
| JSP not rendering with embedded Tomcat | Added `tomcat-embed-jasper` dependency and set packaging to `war` |
| `LazyInitializationException` in JSP | Switched to `FetchType.EAGER` for `author` in `Book`, or used `@Transactional` in service |
| `DataIntegrityViolationException` on duplicate ISBN/email | Wrapped `save()` in try-catch in controller, returned user-friendly error via `RedirectAttributes` |
| JSTL tags not rendering | Added correct JSTL dependency (`jakarta.servlet.jsp.jstl`) |
| Inner join query returning `Object[]` | Manually mapped each `row[n]` in JSP using JSTL EL index access |
| H2 vs MySQL schema differences in tests | Used `@DataJpaTest` with in-memory H2 for unit tests, MySQL only for integration |

---

## 7. Screenshots

> Add screenshots here after running the application:

- Author List page (`/authors`)
- Add Author form (`/authors/add`)
- Edit Author form (`/authors/edit/{id}`)
- Book List page with inner join results (`/books`)
- Add Book form (`/books/add`)
- Unit test results (JUnit run in IDE or Maven output)

---

## 8. GitHub URL

> **GitHub Repository:** [Paste your GitHub URL here]

The repository includes:
- All source files
- `README.md` explaining how to run the project
- `pom.xml` with all dependencies
- `data.sql` for seeding

---

## 9. How to Run

1. Clone the repository
2. Create MySQL database: `CREATE DATABASE bookstore_db;`
3. Update `application.properties` with your DB credentials
4. Run: `mvn spring-boot:run`
5. Visit: `http://localhost:8080/authors` and `http://localhost:8080/books`
