import unittest
from run import database, exercises
EXPECTED={
1:[("Alice",90000),("Cara",80000),("Bilal",70000),("Farah",70000)],
2:[("Alice","Engineering"),("Bilal","Engineering"),("Cara","Sales"),("Danish","Sales"),("Ema","HR"),("Farah","Engineering")],
3:[("Engineering",3),("Sales",2),("HR",1),("Operations",0)],
4:[("Engineering",3),("Sales",2)],
5:[(80000,)],
6:[("Alice",None),("Bilal","Alice"),("Cara",None),("Danish","Cara"),("Ema",None),("Farah","Alice")],
7:[("Delta",)],
8:[("Acme",30000),("Boreal",20000),("Cedar",12000),("Delta",0)],
9:[("2026-01",10000),("2026-02",35000),("2026-03",17000)],
10:[("Monitor",3),("Cable",4),("Dock",1),("Stand",0)],
11:[("Alice",1,90000),("Cara",2,80000),("Ema",3,50000)],
12:[("Alice",),("Cara",)],
13:[(1,10000),(2,30000),(3,45000),(5,50000),(6,62000)],
14:[("Alice",1),("Cara",2),("Bilal",3),("Farah",3),("Danish",4),("Ema",5)],
15:[(1,2),(2,5),(3,6)],
16:[("Acme",2),("Boreal",2)],
17:[(5,1,1)],
18:[],
19:[("Stand",)],
20:[("Alice",0),("Cara",0),("Ema",0),("Bilal",1),("Danish",1),("Farah",1)]
}
class QueryTests(unittest.TestCase): pass
def make_test(number):
    def run(self):
        db=database()
        try:self.assertEqual(db.execute(exercises()[number][1]).fetchall(),EXPECTED[number])
        finally:db.close()
    return run
for number in EXPECTED:setattr(QueryTests,f"test_{number:02}",make_test(number))
if __name__=="__main__":unittest.main()
