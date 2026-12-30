.class public final Lcom/litesuits/orm/db/TableManager;
.super Ljava/lang/Object;
.source "TableManager.java"


# static fields
.field private static final ID:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "TableManager"

.field private static final mEntityTableMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/litesuits/orm/db/model/EntityTable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private dbName:Ljava/lang/String;

.field private final mSqlTableMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/litesuits/orm/db/model/SQLiteTable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 50
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "_id"

    aput-object v2, v0, v1

    sput-object v0, Lcom/litesuits/orm/db/TableManager;->ID:[Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/litesuits/orm/db/TableManager;->mEntityTableMap:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/litesuits/orm/db/TableManager;->dbName:Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    .line 72
    iput-object p1, p0, Lcom/litesuits/orm/db/TableManager;->dbName:Ljava/lang/String;

    .line 73
    invoke-virtual {p0, p2}, Lcom/litesuits/orm/db/TableManager;->initSqlTable(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 48
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/litesuits/orm/db/TableManager;)Ljava/util/HashMap;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    return-object p0
.end method

.method private checkExistAndColumns(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z
    .locals 8

    .line 156
    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    iget-object v1, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/litesuits/orm/db/model/SQLiteTable;

    const/4 v1, 0x0

    .line 157
    const-string v2, "Table ["

    if-eqz v0, :cond_9

    .line 158
    sget-boolean v3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v3, :cond_0

    .line 159
    sget-object v3, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] Exist"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    :cond_0
    iget-boolean v3, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->isTableChecked:Z

    const/4 v4, 0x1

    if-nez v3, :cond_8

    .line 163
    iput-boolean v4, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->isTableChecked:Z

    .line 164
    sget-boolean v3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v3, :cond_1

    .line 165
    sget-object v3, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "] check column now."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :cond_1
    iget-object v3, p2, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    if-eqz v3, :cond_3

    .line 168
    iget-object v3, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    iget-object v5, p2, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v5, v5, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    .line 169
    iget-object v0, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDropTable(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v0

    .line 170
    invoke-virtual {v0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execute(Landroid/database/sqlite/SQLiteDatabase;)Z

    .line 171
    sget-boolean p1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p1, :cond_2

    .line 172
    sget-object p1, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "] Primary Key has changed, so drop and recreate it later."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v1

    .line 178
    :cond_3
    iget-object v1, p2, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_8

    .line 179
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 180
    iget-object v3, p2, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 181
    iget-object v6, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_4

    .line 182
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 185
    :cond_5
    invoke-static {v1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 186
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 187
    iget-object v6, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 189
    :cond_6
    iget-object v0, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/litesuits/orm/db/TableManager;->insertNewColunms(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/List;)I

    move-result p1

    .line 190
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_8

    .line 191
    const-string v0, "] add "

    if-lez p1, :cond_7

    .line 192
    sget-object v3, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " new column \uff1a "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 195
    :cond_7
    sget-object v3, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " new column error \uff1a "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_2
    return v4

    .line 205
    :cond_9
    sget-boolean p1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p1, :cond_a

    .line 206
    sget-object p1, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "] Not Exist"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    return v1
.end method

.method private static checkPrimaryKey(Lcom/litesuits/orm/db/model/Primarykey;)V
    .locals 2

    .line 479
    invoke-virtual {p0}, Lcom/litesuits/orm/db/model/Primarykey;->isAssignedBySystem()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 480
    iget-object p0, p0, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->isNumber(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 481
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/litesuits/orm/db/enums/AssignType;->AUTO_INCREMENT:Lcom/litesuits/orm/db/enums/AssignType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Auto increment primary key must be a number ...\n \u9519\u8bef\u63d0\u793a\uff1a\u81ea\u589e\u4e3b\u952e\u5fc5\u987b\u8bbe\u7f6e\u4e3a\u6570\u5b57\u7c7b\u578b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 486
    :cond_1
    invoke-virtual {p0}, Lcom/litesuits/orm/db/model/Primarykey;->isAssignedByMyself()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 487
    const-class v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_3

    iget-object p0, p0, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->isNumber(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 488
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/litesuits/orm/db/enums/AssignType;->BY_MYSELF:Lcom/litesuits/orm/db/enums/AssignType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Custom primary key must be string or number ...\n \u9519\u8bef\u63d0\u793a\uff1a\u81ea\u5b9a\u4e49\u4e3b\u952e\u503c\u5fc5\u987b\u4e3aString\u6216\u8005Number\u7c7b\u578b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    return-void

    .line 494
    :cond_4
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, " Primary key without Assign Type ...\n \u9519\u8bef\u63d0\u793a\uff1a\u4e3b\u952e\u65e0\u7c7b\u578b"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z
    .locals 0

    .line 298
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildCreateTable(Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execute(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p1

    return p1
.end method

.method private static getEntityTable(Ljava/lang/String;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 1

    .line 355
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->mEntityTableMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/litesuits/orm/db/model/EntityTable;

    return-object p0
.end method

.method public static getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;
    .locals 0

    .line 517
    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMapTableName(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/String;
    .locals 0

    .line 513
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTableName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/litesuits/orm/db/TableManager;->getTableName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMapTableName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 521
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    const-string v1, "_"

    if-gez v0, :cond_0

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 524
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getMappingTable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 3

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/litesuits/orm/db/TableManager;->dbName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/litesuits/orm/db/TableManager;->getEntityTable(Ljava/lang/String;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 376
    new-instance v0, Lcom/litesuits/orm/db/model/EntityTable;

    invoke-direct {v0}, Lcom/litesuits/orm/db/model/EntityTable;-><init>()V

    .line 377
    iput-object p1, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    .line 378
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    .line 379
    iget-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    iget-object p2, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p2, p3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/litesuits/orm/db/TableManager;->dbName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/litesuits/orm/db/TableManager;->putEntityTable(Ljava/lang/String;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/model/EntityTable;

    :cond_0
    return-object v0
.end method

.method public static getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/litesuits/orm/db/model/EntityTable;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 398
    invoke-static {p0, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;Z)",
            "Lcom/litesuits/orm/db/model/EntityTable;"
        }
    .end annotation

    const-class v0, Lcom/litesuits/orm/db/TableManager;

    monitor-enter v0

    .line 408
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/litesuits/orm/db/TableManager;->getEntityTable(Ljava/lang/String;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    if-nez v1, :cond_c

    .line 411
    new-instance v1, Lcom/litesuits/orm/db/model/EntityTable;

    invoke-direct {v1}, Lcom/litesuits/orm/db/model/EntityTable;-><init>()V

    .line 412
    iput-object p0, v1, Lcom/litesuits/orm/db/model/EntityTable;->claxx:Ljava/lang/Class;

    .line 413
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTableName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    .line 414
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    .line 415
    invoke-static {p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAllDeclaredFields(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    .line 416
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    .line 417
    invoke-static {v3}, Lcom/litesuits/orm/db/utils/FieldUtil;->isInvalid(Ljava/lang/reflect/Field;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 422
    :cond_0
    const-class v4, Lcom/litesuits/orm/db/annotation/Column;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    check-cast v4, Lcom/litesuits/orm/db/annotation/Column;

    if-eqz v4, :cond_1

    .line 423
    invoke-interface {v4}, Lcom/litesuits/orm/db/annotation/Column;->value()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    .line 424
    :goto_1
    new-instance v5, Lcom/litesuits/orm/db/model/Property;

    invoke-direct {v5, v4, v3}, Lcom/litesuits/orm/db/model/Property;-><init>(Ljava/lang/String;Ljava/lang/reflect/Field;)V

    .line 428
    const-class v4, Lcom/litesuits/orm/db/annotation/PrimaryKey;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    check-cast v4, Lcom/litesuits/orm/db/annotation/PrimaryKey;

    if-eqz v4, :cond_2

    .line 431
    new-instance v3, Lcom/litesuits/orm/db/model/Primarykey;

    invoke-interface {v4}, Lcom/litesuits/orm/db/annotation/PrimaryKey;->value()Lcom/litesuits/orm/db/enums/AssignType;

    move-result-object v4

    invoke-direct {v3, v5, v4}, Lcom/litesuits/orm/db/model/Primarykey;-><init>(Lcom/litesuits/orm/db/model/Property;Lcom/litesuits/orm/db/enums/AssignType;)V

    iput-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    .line 433
    iget-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v3}, Lcom/litesuits/orm/db/TableManager;->checkPrimaryKey(Lcom/litesuits/orm/db/model/Primarykey;)V

    goto :goto_0

    .line 436
    :cond_2
    const-class v4, Lcom/litesuits/orm/db/annotation/Mapping;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v3

    check-cast v3, Lcom/litesuits/orm/db/annotation/Mapping;

    if-eqz v3, :cond_3

    .line 438
    new-instance v4, Lcom/litesuits/orm/db/model/MapProperty;

    invoke-interface {v3}, Lcom/litesuits/orm/db/annotation/Mapping;->value()Lcom/litesuits/orm/db/enums/Relation;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Lcom/litesuits/orm/db/model/MapProperty;-><init>(Lcom/litesuits/orm/db/model/Property;Lcom/litesuits/orm/db/enums/Relation;)V

    invoke-virtual {v1, v4}, Lcom/litesuits/orm/db/model/EntityTable;->addMapping(Lcom/litesuits/orm/db/model/MapProperty;)V

    goto :goto_0

    .line 440
    :cond_3
    iget-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    iget-object v4, v5, Lcom/litesuits/orm/db/model/Property;->column:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 444
    :cond_4
    iget-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    if-nez v2, :cond_9

    .line 445
    iget-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 446
    sget-object v4, Lcom/litesuits/orm/db/TableManager;->ID:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_8

    aget-object v7, v4, v6

    .line 447
    invoke-virtual {v7, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 448
    iget-object v7, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/litesuits/orm/db/model/Property;

    .line 449
    iget-object v8, v7, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_6

    .line 451
    iget-object v4, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    new-instance v3, Lcom/litesuits/orm/db/model/Primarykey;

    sget-object v4, Lcom/litesuits/orm/db/enums/AssignType;->BY_MYSELF:Lcom/litesuits/orm/db/enums/AssignType;

    invoke-direct {v3, v7, v4}, Lcom/litesuits/orm/db/model/Primarykey;-><init>(Lcom/litesuits/orm/db/model/Property;Lcom/litesuits/orm/db/enums/AssignType;)V

    iput-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    goto :goto_3

    .line 454
    :cond_6
    iget-object v8, v7, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-static {v8}, Lcom/litesuits/orm/db/utils/FieldUtil;->isNumber(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 456
    iget-object v4, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    new-instance v3, Lcom/litesuits/orm/db/model/Primarykey;

    sget-object v4, Lcom/litesuits/orm/db/enums/AssignType;->AUTO_INCREMENT:Lcom/litesuits/orm/db/enums/AssignType;

    invoke-direct {v3, v7, v4}, Lcom/litesuits/orm/db/model/Primarykey;-><init>(Lcom/litesuits/orm/db/model/Property;Lcom/litesuits/orm/db/enums/AssignType;)V

    iput-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    goto :goto_3

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 463
    :cond_8
    :goto_3
    iget-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    if-eqz v3, :cond_5

    :cond_9
    if-eqz p1, :cond_b

    .line 468
    iget-object p1, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    if-eqz p1, :cond_a

    goto :goto_4

    .line 469
    :cond_a
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u4f60\u5fc5\u987b\u4e3a["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->claxx:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "]\u8bbe\u7f6e\u4e3b\u952e(you must set the primary key...)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n \u63d0\u793a\uff1a\u5728\u5bf9\u8c61\u7684\u5c5e\u6027\u4e0a\u52a0PrimaryKey\u6ce8\u89e3\u6765\u8bbe\u7f6e\u4e3b\u952e\u3002"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 473
    :cond_b
    :goto_4
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/litesuits/orm/db/TableManager;->putEntityTable(Ljava/lang/String;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/model/EntityTable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 475
    :cond_c
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 1

    .line 391
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p0

    return-object p0
.end method

.method public static getTableName(Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 504
    const-class v0, Lcom/litesuits/orm/db/annotation/Table;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/litesuits/orm/db/annotation/Table;

    if-eqz v0, :cond_0

    .line 506
    invoke-interface {v0}, Lcom/litesuits/orm/db/annotation/Table;->value()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 508
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initAllTablesFromSQLite(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 5

    const-string v0, "Initialize SQL table end  ---------------------> "

    .line 238
    iget-object v1, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    monitor-enter v1

    .line 239
    :try_start_0
    iget-object v2, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    invoke-static {v2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 240
    sget-boolean v2, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v2, :cond_0

    .line 241
    sget-object v2, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    const-string v3, "Initialize SQL table start--------------------->"

    invoke-static {v2, v3}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    :cond_0
    invoke-static {}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildTableObtainAll()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v2

    .line 244
    const-class v3, Lcom/litesuits/orm/db/model/SQLiteTable;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    .line 245
    new-instance v4, Lcom/litesuits/orm/db/TableManager$1;

    invoke-direct {v4, p0, v3}, Lcom/litesuits/orm/db/TableManager$1;-><init>(Lcom/litesuits/orm/db/TableManager;Lcom/litesuits/orm/db/model/EntityTable;)V

    invoke-static {p1, v2, v4}, Lcom/litesuits/orm/db/assit/Querier;->doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;

    .line 267
    sget-boolean p1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p1, :cond_1

    .line 268
    sget-object p1, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private insertNewColunms(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/List;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 279
    invoke-static {p3}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 280
    new-instance v0, Lcom/litesuits/orm/db/TableManager$2;

    invoke-direct {v0, p0, p3, p2}, Lcom/litesuits/orm/db/TableManager$2;-><init>(Lcom/litesuits/orm/db/TableManager;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/litesuits/orm/db/assit/Transaction;->execute(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/Transaction$Worker;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    .line 291
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_1
    return p1
.end method

.method private static putEntityTable(Ljava/lang/String;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 1

    .line 364
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->mEntityTableMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/litesuits/orm/db/model/EntityTable;

    return-object p0
.end method

.method private putNewSqlTableIntoMap(Lcom/litesuits/orm/db/model/EntityTable;)V
    .locals 5

    .line 215
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_0

    .line 216
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Table ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] Create Success"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    :cond_0
    new-instance v0, Lcom/litesuits/orm/db/model/SQLiteTable;

    invoke-direct {v0}, Lcom/litesuits/orm/db/model/SQLiteTable;-><init>()V

    .line 219
    iget-object v1, p1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->name:Ljava/lang/String;

    .line 220
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    .line 221
    iget-object v1, p1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 222
    iget-object v1, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    iget-object v3, p1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v3, v3, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    :cond_1
    iget-object v1, p1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_2

    .line 225
    iget-object p1, p1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 226
    iget-object v3, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->columns:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 230
    :cond_2
    iput-boolean v2, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->isTableChecked:Z

    .line 231
    iget-object p1, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    iget-object v1, v0, Lcom/litesuits/orm/db/model/SQLiteTable;->name:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public declared-synchronized checkOrCreateMappingTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    monitor-enter p0

    .line 125
    :try_start_0
    invoke-direct {p0, p2, p3, p4}, Lcom/litesuits/orm/db/TableManager;->getMappingTable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p2

    .line 127
    invoke-direct {p0, p1, p2}, Lcom/litesuits/orm/db/TableManager;->checkExistAndColumns(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z

    move-result p3

    if-nez p3, :cond_0

    .line 129
    invoke-direct {p0, p1, p2}, Lcom/litesuits/orm/db/TableManager;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 130
    invoke-direct {p0, p2}, Lcom/litesuits/orm/db/TableManager;->putNewSqlTableIntoMap(Lcom/litesuits/orm/db/model/EntityTable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 1

    monitor-enter p0

    .line 107
    :try_start_0
    invoke-static {p2}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p2

    .line 109
    invoke-direct {p0, p1, p2}, Lcom/litesuits/orm/db/TableManager;->checkExistAndColumns(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 111
    invoke-direct {p0, p1, p2}, Lcom/litesuits/orm/db/TableManager;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/model/EntityTable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 112
    invoke-direct {p0, p2}, Lcom/litesuits/orm/db/TableManager;->putNewSqlTableIntoMap(Lcom/litesuits/orm/db/model/EntityTable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    :cond_0
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;
    .locals 0

    .line 99
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p1

    return-object p1
.end method

.method public clearSqlTable()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 83
    :try_start_0
    iget-object v1, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 84
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAllColumnsFromSQLite(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 306
    const-class v0, Lcom/litesuits/orm/db/model/SQLiteColumn;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 307
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 309
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildColumnsObtainAll(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p2

    .line 310
    new-instance v2, Lcom/litesuits/orm/db/TableManager$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/litesuits/orm/db/TableManager$3;-><init>(Lcom/litesuits/orm/db/TableManager;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V

    invoke-static {p1, p2, v2}, Lcom/litesuits/orm/db/assit/Querier;->doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;

    return-object v1
.end method

.method public initSqlTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/litesuits/orm/db/TableManager;->initAllTablesFromSQLite(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public isSQLMapTableCreated(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isSQLTableCreated(Ljava/lang/String;)Z
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/litesuits/orm/db/TableManager;->mSqlTableMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public release()V
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/litesuits/orm/db/TableManager;->clearSqlTable()V

    .line 92
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->mEntityTableMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public transformSqlToColumns(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 328
    const-string v0, "("

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 329
    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v0, :cond_2

    if-lez v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 331
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 332
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 333
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 334
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v0, v4

    .line 335
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 336
    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_0

    .line 338
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 340
    :cond_0
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 342
    :cond_1
    sget-object v0, Lcom/litesuits/orm/db/TableManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u964d\u7ea7\uff1a\u8bed\u4e49\u5206\u6790\u8868\u7ed3\u6784\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " , Origin SQL is: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method
