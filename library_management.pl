
:- dynamic book/3.

% Initial Books
book(prolog_basics, john, available).
book(artificial_intelligence, peter, available).
book(data_structures, david, borrowed).

% Start
start :-
    nl,
    write('==== LIBRARY MANAGEMENT SYSTEM ===='),
    nl,
    menu.

% Menu
menu :-
    write('1. Add new book'), nl,
    write('2. Update book status'), nl,
    write('3. Remove book'), nl,
    write('4. Show all books'), nl,
    write('5. Search book'), nl,
    write('6. Exit'), nl,
    write('Enter your choice(1-6): '),
    read(Choice),
    handle_choice(Choice).

% Add New Book
handle_choice(1) :-
    write('Enter book title: '),
    read(Title),
    write('Enter author name: '),
    read(Author),
    write('Enter book status: '),
    read(Status),
    (
        book(Title, _, _) ->
        write('Book already exists!'), nl
    ;
        (
            (Status = available ; Status = borrowed) ->
            assertz(book(Title, Author, Status)),
            write('Book added successfully.'), nl
        ;
            write('Invalid status!'), nl
        )
    ),
    menu.

% Update Book Status
handle_choice(2) :-
    write('Enter book title: '),
    read(Title),
    (
        book(Title, Author, OldStatus) ->
        write('Enter new status: '),
        read(NewStatus),
        (
            (NewStatus = available ; NewStatus = borrowed) ->
            retract(book(Title, Author, OldStatus)),
            assertz(book(Title, Author, NewStatus)),
            write('Book status updated successfully.'), nl
        ;
            write('Invalid status!'), nl
        )
    ;
        write('Book not found!'), nl
    ),
    menu.

% Remove Book
handle_choice(3) :-
    write('Enter book title: '),
    read(Title),
    (
        retract(book(Title, _, _)) ->
        write('Book removed successfully.'), nl
    ;
        write('Book not found!'), nl
    ),
    menu.

% Show All Books
handle_choice(4) :-
    nl,
    write('Library Book Records:'), nl,
    (
        book(_, _, _) ->
        forall(
            book(Title, Author, Status),
            (
                write('Title: '), write(Title),
                write(' Author: '), write(Author),
                write(' Status: '), write(Status), nl
            )
        )
    ;
        write('No books available!'), nl
    ),
    menu.

% Search Book
handle_choice(5) :-
    write('Enter book title: '),
    read(Title),
    (
        book(Title, Author, Status) ->
        write('Book found!'), nl,
        write('Title: '), write(Title), nl,
        write('Author: '), write(Author), nl,
        write('Status: '), write(Status), nl
    ;
        write('Book not found!'), nl
    ),
    menu.

% Exit
handle_choice(6) :-
    write('Thank you for using the library management system!'),
    nl.

% Invalid Choice
handle_choice(_) :-
    write('Invalid option!'), nl,
    menu.
