.class Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;
.super Ljava/lang/Object;
.source "GroupedLinkedMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K::",
        "Lme/panpf/sketch/cache/recycle/Poolable;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private final keyToEntry:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    invoke-direct {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    return-void
.end method

.method private makeHead(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 93
    invoke-static {p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->removeEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    .line 94
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object v0, p1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 95
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object v0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object v0, p1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 96
    invoke-static {p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->updateEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    return-void
.end method

.method private makeTail(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 101
    invoke-static {p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->removeEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    .line 102
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object v0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object v0, p1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 103
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object v0, p1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 104
    invoke-static {p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->updateEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    return-void
.end method

.method private static removeEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object v1, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 114
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object p0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object p0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    return-void
.end method

.method private static updateEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object p0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 109
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object p0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    return-void
.end method


# virtual methods
.method public get(Lme/panpf/sketch/cache/recycle/Poolable;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    if-nez v0, :cond_0

    .line 41
    new-instance v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    invoke-direct {v0, p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;-><init>(Ljava/lang/Object;)V

    .line 42
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 44
    :cond_0
    invoke-interface {p1}, Lme/panpf/sketch/cache/recycle/Poolable;->offer()V

    .line 47
    :goto_0
    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->makeHead(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    .line 49
    invoke-virtual {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->removeLast()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public put(Lme/panpf/sketch/cache/recycle/Poolable;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    if-nez v0, :cond_0

    .line 25
    new-instance v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    invoke-direct {v0, p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;-><init>(Ljava/lang/Object;)V

    .line 26
    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->makeTail(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    .line 27
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 29
    :cond_0
    invoke-interface {p1}, Lme/panpf/sketch/cache/recycle/Poolable;->offer()V

    .line 33
    :goto_0
    invoke-virtual {v0, p2}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 34
    invoke-virtual {v0, p2}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->add(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public removeLast()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object v0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 55
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 56
    invoke-virtual {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->removeLast()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 64
    :cond_0
    invoke-static {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->removeEntry(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)V

    .line 65
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->keyToEntry:Ljava/util/Map;

    invoke-static {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->access$000(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-static {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->access$000(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/cache/recycle/Poolable;

    invoke-interface {v1}, Lme/panpf/sketch/cache/recycle/Poolable;->offer()V

    .line 69
    iget-object v0, v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GroupedLinkedMap( "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iget-object v1, v1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    const/4 v2, 0x0

    .line 80
    :goto_0
    iget-object v3, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->head:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const/16 v2, 0x7b

    .line 82
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->access$000(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget-object v1, v1, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 88
    :cond_1
    const-string v1, " )"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
