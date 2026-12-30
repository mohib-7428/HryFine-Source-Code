.class public Lcom/litesuits/orm/db/model/MapInfo;
.super Ljava/lang/Object;
.source "MapInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/litesuits/orm/db/model/MapInfo$MapTable;
    }
.end annotation


# instance fields
.field public delOldRelationSQL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/assit/SQLStatement;",
            ">;"
        }
    .end annotation
.end field

.field public mapNewRelationSQL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/assit/SQLStatement;",
            ">;"
        }
    .end annotation
.end field

.field public tableList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/model/MapInfo$MapTable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addDelOldRelationSQL(Lcom/litesuits/orm/db/assit/SQLStatement;)Z
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    .line 62
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public addNewRelationSQL(Lcom/litesuits/orm/db/assit/SQLStatement;)Z
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public addNewRelationSQL(Ljava/util/ArrayList;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/assit/SQLStatement;",
            ">;)Z"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public addTable(Lcom/litesuits/orm/db/model/MapInfo$MapTable;)Z
    .locals 1

    .line 33
    iget-object v0, p1, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->tableList:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->tableList:Ljava/util/ArrayList;

    .line 41
    :cond_1
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->tableList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->tableList:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
