#include <stdio.h>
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
