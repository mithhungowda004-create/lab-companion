# Rebuilds supabase/schema.sql and js/demo-data.js from programs/program-06.c (code is never retyped).
import json
import os
def rd(n):
    p=f'programs/program-{n:02d}.c'
    c=open(p,encoding='utf-8').read() if os.path.exists(p) else None
    assert c is None or '$src$' not in c
    return c
code6=rd(6)
rows=[(1,'Library Book Management System','Library books stored with dynamic memory: display available books, search, issue and return.',rd(1)),
(2,'Stack Operations and Palindrome Demo','Array stack (size 3) with push, pop, display and overflow/underflow demos, plus a number palindrome check.',rd(2)),
(3,'Queue Operations (Print Job Management)','Array queue (size 5) for print jobs: add, process, display pending, count waiting, and overflow/underflow demo.',rd(3)),
(4,'Student Database Using Singly Linked List','Student records (USN, name, branch, semester, phone) in a singly linked list: create, insert, delete at either end, display, search.',rd(4)),
(5,'Binary Tree Creation and Traversals','Binary tree built level by level from user input, with preorder, inorder and postorder traversals.',rd(5)),
(6,'Graph Traversal Using BFS and DFS','Adjacency-matrix graph with a menu for BFS and DFS from a start vertex.',code6)]
sql=open('supabase/schema_base.sql').read()
vals=[]
for n,t,d,c in rows:
    src='$src$'+c+'$src$' if c else "''"
    vals.append(f"({n}, $t${t}$t$, 'C', $d${d}$d$, {src}, {str(n==5 and not c).lower()}, true)")
sql+="\ninsert into programs (program_number,title,language,description,source_code,is_reserved,is_published) values\n"+",\n".join(vals)+"\non conflict (program_number) do nothing;\n"
open('supabase/schema.sql','w',encoding='utf-8').write(sql)
demo=[dict(id=f'demo-{n}',program_number=n,title=t,language='C',description=d,source_code=c or '',is_reserved=(n==5 and not c),is_published=True) for n,t,d,c in rows]
open('js/demo-data.js','w',encoding='utf-8').write('window.DEMO_PROGRAMS='+json.dumps(demo,ensure_ascii=False,indent=1)+';\n')
