.class Lcom/litesuits/orm/LiteOrm$1;
.super Ljava/lang/Object;
.source "LiteOrm.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/LiteOrm;->queryRelation(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/CollSpliter$Spliter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/LiteOrm;

.field final synthetic val$class1:Ljava/lang/Class;

.field final synthetic val$class2:Ljava/lang/Class;

.field final synthetic val$key1List:Ljava/util/List;

.field final synthetic val$rList:Ljava/util/ArrayList;

.field final synthetic val$table1:Lcom/litesuits/orm/db/model/EntityTable;

.field final synthetic val$table2:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/LiteOrm;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/litesuits/orm/LiteOrm$1;->this$0:Lcom/litesuits/orm/LiteOrm;

    iput-object p2, p0, Lcom/litesuits/orm/LiteOrm$1;->val$class1:Ljava/lang/Class;

    iput-object p3, p0, Lcom/litesuits/orm/LiteOrm$1;->val$class2:Ljava/lang/Class;

    iput-object p4, p0, Lcom/litesuits/orm/LiteOrm$1;->val$key1List:Ljava/util/List;

    iput-object p5, p0, Lcom/litesuits/orm/LiteOrm$1;->val$table1:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p6, p0, Lcom/litesuits/orm/LiteOrm$1;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p7, p0, Lcom/litesuits/orm/LiteOrm$1;->val$rList:Ljava/util/ArrayList;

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
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    iget-object p1, p0, Lcom/litesuits/orm/LiteOrm$1;->val$class1:Ljava/lang/Class;

    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm$1;->val$class2:Ljava/lang/Class;

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm$1;->val$key1List:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildQueryRelationSql(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 180
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm$1;->this$0:Lcom/litesuits/orm/LiteOrm;

    iget-object v0, v0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    new-instance v1, Lcom/litesuits/orm/LiteOrm$1$1;

    invoke-direct {v1, p0}, Lcom/litesuits/orm/LiteOrm$1$1;-><init>(Lcom/litesuits/orm/LiteOrm$1;)V

    invoke-static {v0, p1, v1}, Lcom/litesuits/orm/db/assit/Querier;->doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;

    const/4 p1, 0x0

    return p1
.end method
