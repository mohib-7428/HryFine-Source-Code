.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;
.super Ljava/lang/Object;
.source "CascadeSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->deleteCollectionIfTableHasCreated(Ljava/util/Collection;)I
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

.field final synthetic val$entity:Ljava/lang/Object;

.field final synthetic val$iterator:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Collection;)V
    .locals 0

    .line 638
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$entity:Ljava/lang/Object;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$iterator:Ljava/util/Iterator;

    iput-object p4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$collection:Ljava/util/Collection;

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

    .line 642
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 643
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$entity:Ljava/lang/Object;

    invoke-static {v1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDeleteSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v1

    .line 644
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$entity:Ljava/lang/Object;

    invoke-static {v2, v1, v3, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$900(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

    .line 647
    :goto_0
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 649
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 651
    invoke-static {v2}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->getDeleteStatementArgs(Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 652
    iget-object v3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-static {v3, v1, v2, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$900(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

    goto :goto_0

    .line 654
    :cond_0
    iget-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->val$collection:Ljava/util/Collection;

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

    .line 638
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$12;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
