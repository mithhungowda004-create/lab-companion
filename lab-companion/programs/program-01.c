#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define TITLE_SIZE 100
#define AUTHOR_SIZE 100
struct Book
{
    int Book_ID;
    char Title[TITLE_SIZE];
    char Author[AUTHOR_SIZE];
    float Price;
    char Availability_Status[20];
};
struct Book *create(int n);
void display(struct Book *books, int n);
void search(struct Book *books, int n);
void issueBook(struct Book *books, int n);
void returnBook(struct Book *books, int n);
int main()
{
    struct Book *books = NULL;
    int n;
    int choice;
    printf("============================================\n");
    printf("       LIBRARY BOOK MANAGEMENT SYSTEM\n");
    printf("============================================\n"); 
    printf("Enter the number of books: ");
    scanf("%d", &n);

    if (n <= 0)
    {
        printf("Invalid number of books!\n");
        return 0;
    }
    books = create(n);
    do
    {
        printf("\n============================================\n");
        printf("                 MENU\n");
        printf("============================================\n");
        printf("1. Display Available Books\n");
        printf("2. Search Book\n");
        printf("3. Issue Book\n");
        printf("4. Return Book\n");
        printf("5. Exit\n");
        printf("============================================\n");
        printf("Enter your choice: ");
        scanf("%d", &choice);
        switch (choice)
        {
            case 1:
                display(books, n);
                break;

            case 2:
                search(books, n);
                break;

            case 3:
               issueBook(books, n);
                break;
            case 4:
                returnBook(books, n);
                break;
            case 5:
                printf("\nExiting program...\n");
                break;
            default:
                printf("\nInvalid choice! Please try again.\n");
        }
    } while (choice != 5);
    free(books);
    return 0;
}
struct Book *create(int n)
{
    struct Book *books;
    books = (struct Book *)malloc(n * sizeof(struct Book));
    if (books == NULL)
    {
        printf("Memory allocation failed!\n");
        exit(1);
    }
    printf("\nEnter details of %d books:\n", n);
    for (int i = 0; i < n; i++)
    {
        printf("\n---------- Book %d ----------\n", i + 1);
        printf("Enter Book ID: ");
        scanf("%d", &books[i].Book_ID);
        getchar();
        printf("Enter Title: ");
        fgets(books[i].Title, TITLE_SIZE, stdin);
       books[i].Title[strcspn(books[i].Title, "\n")] = '\0';
        printf("Enter Author: ");
        fgets(books[i].Author, AUTHOR_SIZE, stdin);
        books[i].Author[strcspn(books[i].Author, "\n")] = '\0';
        printf("Enter Price: ");
        scanf("%f", &books[i].Price);
        printf("Enter Availability Status (Available/Issued): ");
        scanf("%19s", books[i].Availability_Status);
    }
    return books;
}
void display(struct Book *books, int n)
{
    int found = 0;
    for (int i = 0; i < n; i++)
    {
        if (strcmp(books[i].Availability_Status, "Available") == 0 ||
            strcmp(books[i].Availability_Status, "available") == 0)
        {
            printf("\nBook ID       : %d\n", books[i].Book_ID);
            printf("Title         : %s\n", books[i].Title);
            printf("Author        : %s\n", books[i].Author);
            printf("Price         : %.2f\n", books[i].Price);
            printf("Status        : %s\n", books[i].Availability_Status);
            found = 1;
        }
    }
    if (!found)
    {
        printf("No books are currently available.\n");
    }
    printf("============================================================\n");
}
void search(struct Book *books, int n)
{
    int id;
    int found = 0;
    printf("\nEnter Book ID to search: ");
    scanf("%d", &id);
    for (int i = 0; i < n; i++)
    {
        if (books[i].Book_ID == id)
        {
            printf("\n------------- Book Found -------------\n");
            printf("Book ID       : %d\n", books[i].Book_ID);
            printf("Title         : %s\n", books[i].Title);
            printf("Author        : %s\n", books[i].Author);
            printf("Price         : %.2f\n", books[i].Price);
            printf("Status        : %s\n", books[i].Availability_Status);
            printf("--------------------------------------\n");

            found = 1;
            break;
        }
    }
    if (!found)
    {
        printf("\nBook with ID %d not found.\n", id);
    }
}
void issueBook(struct Book *books, int n)
{
    int id;
    int found = 0;
    printf("\nEnter Book ID to issue: ");
    scanf("%d", &id);
    for (int i = 0; i < n; i++)
    {
        if (books[i].Book_ID == id)
        {
            found = 1;
            if (strcmp(books[i].Availability_Status, "Available") == 0 ||
                strcmp(books[i].Availability_Status, "available") == 0)
            {
                strcpy(books[i].Availability_Status, "Issued");
                printf("\nBook issued successfully!\n");
                printf("Book ID : %d\n", books[i].Book_ID);
                printf("Title   : %s\n", books[i].Title);
            }
            else
            {
                printf("\nSorry! The book is already issued.\n");
            }
            break;
        }
    }
    if (!found)
    {
        printf("\nBook with ID %d not found.\n", id);
    }
}
void returnBook(struct Book *books, int n)
{
    int id;
    int found = 0;
    printf("\nEnter Book ID to return: ");
    scanf("%d", &id);
    for (int i = 0; i < n; i++)
    {
        if (books[i].Book_ID == id)
        {
            found = 1;
            if (strcmp(books[i].Availability_Status, "Issued") == 0 ||
                strcmp(books[i].Availability_Status, "issued") == 0)
            {
                strcpy(books[i].Availability_Status, "Available");
                printf("\nBook returned successfully!\n");
                printf("Book ID : %d\n", books[i].Book_ID);
                printf("Title   : %s\n", books[i].Title);
            }
            else
            {
                printf("\nThis book is already available in the library.\n");
            }
            break;
        }
    }
    if (!found)
    {
        printf("\nBook with ID %d not found.\n", id);
    }
}
