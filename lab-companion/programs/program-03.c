#include <stdio.h>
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
