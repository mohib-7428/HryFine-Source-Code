.class Lcom/litesuits/orm/db/assit/SQLStatement$3;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "SQLStatement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/assit/SQLStatement;->queryOneEntity(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/litesuits/orm/db/assit/Querier$CursorParser<",
        "TT;>;"
    }
.end annotation


# instance fields
.field t:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

.field final synthetic val$claxx:Ljava/lang/Class;

.field final synthetic val$table:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Class;Lcom/litesuits/orm/db/model/EntityTable;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->this$0:Lcom/litesuits/orm/db/assit/SQLStatement;

    iput-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->val$claxx:Ljava/lang/Class;

    iput-object p3, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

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

    .line 470
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->val$claxx:Ljava/lang/Class;

    invoke-static {p1}, Lcom/litesuits/orm/db/utils/ClassUtil;->newInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->t:Ljava/lang/Object;

    .line 471
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->val$table:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {p2, p1, v0}, Lcom/litesuits/orm/db/utils/DataUtil;->injectDataToObject(Landroid/database/Cursor;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)V

    .line 472
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/SQLStatement$3;->stopParse()V

    return-void
.end method

.method public returnResult()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement$3;->t:Ljava/lang/Object;

    return-object v0
.end method
