.class Lcom/litesuits/orm/db/TableManager$3;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "TableManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/TableManager;->getAllColumnsFromSQLite(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/TableManager;

.field final synthetic val$list:Ljava/util/ArrayList;

.field final synthetic val$table:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/TableManager;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/litesuits/orm/db/TableManager$3;->this$0:Lcom/litesuits/orm/db/TableManager;

    iput-object p2, p0, Lcom/litesuits/orm/db/TableManager$3;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p3, p0, Lcom/litesuits/orm/db/TableManager$3;->val$list:Ljava/util/ArrayList;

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

    .line 313
    new-instance p1, Lcom/litesuits/orm/db/model/SQLiteColumn;

    invoke-direct {p1}, Lcom/litesuits/orm/db/model/SQLiteColumn;-><init>()V

    .line 314
    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager$3;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {p2, p1, v0}, Lcom/litesuits/orm/db/utils/DataUtil;->injectDataToObject(Landroid/database/Cursor;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)V

    .line 315
    iget-object p2, p0, Lcom/litesuits/orm/db/TableManager$3;->val$list:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/litesuits/orm/db/model/SQLiteColumn;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
