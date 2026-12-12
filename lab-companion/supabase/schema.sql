-- LAB COMPANION database. Run once in Supabase > SQL Editor.
create table if not exists programs (
  id uuid primary key default gen_random_uuid(),
  program_number int not null unique check (program_number between 1 and 999),
  title text not null,
  language text not null default 'C',
  description text not null default '',
  source_code text not null default '',
  is_reserved boolean not null default false,
  is_published boolean not null default false,
  updated_at timestamptz not null default now()
);
create table if not exists admins (user_id uuid primary key references auth.users(id) on delete cascade);

alter table programs enable row level security;
alter table admins enable row level security;

create policy "public reads published" on programs for select using (is_published);
create policy "admins read own row" on admins for select using (user_id = auth.uid());
create policy "admins manage programs" on programs for all
  using (exists (select 1 from admins a where a.user_id = auth.uid()))
  with check (exists (select 1 from admins a where a.user_id = auth.uid()));

insert into programs (program_number,title,language,description,source_code,is_reserved,is_published) values
(1, $t$Library Book Management System$t$, 'C', $d$Library books stored with dynamic memory: display available books, search, issue and return.$d$, $src$#include <stdio.h>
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
$src$, false, true),
(2, $t$Stack Operations and Palindrome Demo$t$, 'C', $d$Array stack (size 3) with push, pop, display and overflow/underflow demos, plus a number palindrome check.$d$, $src$#include <stdio.h>
#include <stdlib.h>
#define MAX 3
int s[MAX];
int top = -1;
void push(int item);
int pop();
void palindrome();
void display();
int main()
{
    int choice, item;
    while (1)
    {
        printf("\n\n----------- Menu -----------");
        printf("\n1. Push an Element to Stack and Overflow demo");
        printf("\n2. Pop an Element from Stack and Underflow demo");
        printf("\n3. Palindrome demo");
        printf("\n4. Display");
        printf("\n5. Exit");
        printf("\nEnter your choice: ");
        scanf("%d", &choice);
        switch (choice)
        {
            case 1:
                printf("\nEnter an element to be pushed: ");
                scanf("%d", &item);
                push(item);
                break;
            case 2:
                item = pop();
                if (item != -1)
                    printf("\nElement popped is: %d", item);
                break;
            case 3:
                palindrome();
                break;
            case 4:
                display();
                break;
            case 5:
                exit(0);
            default:
                printf("\nPlease enter a valid choice");
        }
    }
    return 0;
}
void push(int item)
{
    if (top == MAX - 1)
    {
        printf("\nStack Overflow!");
    }
    else
    {
        top++;
        s[top] = item;
        printf("\n%d pushed into stack.", item);
    }
}
int pop()
{
    int item;

    if (top == -1)
    {
        printf("\nStack Underflow!");
        return -1;
    }
    else
    {
        item = s[top];
        top--;
        return item;
    }
}
void display()
{
    int i;
    if (top == -1)
    {
        printf("\nStack is empty!");
    }
    else
    {
        printf("\nStack elements are:");
        for (i = top; i >= 0; i--)
        {
            printf("\n%d", s[i]);
        }
    }
}
void palindrome()
{
    int num, temp, digit;
    int reverse = 0;

    printf("\nEnter a number: ");
    scanf("%d", &num);
    temp = num;
    while (temp != 0)
    {
        digit = temp % 10;
        reverse = reverse * 10 + digit;
        temp = temp / 10;
    }
    if (num == reverse)
        printf("\n%d is a palindrome.", num);
    else
        printf("\n%d is not a palindrome.", num);
}
$src$, false, true),
(3, $t$Queue Operations (Print Job Management)$t$, 'C', $d$Array queue (size 5) for print jobs: add, process, display pending, count waiting, and overflow/underflow demo.$d$, $src$#include <stdio.h>
int q[5], front = -1, rear = -1;
void add()
{
    int job;
    if (rear == 5 - 1) {
        printf("Queue Overflow!\n");
        return;
    }
    printf("Enter Print Job ID: ");
    scanf("%d", &job);
    if (front == -1)
        front = 0;
        rear ++;
        q[rear] = job;
    printf("Job added successfully.\n");
}
void process()
{
    if (front == -1) {
        printf("Queue Underflow!\n");
        return;
    }
front++;   
 printf("Processing Job: %d\n", q[front]);
    if (front > rear)
        front = rear = -1;
}
void display()
{
    int i;
    if (front == -1) {
        printf("Queue is Empty!\n");
        return;
    }
    printf("Pending Jobs: ");
    for (i = front; i <= rear; i++)
        printf("%d ", q[i]);
    printf("\n");
}
int main()
{
    int ch, i;
    while(1) {
        printf("\n1. Add a Print Job\n");
        printf("2. Process a Print Job\n");
        printf("3. Display All Pending Print Jobs\n");
        printf("4. Display Number of Waiting Print Jobs\n");
        printf("5. Demonstrate Overflow and Underflow\n");
        printf("6. Exit\n");
        printf("Enter choice: ");
        scanf("%d", &ch);
        switch (ch) {
            case 1:
                add();
                break;
            case 2:
                process();
                break;
            case 3:
                display();
                break;
            case 4:
                printf("Waiting Jobs: %d\n",
                       (front == -1) ? 0 : rear - front + 1);
                break;
            case 5:
                if (rear == 5 - 1)
                    printf("Queue Overflow!\n");
                else
                    printf("Queue is not full.\n");
                if (front == -1)
                    printf("Queue Underflow: Empty!\n");
                else
                    printf("Queue is not empty.\n");
                break;
            case 6:
                printf("Exiting...\n");
                break;
            default:
                printf("Invalid Choice!\n");
        }
    };
    return 0;
}
$src$, false, true),
(4, $t$Student Database Using Singly Linked List$t$, 'C', $d$Student records (USN, name, branch, semester, phone) in a singly linked list: create, insert, delete at either end, display, search.$d$, $src$#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct node {
    char usn[20], name[30], branch[20], phone[15];
    int sem;
    struct node *link;
};
typedef struct node *NODE;
NODE first = NULL;

NODE create() {
    NODE t = malloc(sizeof(struct node));
    if (!t) {
        printf("Memory allocation failed!\n");
        exit(1);
    }

    printf("Enter USN: ");
    scanf("%19s", t->usn);
    printf("Enter Name: ");
    scanf("%29s", t->name);
    printf("Enter Branch: ");
    scanf("%19s", t->branch);
    printf("Enter Semester (number only): ");
    if (scanf("%d", &t->sem) != 1) {
        printf("Invalid semester! Enter a number like 3.\n");
        free(t);
        exit(1);
    }
    printf("Enter Phone: ");
    scanf("%14s", t->phone);

    t->link = NULL;
    return t;
}

void insert(int end) {
    NODE t = create(), p = first;

    if (!end || !first) {
        t->link = first;
        first = t;
    } else {
        while (p->link) p = p->link;
        p->link = t;
    }
}

void delete(int end) {
    NODE p = first, prev = NULL;

    if (!first) {
        printf("List is empty!\n");
        return;
    }

    if (!end || !first->link)
        first = first->link;
    else {
        while (p->link) {
            prev = p;
            p = p->link;
        }
        prev->link = NULL;
    }

    printf("Deleted USN: %s\n", p->usn);
    free(p);
}

void display() {
    NODE p = first;
    int count = 0;

    if (!p) {
        printf("List is empty!\n");
        return;
    }

    printf("\nUSN\tName\tBranch\tSem\tPhone\n");
    while (p) {
        printf("%s\t%s\t%s\t%d\t%s\n",
               p->usn, p->name, p->branch, p->sem, p->phone);
        count++;
        p = p->link;
    }
    printf("Total nodes = %d\n", count);
}

void search() {
    NODE p = first;
    char usn[20];

    printf("Enter USN to search: ");
    scanf("%19s", usn);

    while (p) {
        if (strcmp(p->usn, usn) == 0) {
            printf("Found: %s %s %s %d %s\n",
                   p->usn, p->name, p->branch, p->sem, p->phone);
            return;
        }
        p = p->link;
    }
    printf("Student not found!\n");
}

int main() {
    int ch, n, i;

    while (1) {
        printf("\n1.Create  2.Display  3.Insert Front"
               "\n4.Insert End  5.Delete Front"
               "\n6.Delete End  7.Search  8.Exit"
               "\nEnter choice: ");

        if (scanf("%d", &ch) != 1) {
            printf("Invalid input!\n");
            break;
        }

        switch (ch) {
        case 1:
            printf("Number of students: ");
            scanf("%d", &n);

            if (n <= 0) {
                printf("Enter a positive number!\n");
                break;
            }

            for (i = 0; i < n; i++) {
                printf("\nStudent %d\n", i + 1);
                insert(0);
            }
            printf("\nList created successfully!\n");
            break;

        case 2: display(); break;
        case 3: insert(0); break;
        case 4: insert(1); break;
        case 5: delete(0); break;
        case 6: delete(1); break;
        case 7: search(); break;
        case 8:
            printf("Program terminated.\n");
            return 0;
        default:
            printf("Invalid choice!\n");
        }
    }
    return 0;
}
$src$, false, true),
(5, $t$Binary Tree Creation and Traversals$t$, 'C', $d$Binary tree built level by level from user input, with preorder, inorder and postorder traversals.$d$, $src$#include <stdio.h>
#include <stdlib.h>

struct Node {
    int data;
    struct Node *left, *right;
};

struct Node *createTree() {
    int n, i, x, f = 0, r = 0;
    struct Node *root, *p, *q;
    struct Node **queue;

    printf("Enter number of nodes: ");
    scanf("%d", &n);
    if (n <= 0) return NULL;

    queue = malloc(n * sizeof(struct Node *));

    printf("Enter element 1: ");
    scanf("%d", &x);
    root = malloc(sizeof(struct Node));
    root->data = x;
    root->left = root->right = NULL;
    queue[r++] = root;

    for (i = 2; i <= n; i++) {
        printf("Enter element %d: ", i);
        scanf("%d", &x);

        q = malloc(sizeof(struct Node));
        q->data = x;
        q->left = q->right = NULL;

        p = queue[f];
        if (!p->left) p->left = q;
        else {
            p->right = q;
            f++;
        }
        queue[r++] = q;
    }

    free(queue);
    printf("Tree created successfully!\n");
    return root;
}

void preorder(struct Node *p) {
    if (p) {
        printf("%d ", p->data);
        preorder(p->left);
        preorder(p->right);
    }
}

void inorder(struct Node *p) {
    if (p) {
        inorder(p->left);
        printf("%d ", p->data);
        inorder(p->right);
    }
}

void postorder(struct Node *p) {
    if (p) {
        postorder(p->left);
        postorder(p->right);
        printf("%d ", p->data);
    }
}

int main() {
    struct Node *root = NULL;
    int ch;

    do {
        printf("\n1.Create Tree\n2.Preorder\n3.Inorder");
        printf("\n4.Postorder\n5.Exit\nChoice: ");
        scanf("%d", &ch);

        switch (ch) {
            case 1: root = createTree(); break;
            case 2:
                if (root) preorder(root);
                else printf("Create tree first!");
                break;
            case 3:
                if (root) inorder(root);
                else printf("Create tree first!");
                break;
            case 4:
                if (root) postorder(root);
                else printf("Create tree first!");
                break;
            case 5: printf("Exiting...\n"); break;
            default: printf("Invalid choice!");
        }
        printf("\n");
    } while (ch != 5);

    return 0;
}
$src$, false, true),
(6, $t$Graph Traversal Using BFS and DFS$t$, 'C', $d$Adjacency-matrix graph with a menu for BFS and DFS from a start vertex.$d$, $src$#include <stdio.h>
#include <stdlib.h>

int a[50][50], n, visited[50];
int q[50], front, rear;
int s[50], top;

// BFS Function
void bfs(int v)
{
    int i, cur;

    front = rear = -1;

    visited[v] = 1;
    q[++rear] = v;

    printf("%d ", v);

    while (front != rear)
    {
        cur = q[++front];

        for (i = 1; i <= n; i++)
        {
            if (a[cur][i] == 1 && visited[i] == 0)
            {
                visited[i] = 1;
                q[++rear] = i;
                printf("%d ", i);
            }
        }
    }
}

// DFS Function
void dfs(int v)
{
    int i;

    visited[v] = 1;
    printf("%d ", v);

    for (i = 1; i <= n; i++)
    {
        if (a[v][i] == 1 && visited[i] == 0)
        {
            dfs(i);
        }
    }
}

int main()
{
    int ch, start, i, j;

    printf("\nEnter the number of vertices in graph: ");
    scanf("%d", &n);

    printf("\nEnter the adjacency matrix:\n");

    for (i = 1; i <= n; i++)
    {
        for (j = 1; j <= n; j++)
        {
            scanf("%d", &a[i][j]);
        }
    }

    printf("\nAdjacency Matrix:\n");

    for (i = 1; i <= n; i++)
    {
        for (j = 1; j <= n; j++)
        {
            printf("%d ", a[i][j]);
        }
        printf("\n");
    }

    printf("\nEnter the starting vertex: ");
    scanf("%d", &start);

    if (start < 1 || start > n)
    {
        printf("\nInvalid starting vertex!");
        return 0;
    }

    do
    {
        printf("\n\n===== GRAPH TRAVERSAL MENU =====");
        printf("\n1. BFS - Breadth First Search");
        printf("\n2. DFS - Depth First Search");
        printf("\n3. Exit");

        printf("\nEnter your choice: ");
        scanf("%d", &ch);

        // Reset visited array before each traversal
        for (i = 1; i <= n; i++)
        {
            visited[i] = 0;
        }

        switch (ch)
        {
            case 1:
                printf("\nNodes reachable from starting vertex %d using BFS are:\n", start);

                bfs(start);

                printf("\n");
                break;

            case 2:
                printf("\nNodes reachable from starting vertex %d using DFS are:\n", start);

                dfs(start);

                printf("\n");
                break;

            case 3:
                printf("\nExiting the program...");
                exit(0);

            default:
                printf("\nPlease enter a valid choice!");
        }

    } while (ch != 3);

    return 0;
}
$src$, false, true)
on conflict (program_number) do nothing;
