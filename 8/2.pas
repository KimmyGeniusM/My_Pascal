program linkedlist;

type 
    PNode = ^TNode; //pointer

    TNode = record
        data: Integer;
        next: PNode; //pointer
    end;

var
    node1, node2: PNode;

begin
    new(node1); //sediakan ruang
    node1^.data := 10; //node1 benilai 10
    node1^.next := nil; //pointer selanjutnya nunjuk ke nil

    new(node2);
    node2^.data := 20;
    node2^.next := nil;

    node1^.next := node2; //sambung

    writeln('data node1: ', node1^.data);
    writeln('data node2: ', node1^.next^.data);

    dispose(node2);
    dispose(node1);
end.