.class Lcom/litesuits/orm/db/TableManager$1;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "TableManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/TableManager;->initAllTablesFromSQLite(Landroid/database/sqlite/SQLiteDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/TableManager;

.field final synthetic val$table:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/TableManager;Lcom/litesuits/orm/db/model/EntityTable;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/litesuits/orm/db/TableManager$1;->this$0:Lcom/litesuits/orm/db/TableManager;

    iput-object p2, p0, Lcom/litesuits/orm/db/TableManager$1;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/Querier$CursorParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parseEachCursor(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 248
    new-instance v0, Lcom/litesuits/orm/db/model/SQLiteTable;

    invoke-direct {v0}, Lcom/litesuits/orm/db/model/SQLiteTable;-><init>()V

    .line 249
    iget-object v1, p0, Lcom/litesuits/orm/db/TableManager$1;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {p2, v0, v1}, Lcom/litesuits/orm/db/utils/DataUtil;->injectDataToObject(Landroid/database/Cursor;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)V

    .line 250
    iget-object p2, p0, Lcom/litesuits/orm/db/TableManager$1;->this$0:Lcom/litesuits/orm/db/TableManager;

    iget-object v1, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->name:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Lcom/litesuits/orm/db/TableManager;->getAllColumnsFromSQLite(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 251
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 253
    invoke-static {}, Lcom/litesuits/orm/db/TableManager;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "\u8bfb\u6570\u636e\u5e93\u5931\u8d25\u4e86\uff0c\u5f00\u59cb\u89e3\u6790\u5efa\u8868\u8bed\u53e5"

    invoke-static {p1, p2}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object p1, p0, Lcom/litesuits/orm/db/TableManager$1;->this$0:Lcom/litesuits/orm/db/TableManager;

    iget-object p2, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->sql:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/litesuits/orm/db/TableManager;->transformSqlToColumns(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 256
    :cond_0
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    .line 257
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 258
    iget-object v2, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 260
    :cond_1
    sget-boolean p2, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p2, :cond_2

    .line 261
    invoke-static {}, Lcom/litesuits/orm/db/TableManager;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Find One SQL Table: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    invoke-static {}, Lcom/litesuits/orm/db/TableManager;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Table Column: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :cond_2
    iget-object p1, p0, Lcom/litesuits/orm/db/TableManager$1;->this$0:Lcom/litesuits/orm/db/TableManager;

    invoke-static {p1}, Lcom/litesuits/orm/db/TableManager;->access$100(Lcom/litesuits/orm/db/TableManager;)Ljava/util/HashMap;

    move-result-object p1

    iget-object p2, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
