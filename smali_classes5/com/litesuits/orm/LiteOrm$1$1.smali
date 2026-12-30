.class Lcom/litesuits/orm/LiteOrm$1$1;
.super Lcom/litesuits/orm/db/assit/Querier$CursorParser;
.source "LiteOrm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/LiteOrm$1;->oneSplit(Ljava/util/ArrayList;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/litesuits/orm/LiteOrm$1;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/LiteOrm$1;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/litesuits/orm/LiteOrm$1$1;->this$1:Lcom/litesuits/orm/LiteOrm$1;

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

    .line 184
    new-instance p1, Lcom/litesuits/orm/db/model/RelationKey;

    invoke-direct {p1}, Lcom/litesuits/orm/db/model/RelationKey;-><init>()V

    .line 185
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm$1$1;->this$1:Lcom/litesuits/orm/LiteOrm$1;

    iget-object v0, v0, Lcom/litesuits/orm/LiteOrm$1;->val$table1:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/litesuits/orm/db/model/RelationKey;->key1:Ljava/lang/String;

    .line 186
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm$1$1;->this$1:Lcom/litesuits/orm/LiteOrm$1;

    iget-object v0, v0, Lcom/litesuits/orm/LiteOrm$1;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/litesuits/orm/db/model/RelationKey;->key2:Ljava/lang/String;

    .line 187
    iget-object p2, p0, Lcom/litesuits/orm/LiteOrm$1$1;->this$1:Lcom/litesuits/orm/LiteOrm$1;

    iget-object p2, p2, Lcom/litesuits/orm/LiteOrm$1;->val$rList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
