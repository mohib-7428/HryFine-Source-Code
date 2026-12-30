.class public Lcom/litesuits/orm/db/assit/CollSpliter;
.super Ljava/lang/Object;
.source "CollSpliter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static split(Ljava/util/Collection;ILcom/litesuits/orm/db/assit/CollSpliter$Spliter;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;I",
            "Lcom/litesuits/orm/db/assit/CollSpliter$Spliter<",
            "TT;>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 24
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    if-gt v1, p1, :cond_0

    .line 25
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 26
    invoke-interface {p2, v0}, Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;->oneSplit(Ljava/util/ArrayList;)I

    move-result p0

    goto :goto_2

    .line 29
    :cond_0
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    mul-int v5, v1, p1

    if-ge v3, v5, :cond_1

    .line 31
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 33
    :cond_1
    invoke-interface {p2, v0}, Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;->oneSplit(Ljava/util/ArrayList;)I

    move-result v5

    add-int/2addr v2, v5

    add-int/lit8 v1, v1, 0x1

    .line 35
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 36
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 40
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_3

    .line 41
    invoke-interface {p2, v0}, Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;->oneSplit(Ljava/util/ArrayList;)I

    move-result p0

    add-int/2addr p0, v2

    goto :goto_2

    :cond_3
    move p0, v2

    :goto_2
    return p0
.end method
