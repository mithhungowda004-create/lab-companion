#include <stdio.h>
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
