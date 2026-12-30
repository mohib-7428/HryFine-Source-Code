.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;
.super Ljava/lang/Object;
.source "CascadeSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->updateCollection(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/Transaction$Worker<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

.field final synthetic val$collection:Ljava/util/Collection;

.field final synthetic val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field final synthetic val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)V
    .locals 0

    .line 597
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$collection:Ljava/util/Collection;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

    iput-object p4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 601
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 602
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$collection:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 603
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 604
    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

    iget-object v4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-static {v2, v3, v4}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v3

    .line 605
    iget-object v4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v4}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$800(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;)Lcom/litesuits/orm/db/TableManager;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 606
    iget-object v4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v4, v3, v2, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$400(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

    .line 608
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 610
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 612
    iget-object v4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

    invoke-static {v2, v4}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSqlArgsOnly(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;)[Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v3, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 613
    iget-object v4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v4, v3, v2, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$400(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

    goto :goto_0

    .line 615
    :cond_0
    iget-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->val$collection:Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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

    .line 597
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$11;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
