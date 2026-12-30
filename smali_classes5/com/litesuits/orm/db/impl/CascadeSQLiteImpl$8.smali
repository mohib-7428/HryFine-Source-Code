.class Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;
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

.field final synthetic val$allList2:Ljava/util/ArrayList;

.field final synthetic val$class2:Ljava/lang/Class;

.field final synthetic val$entityMap:Ljava/util/HashMap;

.field final synthetic val$table2:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;Ljava/lang/Class;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;Ljava/util/HashMap;)V
    .locals 0

    .line 476
    iput-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->this$0:Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    iput-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$class2:Ljava/lang/Class;

    iput-object p3, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p4, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$allList2:Ljava/util/ArrayList;

    iput-object p5, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$entityMap:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/Querier$CursorParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parseEachCursor(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 479
    iget-object p1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$class2:Ljava/lang/Class;

    invoke-static {p1}, Lcom/litesuits/orm/db/utils/ClassUtil;->newInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 480
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {p2, p1, v0}, Lcom/litesuits/orm/db/utils/DataUtil;->injectDataToObject(Landroid/database/Cursor;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)V

    .line 481
    iget-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$allList2:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 482
    iget-object p2, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$entityMap:Ljava/util/HashMap;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl$8;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, p1}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
