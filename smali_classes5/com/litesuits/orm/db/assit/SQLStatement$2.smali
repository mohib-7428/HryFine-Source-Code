.class Lcom/litesuits/orm/db/assit/SQLStatement$2;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "SQLStatement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/assit/SQLStatement;->query(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

.field final synthetic val$claxx:Ljava/lang/Class;

.field final synthetic val$list:Ljava/util/ArrayList;

.field final synthetic val$table:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Class;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

    iput-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$claxx:Ljava/lang/Class;

    iput-object p3, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p4, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$list:Ljava/util/ArrayList;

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

    .line 444
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$claxx:Ljava/lang/Class;

    invoke-static {p1}, Lcom/litesuits/orm/db/utils/ClassUtil;->newInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 447
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {p2, p1, v0}, Lcom/litesuits/orm/db/utils/DataUtil;->injectDataToObject(Landroid/database/Cursor;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)V

    .line 449
    iget-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$2;->val$list:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
