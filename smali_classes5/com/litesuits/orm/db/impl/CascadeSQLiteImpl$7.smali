.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "CascadeSQLiteImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->queryMapToMany(Lcom/litesuits/orm/db/model/EntityTable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/HashMap;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

.field final synthetic val$key2List:Ljava/util/ArrayList;

.field final synthetic val$table2:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/util/ArrayList;Lcom/litesuits/orm/db/model/EntityTable;)V
    .locals 0

    .line 448
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;->val$key2List:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/Querier$CursorParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parseEachCursor(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 451
    iget-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;->val$key2List:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$7;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
