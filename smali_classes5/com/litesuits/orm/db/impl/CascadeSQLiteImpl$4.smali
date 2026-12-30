.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;
.super Ljava/lang/Object;
.source "CascadeSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/Transaction$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->delete(Ljava/lang/Object;)I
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

.field final synthetic val$entity:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Object;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;->val$entity:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 196
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iget-object v2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;->val$entity:Ljava/lang/Object;

    invoke-static {v1, v2, p1, v0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->access$500(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Object;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;)I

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

    .line 192
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$4;->doTransaction(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
