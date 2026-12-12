#include <stdio.h>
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
