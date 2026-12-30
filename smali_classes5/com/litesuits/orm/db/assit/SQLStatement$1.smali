.class Lcom/litesuits/orm/db/assit/SQLStatement$1;
.super Ljava/lang/Object;
.source "SQLStatement.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/assit/SQLStatement;->execDeleteCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)I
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

.field final synthetic val$collection:Ljava/util/Collection;

.field final synthetic val$tableManager:Lcom/litesuits/orm/db/TableManager;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

    iput-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->val$collection:Ljava/util/Collection;

    iput-object p3, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->val$tableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 368
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->val$collection:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    move v5, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 370
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

    const/4 v4, 0x0

    iget-object v7, p0, Lcom/litesuits/orm/db/assit/SQLStatement$1;->val$tableManager:Lcom/litesuits/orm/db/TableManager;

    move-object v6, p1

    invoke-static/range {v2 .. v7}, Lcom/litesuits/orm/db/assit/SQLStatement;->access$000(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    const/4 v5, 0x0

    goto :goto_0

    .line 373
    :cond_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 364
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement$1;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
