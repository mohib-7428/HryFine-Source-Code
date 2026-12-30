.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;
.super Ljava/lang/Object;
.source "CascadeSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->insert(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/Transaction$Worker<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

.field final synthetic val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field final synthetic val$entity:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$entity:Ljava/lang/Object;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Long;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$100(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;)Lcom/litesuits/orm/db/TableManager;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$entity:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 97
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$entity:Ljava/lang/Object;

    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$conflictAlgorithm:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-static {v1, v2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v1

    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->val$entity:Ljava/lang/Object;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0, v1, v2, p1, v3}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$200(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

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

    .line 93
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$2;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
