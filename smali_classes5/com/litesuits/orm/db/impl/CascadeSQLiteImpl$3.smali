.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;
.super Ljava/lang/Object;
.source "CascadeSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->update(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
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

.field final synthetic val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field final synthetic val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

.field final synthetic val$entity:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$entity:Ljava/lang/Object;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

    iput-object p4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 147
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$entity:Ljava/lang/Object;

    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$cvs:Lcom/litesuits/orm/db/model/ColumnsValue;

    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-static {v1, v2, v3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v1

    .line 148
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v2}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$300(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;)Lcom/litesuits/orm/db/TableManager;

    move-result-object v2

    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$entity:Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 149
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->val$entity:Ljava/lang/Object;

    invoke-static {v2, v1, v3, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$400(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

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

    .line 143
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$3;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
