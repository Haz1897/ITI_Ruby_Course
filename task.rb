class Book
  attr_accessor :title, :author, :isbn, :count
  def initialize(title,author,isbn,count=1)
    @title=title
    @author=author
    @isbn=isbn
    @count=count
  end
end

class BookManager
  def initialize()
    @books=[]
    File.foreach($path) do |line|
      values = line.split($delimeter)
      @books.push(Book.new(values[0],values[1],values[2],values[3].to_i))
    end
  end

  # Print all available books
  def list_all
    @books.each do |book|
      puts "Title: #{book.title}\nAuthor: #{book.author}\nISBN: #{book.isbn}\n"
      puts"----------------------------------"
    end
  end
  def list_partial (books)
    books.each do |book|
      puts "Title: #{book.title}\nAuthor: #{book.author}\nISBN: #{book.isbn}\n"
      puts"----------------------------------"
    end
    if books.length == 0
      puts "No books found"
    end
  end


  # Adds a new book to the list. If a book already exists (same isbn), change its data and increase its count by 1.
  def add(new_book)
    duplicate = @books.find {|book| book.isbn==new_book.isbn}
    if (!duplicate.nil?)
      duplicate.count+=1
      duplicate.title=new_book.title
      duplicate.author=new_book.author
    elsif
      @books.push(new_book)
    end
  end

  # Removes a book from the list
  def remove(isbn)
    deleted= @books.delete_if {|book| book.isbn==isbn}
    if deleted.nil?
      puts "No book with isbn #{isbn} was found"
    else
      puts "Book deleted successfully"
    end
  end

  # Search for books using any of the three search criterias, or use any combination as necessary.
  def search(title: nil,author: nil,isbn: nil)
    # puts title
    # puts author
    # puts isbn
    found=[]
    books=@books

    if(!title.nil?)
      books.each do |book|
        if book.title.downcase.include? title.downcase
          found.push(book);
        end
      end
      books = found;
      found=[];
    end

    if(!author.nil?)
      books.each do |book|
        if book.author.downcase.include? author.downcase 
          found.push(book);
        end
      end
      books = found;
      found=[];
    end

    if(!isbn.nil?)
      books.each do |book|
        if book.isbn==isbn
          found.push(book);
          break # only one book can have the same isbn, break loop immediately if found.
        end
      end
      books = found;
      found=[];
    end

    return books
  end

  def sort
    @books = @books.sort_by {|book| book.isbn}
  end
  # Used to write data inside the @books array into "Books.txt" file
  def save_changes
    
    file = File.new $path,"w"
    @books.each do |book|
      file.puts("#{book.title}#{$delimeter}#{book.author}#{$delimeter}#{book.isbn}#{$delimeter}#{book.count}")
    end
    file.close
  end
  def get_count
    return @books.length
  end
end


# Menu functions
def add_book
  input=""
  book_inputs={}
  puts "Enter book title: "
  while input.empty? do
    input = gets.chomp
    if input.empty?
      puts "Book title cannot be empty"
    end
  end
  book_inputs[:title]=input

  input=""
  puts "Enter book author: "
  while input.empty? do
    input = gets.chomp
    if input.empty?
      puts "Book author cannot be empty"
    end
  end
  book_inputs[:author]=input

  input=""
  puts "Enter book ISBN: "
  while input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/ do
    input = gets.chomp
    if input.empty?
      puts "Book ISBN cannot be empty"
    elsif input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/
      puts "Book ISBN format is incorrect."
    end
  end
  book_inputs[:isbn]=input
  book = Book.new(book_inputs[:title],book_inputs[:author],book_inputs[:isbn])
  $manager.add(book)
end

def remove_book
  input=""
  puts "Enter book isbn: "
  while input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/ do
    input = gets.chomp
    if input.empty?
      puts "Book ISBN cannot be empty"
    elsif input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/
      puts "Book ISBN format is incorrect."
    end
  end
  $manager.remove(input)
end

def search_book
  done=false
  search_inputs={}
  puts "Set search criteria:"
  while !done do
    puts "1) Title"
    puts "2) Author"
    puts "3) ISBN"
    puts "4) Start search"
    valid=false
    while !valid do
      valid=true
      choice = gets.to_i
      case choice
      when 1 
        input=""
        puts "Enter book title: "
        while input.empty? do
          input = gets.chomp
          if input.empty?
            puts "Book title cannot be empty"
          end
        end
        search_inputs[:title]=input

      when 2
        input=""
        puts "Enter book author: "
        while input.empty? do
          input = gets.chomp
          if input.empty?
            puts "Book author cannot be empty"
          end
        end
        search_inputs[:author]=input

      when 3
        input=""
        puts "Enter book ISBN: "
        while input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/ do
          input = gets.chomp
          if input.empty?
            puts "Book ISBN cannot be empty"
          elsif input !~ /^(?:ISBN(?:-1[03])?:?\s+)?(?=[-0-9\s]{10,17}$)(?:97[89][-\s]?)?\d{1,5}[-\s]?\d{1,7}[-\s]?\d{1,7}[-\s]?[\dX]$/
            puts "Book ISBN format is incorrect."
          end
        end
        search_inputs[:isbn]=input
      when 4
        done=true
      else 
        puts "Invalid Choice.\n"; valid=false;
      end
    end
  end
  # puts search_inputs
  books_found=$manager.search(title:search_inputs[:title], author:search_inputs[:author], isbn:search_inputs[:isbn])
  $manager.list_partial books_found
end

$manager = BookManager.new
puts "Found (#{$manager.get_count}) Books"
done=false
while !done do
  puts "Select Option:\n"
  puts "1) Add book"
  puts "2) List all books"
  puts "3) Remove look by ISBN"
  puts "4) Sort books by ISBN"
  puts "5) Search (Title, Author, ISBN)"
  puts "6) Save to file"
  puts "7) Save and exit"
  valid=false
  while !valid do
    valid=true
    choice = gets.to_i
    case choice
    when 1 
      add_book;
    when 2
      $manager.list
    when 3
      remove_book
    when 4
      $manager.sort
    when 5
      search_book
    when 6  
      $manager.save_changes; puts "Saved changes\n"
    when 7  
      $manager.save_changes; done=true;
    else 
      puts "Invalid Choice.\n"; valid=false;
    end
  end
  puts "----------------------------------"

end

BEGIN{
  $path = File.join File.dirname(__FILE__), "Books.txt"
  $delimeter="$&|"
}
END{
  if(!$manager.nil?)
     $manager.save_changes
  end
  puts "Take care!"
}