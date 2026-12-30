.class Lcom/litesuits/orm/db/assit/SQLStatement$4;
.super Ljava/lang/Object;
.source "SQLStatement.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/Transaction$Worker<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

.field final synthetic val$insertNew:Z

.field final synthetic val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

.field final synthetic val$tableCheck:Z

.field final synthetic val$tableManager:Lcom/litesuits/orm/db/TableManager;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/assit/SQLStatement;ZZLcom/litesuits/orm/db/model/MapInfo;Lcom/litesuits/orm/db/TableManager;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

    iput-boolean p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$insertNew:Z

    iput-boolean p3, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$tableCheck:Z

    iput-object p4, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iput-object p5, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$tableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 505
    iget-boolean v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$insertNew:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$tableCheck:Z

    if-eqz v0, :cond_0

    .line 506
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/MapInfo;->tableList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/litesuits/orm/db/model/MapInfo$MapTable;

    .line 507
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$tableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v3, v1, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->column1:Ljava/lang/String;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->column2:Ljava/lang/String;

    invoke-virtual {v2, p1, v3, v4, v1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateMappingTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 510
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 511
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/MapInfo;->delOldRelationSQL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/litesuits/orm/db/assit/SQLStatement;

    .line 512
    invoke-virtual {v1, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDelete(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result v1

    int-to-long v1, v1

    .line 513
    sget-boolean v3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v3, :cond_1

    .line 514
    invoke-static {}, Lcom/litesuits/orm/db/assit/SQLStatement;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exec delete mapping success, nums: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/litesuits/orm/log/OrmLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 518
    :cond_2
    iget-boolean v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$insertNew:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    .line 519
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$4;->val$mapTable:Lcom/litesuits/orm/db/model/MapInfo;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/MapInfo;->mapNewRelationSQL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/litesuits/orm/db/assit/SQLStatement;

    .line 520
    invoke-virtual {v1, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsert(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v1

    .line 521
    sget-boolean v3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v3, :cond_3

    .line 522
    invoke-static {}, Lcom/litesuits/orm/db/assit/SQLStatement;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exec save mapping success, nums: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/litesuits/orm/log/OrmLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_4
    const/4 p1, 0x1

    .line 526
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 502
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement$4;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
