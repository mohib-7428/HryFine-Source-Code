.class Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;
.super Ljava/lang/Object;
.source "GroupedLinkedMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LinkedEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private values:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->prev:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    iput-object p0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->next:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;

    .line 130
    iput-object p1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->key:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;)Ljava/lang/Object;
    .locals 0

    .line 117
    iget-object p0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->key:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    if-nez v0, :cond_0

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    .line 150
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public removeLast()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 135
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public size()I
    .locals 1

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap$LinkedEntry;->values:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
