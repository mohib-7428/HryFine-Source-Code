.class Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;
.super Ljava/lang/Object;
.source "SingleSQLiteImpl.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->delete(Ljava/util/Collection;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/CollSpliter$Spliter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;

.field final synthetic val$db:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;->this$0:Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;->val$db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public oneSplit(Ljava/util/ArrayList;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "TT;>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDeleteSql(Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;->val$db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v1, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDeleteCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)I

    move-result p1

    return p1
.end method
