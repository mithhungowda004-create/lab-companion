#include <stdio.h>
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
