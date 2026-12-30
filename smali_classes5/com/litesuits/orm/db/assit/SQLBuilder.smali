.class public Lcom/litesuits/orm/db/assit/SQLBuilder;
.super Ljava/lang/Object;
.source "SQLBuilder.java"


# static fields
.field public static final AND:Ljava/lang/String; = " AND "

.field public static final ASC:Ljava/lang/String; = " ASC "

.field public static final ASTERISK:Ljava/lang/String; = "*"

.field public static final BLANK:Ljava/lang/String; = " "

.field public static final CHECK:Ljava/lang/String; = "CHECK "

.field public static final COLLATE:Ljava/lang/String; = "COLLATE "

.field public static final COMMA:Ljava/lang/String; = ","

.field public static final COMMA_HOLDER:Ljava/lang/String; = ",?"

.field public static final CREATE:Ljava/lang/String; = "CREATE "

.field public static final DEFAULT:Ljava/lang/String; = "DEFAULT "

.field public static final DELETE_FROM:Ljava/lang/String; = "DELETE FROM "

.field public static final DESC:Ljava/lang/String; = " DESC "

.field public static final DROP_TABLE:Ljava/lang/String; = "DROP TABLE "

.field public static final EQUALS_HOLDER:Ljava/lang/String; = "=?"

.field public static final FROM:Ljava/lang/String; = " FROM "

.field public static final HOLDER:Ljava/lang/String; = "?"

.field public static final IN:Ljava/lang/String; = " IN "

.field public static final INSERT:Ljava/lang/String; = "INSERT "

.field public static final INTO:Ljava/lang/String; = "INTO "

.field public static final LIMIT:Ljava/lang/String; = " LIMIT "

.field public static final NOT:Ljava/lang/String; = " NOT "

.field public static final NOT_NULL:Ljava/lang/String; = "NOT NULL "

.field public static final ON_CONFLICT:Ljava/lang/String; = "ON CONFLICT "

.field public static final OR:Ljava/lang/String; = " OR "

.field public static final ORDER_BY:Ljava/lang/String; = " ORDER BY "

.field public static final PARENTHESES_LEFT:Ljava/lang/String; = "("

.field public static final PARENTHESES_RIGHT:Ljava/lang/String; = ")"

.field public static final PRAGMA_TABLE_INFO:Ljava/lang/String; = "PRAGMA table_info("

.field public static final PRIMARY_KEY:Ljava/lang/String; = "PRIMARY KEY "

.field public static final PRIMARY_KEY_AUTOINCREMENT:Ljava/lang/String; = "PRIMARY KEY AUTOINCREMENT "

.field public static final REPLACE:Ljava/lang/String; = "REPLACE "

.field public static final SELECT:Ljava/lang/String; = "SELECT "

.field public static final SELECT_ANY_FROM:Ljava/lang/String; = "SELECT * FROM "

.field public static final SELECT_MAX:Ljava/lang/String; = "SELECT MAX "

.field public static final SELECT_TABLES:Ljava/lang/String; = "SELECT * FROM sqlite_master WHERE type=\'table\' ORDER BY name"

.field public static final SET:Ljava/lang/String; = " SET "

.field public static final TABLE_IF_NOT_EXISTS:Ljava/lang/String; = "TABLE IF NOT EXISTS "

.field public static final TEMP:Ljava/lang/String; = "TEMP "

.field public static final TWO_HOLDER:Ljava/lang/String; = "(?,?)"

.field public static final TYPE_INSERT:I = 0x1

.field public static final TYPE_REPLACE:I = 0x2

.field public static final TYPE_UPDATE:I = 0x3

.field public static final UNIQUE:Ljava/lang/String; = "UNIQUE "

.field public static final UPDATE:Ljava/lang/String; = "UPDATE "

.field public static final VALUES:Ljava/lang/String; = "VALUES"

.field public static final WHERE:Ljava/lang/String; = " WHERE "


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 20
    invoke-static {p0, p1, p2, p3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToManySqlFragment(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildAddColumnSql(Ljava/lang/String;Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 594
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ALTER TABLE "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " ADD COLUMN "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    return-object v0
.end method

.method public static buildColumnsObtainAll(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 80
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PRAGMA table_info("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static buildCreateTable(Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 12

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CREATE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    const-class v1, Lcom/litesuits/orm/db/annotation/Temporary;

    invoke-virtual {p0, v1}, Lcom/litesuits/orm/db/model/EntityTable;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 116
    const-string v1, "TEMP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_0
    const-string v1, "TABLE IF NOT EXISTS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 122
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->assign:Lcom/litesuits/orm/db/enums/AssignType;

    sget-object v4, Lcom/litesuits/orm/db/enums/AssignType;->AUTO_INCREMENT:Lcom/litesuits/orm/db/enums/AssignType;

    if-ne v1, v4, :cond_1

    .line 123
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " INTEGER PRIMARY KEY AUTOINCREMENT "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 125
    :cond_1
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget v4, v4, Lcom/litesuits/orm/db/model/Primarykey;->classType:I

    invoke-static {v4}, Lcom/litesuits/orm/db/utils/DataUtil;->getSQLDataType(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "PRIMARY KEY "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v2

    .line 128
    :goto_1
    iget-object v4, p0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v4}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v4

    const/4 v5, 0x0

    const-string v6, ")"

    if-nez v4, :cond_13

    .line 129
    const-string v4, ","

    if-eqz v1, :cond_3

    .line 130
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    :cond_3
    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v7, v2

    move-object v1, v5

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    if-eqz v7, :cond_5

    .line 136
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_5
    move v7, v3

    .line 140
    :goto_3
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 141
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_6

    .line 143
    const-string v8, " TEXT "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 145
    :cond_6
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/litesuits/orm/db/model/Property;

    iget-object v10, v10, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    .line 146
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/model/Property;

    iget v8, v8, Lcom/litesuits/orm/db/model/Property;->classType:I

    invoke-static {v8}, Lcom/litesuits/orm/db/utils/DataUtil;->getSQLDataType(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    const-class v8, Lcom/litesuits/orm/db/annotation/NotNull;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 149
    const-string v8, "NOT NULL "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    :cond_7
    const-class v8, Lcom/litesuits/orm/db/annotation/Default;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    const-string v11, " "

    if-eqz v8, :cond_8

    .line 152
    const-string v8, "DEFAULT "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    const-class v8, Lcom/litesuits/orm/db/annotation/Default;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/annotation/Default;

    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/Default;->value()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_8
    const-class v8, Lcom/litesuits/orm/db/annotation/Unique;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v8, :cond_9

    .line 157
    const-string v8, "UNIQUE "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    :cond_9
    const-class v8, Lcom/litesuits/orm/db/annotation/Conflict;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v8, :cond_a

    .line 160
    const-string v8, "ON CONFLICT "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    const-class v8, Lcom/litesuits/orm/db/annotation/Conflict;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/annotation/Conflict;

    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/Conflict;->value()Lcom/litesuits/orm/db/enums/Strategy;

    move-result-object v8

    invoke-virtual {v8}, Lcom/litesuits/orm/db/enums/Strategy;->getSql()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    :cond_a
    const-class v8, Lcom/litesuits/orm/db/annotation/Check;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v8, :cond_b

    .line 166
    const-string v8, "CHECK ("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    const-class v8, Lcom/litesuits/orm/db/annotation/Check;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/annotation/Check;

    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/Check;->value()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    const-string v8, ") "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_b
    const-class v8, Lcom/litesuits/orm/db/annotation/Collate;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v8, :cond_c

    .line 172
    const-string v8, "COLLATE "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    const-class v8, Lcom/litesuits/orm/db/annotation/Collate;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/annotation/Collate;

    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/Collate;->value()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_c
    const-class v8, Lcom/litesuits/orm/db/annotation/UniqueCombine;

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/annotation/UniqueCombine;

    if-eqz v8, :cond_4

    if-nez v1, :cond_d

    .line 179
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 181
    :cond_d
    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/UniqueCombine;->value()I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/ArrayList;

    if-nez v10, :cond_e

    .line 183
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 184
    invoke-interface {v8}, Lcom/litesuits/orm/db/annotation/UniqueCombine;->value()I

    move-result v8

    invoke-virtual {v1, v8, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 186
    :cond_e
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_f
    if-eqz v1, :cond_13

    .line 192
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result p0

    move v7, v2

    :goto_4
    if-ge v7, p0, :cond_13

    .line 193
    invoke-virtual {v1, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    .line 194
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-le v9, v3, :cond_12

    .line 195
    const-string v9, ",UNIQUE ("

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v10, v2

    :goto_5
    if-ge v10, v9, :cond_11

    if-eqz v10, :cond_10

    .line 198
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    :cond_10
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 202
    :cond_11
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 207
    :cond_13
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    new-instance p0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static buildDelAllMappingSql(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/MapInfo;
    .locals 7

    .line 620
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p0

    .line 621
    iget-object v0, p0, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 623
    :try_start_0
    new-instance v0, Lcom/litesuits/orm/db/model/MapInfo;

    invoke-direct {v0}, Lcom/litesuits/orm/db/model/MapInfo;-><init>()V

    .line 624
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/litesuits/orm/db/model/MapProperty;

    .line 625
    invoke-static {v2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->getTypeByRelation(Lcom/litesuits/orm/db/model/MapProperty;)Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v2

    .line 627
    invoke-static {p0, v2}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object v3

    .line 628
    new-instance v4, Lcom/litesuits/orm/db/model/MapInfo$MapTable;

    iget-object v5, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iget-object v6, v2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-direct {v4, v3, v5, v6}, Lcom/litesuits/orm/db/model/MapInfo$MapTable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 629
    invoke-virtual {v0, v4}, Lcom/litesuits/orm/db/model/MapInfo;->addTable(Lcom/litesuits/orm/db/model/MapInfo$MapTable;)Z

    .line 632
    invoke-static {p0, v2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingDeleteAllSql(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v2

    .line 633
    invoke-virtual {v0, v2}, Lcom/litesuits/orm/db/model/MapInfo;->addDelOldRelationSQL(Lcom/litesuits/orm/db/assit/SQLStatement;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-object v0

    :catch_0
    move-exception p0

    .line 637
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildDeleteAllSql(Ljava/lang/Class;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    .line 563
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 564
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p0

    .line 565
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DELETE FROM "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    return-object v0
.end method

.method public static buildDeleteSql(Ljava/lang/Class;JJLjava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;JJ",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    .line 574
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 575
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p0

    .line 576
    iget-object v1, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    .line 577
    invoke-static {p5}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object p5, v1

    .line 578
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DELETE FROM "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 579
    iget-object v3, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " WHERE "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " IN (SELECT "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " FROM "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " ORDER BY "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p5, " ASC  LIMIT "

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    return-object v0
.end method

.method public static buildDeleteSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 9

    .line 498
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 500
    :try_start_0
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 501
    iget-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    const-string v4, " WHERE "

    const-string v5, "=?"

    const-string v6, "DELETE FROM "

    if-eqz v2, :cond_0

    .line 502
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v4, v4, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    const/4 v2, 0x1

    .line 503
    new-array v2, v2, [Ljava/lang/String;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v3

    iput-object v2, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    goto/16 :goto_2

    .line 504
    :cond_0
    iget-object v2, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 505
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 506
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 507
    iget-object v4, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/Object;

    .line 509
    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    if-nez v3, :cond_1

    .line 511
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 513
    :cond_1
    const-string v7, " AND "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v7, v3, 0x1

    .line 515
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/litesuits/orm/db/model/Property;

    iget-object v6, v6, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v6, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v4, v3

    move v3, v7

    goto :goto_0

    .line 517
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 518
    iput-object v4, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 521
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return-object v0
.end method

.method public static buildDeleteSql(Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    .line 533
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 535
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x100

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 537
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Object;

    .line 539
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_0

    .line 541
    invoke-static {v5}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    .line 542
    const-string v6, "DELETE FROM "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " WHERE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v7, v7, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " IN "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "?"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 545
    :cond_0
    const-string v6, ",?"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v6, v4, 0x1

    .line 547
    iget-object v7, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v7, v7, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v7, v5}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v2, v4

    move v4, v6

    goto :goto_0

    .line 549
    :cond_1
    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 551
    iput-object v2, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 553
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-object v0
.end method

.method public static buildDropTable(Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 95
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DROP TABLE "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static buildDropTable(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 102
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DROP TABLE "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static buildGetLastRowId(Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 87
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SELECT MAX ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v2, v2, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") FROM "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static buildInsertAllSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 222
    invoke-static {p0, v0, v1, p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;ZILcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildInsertSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1

    const/4 v0, 0x1

    .line 215
    invoke-static {p0, v0, v0, p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;ZILcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method private static buildInsertSql(Ljava/lang/Object;ZILcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 8

    .line 250
    const-string v0, ")"

    const-string v1, "("

    new-instance v2, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v2}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 252
    :try_start_0
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    .line 253
    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x80

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x2

    .line 254
    const-string v6, "INTO "

    if-eq p2, v5, :cond_1

    .line 260
    :try_start_1
    const-string p2, "INSERT "

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_0

    .line 262
    invoke-virtual {p3}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->getAlgorithm()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 256
    :cond_1
    const-string p2, "REPLACE "

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    :goto_0
    iget-object p2, v3, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    iget-object p2, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object p2, p2, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v5, "VALUES"

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "?"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    iget-object p3, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {p3}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result p3

    const/4 v1, 0x1

    if-nez p3, :cond_2

    .line 276
    iget-object p3, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->size()I

    move-result p3

    add-int/2addr p3, v1

    goto :goto_1

    :cond_2
    move p3, v1

    :goto_1
    const/4 v5, 0x0

    if-eqz p1, :cond_3

    .line 280
    new-array p3, p3, [Ljava/lang/Object;

    .line 281
    iget-object v6, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v6, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, p3, v5

    goto :goto_2

    :cond_3
    const/4 p3, 0x0

    move v1, v5

    .line 283
    :goto_2
    iget-object v5, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v5}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 284
    iget-object v3, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 286
    const-string v6, ","

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    const-string v6, ",?"

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4

    .line 290
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/litesuits/orm/db/model/Property;

    iget-object v5, v5, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v5, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, p3, v1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 295
    :cond_5
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    iput-object p3, v2, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 297
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception p0

    .line 299
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_4
    return-object v2
.end method

.method public static buildInsertSqlArgsOnly(Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 308
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 310
    iget-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 311
    iget-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    move v1, v2

    .line 313
    :goto_0
    new-array v1, v1, [Ljava/lang/Object;

    .line 314
    iget-object v3, v0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v3, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 315
    iget-object v3, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v3}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 316
    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/litesuits/orm/db/model/Property;

    add-int/lit8 v4, v2, 0x1

    .line 318
    iget-object v3, v3, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v3, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    move v2, v4

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method private static buildMappingDeleteAllSql(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 737
    invoke-static {p0, p1}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object p0

    .line 738
    new-instance p1, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {p1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DELETE FROM "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildMappingDeleteSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 752
    invoke-static {p1, p2}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object p2

    .line 753
    invoke-static {p2, p0, p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingDeleteSql(Ljava/lang/String;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildMappingDeleteSql(Ljava/lang/String;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 765
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 766
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DELETE FROM "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " WHERE "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "=?"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 767
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildMappingInfo(Ljava/lang/Object;ZLcom/litesuits/orm/db/TableManager;)Lcom/litesuits/orm/db/model/MapInfo;
    .locals 11

    .line 649
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 650
    iget-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_7

    .line 652
    :try_start_0
    iget-object v1, v0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v2

    .line 656
    :cond_0
    new-instance v3, Lcom/litesuits/orm/db/model/MapInfo;

    invoke-direct {v3}, Lcom/litesuits/orm/db/model/MapInfo;-><init>()V

    .line 657
    iget-object v4, v0, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/litesuits/orm/db/model/MapProperty;

    .line 658
    invoke-static {v5}, Lcom/litesuits/orm/db/assit/SQLBuilder;->getTypeByRelation(Lcom/litesuits/orm/db/model/MapProperty;)Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v6

    .line 660
    invoke-static {v0, v6}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object v7

    .line 661
    new-instance v8, Lcom/litesuits/orm/db/model/MapInfo$MapTable;

    iget-object v9, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iget-object v10, v6, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-direct {v8, v7, v9, v10}, Lcom/litesuits/orm/db/model/MapInfo$MapTable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    invoke-virtual {v3, v8}, Lcom/litesuits/orm/db/model/MapInfo;->addTable(Lcom/litesuits/orm/db/model/MapInfo$MapTable;)Z

    .line 663
    iget-object v7, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iget-object v8, v6, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p2, v7, v8}, Lcom/litesuits/orm/db/TableManager;->isSQLMapTableCreated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 665
    invoke-static {v1, v0, v6}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingDeleteSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v7

    .line 666
    invoke-virtual {v3, v7}, Lcom/litesuits/orm/db/model/MapInfo;->addDelOldRelationSQL(Lcom/litesuits/orm/db/assit/SQLStatement;)Z

    :cond_2
    if-eqz p1, :cond_1

    .line 671
    iget-object v7, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v7, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 673
    invoke-virtual {v5}, Lcom/litesuits/orm/db/model/MapProperty;->isToMany()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 676
    instance-of v5, v7, Ljava/util/Collection;

    if-eqz v5, :cond_3

    .line 677
    check-cast v7, Ljava/util/Collection;

    invoke-static {v1, v0, v6, v7}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToManySql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    goto :goto_1

    .line 680
    :cond_3
    instance-of v5, v7, [Ljava/lang/Object;

    if-eqz v5, :cond_4

    .line 681
    check-cast v7, [Ljava/lang/Object;

    check-cast v7, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-static {v1, v0, v6, v5}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToManySql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    .line 689
    :goto_1
    invoke-static {v5}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 690
    invoke-virtual {v3, v5}, Lcom/litesuits/orm/db/model/MapInfo;->addNewRelationSQL(Ljava/util/ArrayList;)Z

    goto :goto_0

    .line 686
    :cond_4
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "OneToMany and ManyToMany Relation, You must use array or collection object"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 696
    :cond_5
    invoke-static {v1, v0, v6, v7}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToOneSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 698
    invoke-virtual {v3, v5}, Lcom/litesuits/orm/db/model/MapInfo;->addNewRelationSQL(Lcom/litesuits/orm/db/assit/SQLStatement;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_6
    return-object v3

    :catch_0
    move-exception p0

    .line 706
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    return-object v2
.end method

.method public static buildMappingToManySql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Lcom/litesuits/orm/db/model/EntityTable;",
            "Lcom/litesuits/orm/db/model/EntityTable;",
            "Ljava/util/Collection<",
            "TT;>;)",
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/assit/SQLStatement;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 780
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 782
    new-instance v1, Lcom/litesuits/orm/db/assit/SQLBuilder$1;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLBuilder$1;-><init>(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V

    const/16 p0, 0x1f3

    invoke-static {p3, p0, v1}, Lcom/litesuits/orm/db/assit/CollSpliter;->split(Ljava/util/Collection;ILcom/litesuits/orm/db/assit/CollSpliter$Spliter;)I

    return-object v0
.end method

.method private static buildMappingToManySqlFragment(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lcom/litesuits/orm/db/model/EntityTable;",
            "Lcom/litesuits/orm/db/model/EntityTable;",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 803
    invoke-static {p1, p2}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object v0

    .line 804
    invoke-static {p3}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 806
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x80

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 807
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 808
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 809
    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v3, 0x1

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 810
    iget-object v5, p2, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v5, v4}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    if-eqz v3, :cond_1

    .line 813
    const-string v3, "(?,?)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    goto :goto_1

    .line 816
    :cond_1
    const-string v5, ",(?,?)"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 818
    :goto_1
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 819
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 823
    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    .line 824
    invoke-static {p0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty([Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 825
    new-instance p3, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {p3}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 826
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "REPLACE INTO "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p2, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")VALUES"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 827
    iput-object p0, p3, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object p3

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildMappingToOneSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 840
    iget-object v0, p2, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v0, p3}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 842
    invoke-static {p1, p2}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object v0

    .line 843
    invoke-static {v0, p0, p3, p1, p2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToOneSql(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildMappingToOneSql(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 856
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 857
    const-string v1, "INSERT INTO "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p3, p3, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, ","

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p3, p4, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, ")VALUES(?,?)"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 861
    new-instance p0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 862
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 863
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static buildQueryMapEntitySql(Lcom/litesuits/orm/db/model/EntityTable;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 943
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 944
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SELECT * FROM "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " WHERE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object p0, p0, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "=?"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    const/4 p0, 0x1

    .line 945
    new-array p0, p0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, v1

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object v0
.end method

.method public static buildQueryRelationSql(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 931
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 932
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SELECT * FROM "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " WHERE "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "=?"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    const/4 p0, 0x1

    .line 934
    new-array p0, p0, [Ljava/lang/String;

    const/4 p1, 0x0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p0, p1

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object v0
.end method

.method public static buildQueryRelationSql(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/lang/Class;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 875
    invoke-static {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildQueryRelationSql(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;Ljava/util/List;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method private static buildQueryRelationSql(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;Ljava/util/List;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/lang/Class;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/litesuits/orm/db/assit/SQLStatement;"
        }
    .end annotation

    .line 885
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 886
    invoke-static {p1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 887
    new-instance v2, Lcom/litesuits/orm/db/assit/QueryBuilder;

    invoke-direct {v2, p0}, Lcom/litesuits/orm/db/assit/QueryBuilder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v2, p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->queryMappingInfo(Ljava/lang/Class;)Lcom/litesuits/orm/db/assit/QueryBuilder;

    move-result-object p0

    .line 888
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 890
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v2

    const-string v3, "?"

    const-string v4, ",?"

    const-string v5, ")"

    const/4 v6, 0x0

    const-string v7, " IN ("

    if-nez v2, :cond_2

    .line 891
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 892
    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 893
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    move v8, v6

    :goto_0
    if-ge v8, v0, :cond_1

    if-nez v8, :cond_0

    .line 895
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 897
    :cond_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 900
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 901
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    .line 903
    :goto_2
    invoke-static {p3}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_6

    if-nez v2, :cond_3

    .line 905
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_3

    .line 907
    :cond_3
    const-string p2, " AND "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 910
    :goto_3
    iget-object p2, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 911
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    :goto_4
    if-ge v6, p2, :cond_5

    if-nez v6, :cond_4

    .line 913
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 915
    :cond_4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 918
    :cond_5
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 919
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_6
    if-eqz v2, :cond_7

    .line 922
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    new-array p3, p3, [Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->where(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;

    .line 924
    :cond_7
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/QueryBuilder;->createStatement()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildReplaceAllSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 236
    invoke-static {p0, v2, v0, v1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;ZILcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildReplaceSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 229
    invoke-static {p0, v2, v0, v1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;ZILcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildTableObtainAll()Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 73
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    const-string v1, "SELECT * FROM sqlite_master WHERE type=\'table\' ORDER BY name"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static buildUpdateAllSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1

    const/4 v0, 0x0

    .line 335
    invoke-static {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;Z)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method public static buildUpdateSql(Lcom/litesuits/orm/db/assit/WhereBuilder;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 7

    .line 449
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 451
    :try_start_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->getTableClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 452
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x80

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 453
    const-string v3, "UPDATE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    .line 455
    invoke-virtual {p2}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->getAlgorithm()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    :cond_0
    iget-object p2, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    const-string p2, " SET "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4

    .line 461
    invoke-virtual {p1}, Lcom/litesuits/orm/db/model/ColumnsValue;->checkColumns()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 462
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->getWhereArgs()[Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 464
    iget-object v1, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v1, v1

    array-length v3, p2

    add-int/2addr v1, v3

    new-array v1, v1, [Ljava/lang/Object;

    goto :goto_0

    .line 466
    :cond_1
    iget-object v1, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/Object;

    :goto_0
    const/4 v3, 0x0

    move v4, v3

    .line 469
    :goto_1
    iget-object v5, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_3

    if-lez v4, :cond_2

    .line 471
    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    :cond_2
    iget-object v5, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "=?"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    iget-object v5, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {p1, v5}, Lcom/litesuits/orm/db/model/ColumnsValue;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_5

    .line 477
    array-length p1, p2

    :goto_2
    if-ge v3, p1, :cond_5

    aget-object v5, p2, v3

    add-int/lit8 v6, v4, 0x1

    .line 478
    aput-object v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_2

    .line 482
    :cond_4
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->getWhereArgs()[Ljava/lang/Object;

    move-result-object v1

    .line 484
    :cond_5
    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->createWhereString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 486
    iput-object v1, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    .line 488
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-object v0
.end method

.method public static buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1

    const/4 v0, 0x1

    .line 328
    invoke-static {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;Z)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p0

    return-object p0
.end method

.method private static buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;Z)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 11

    .line 349
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 351
    :try_start_0
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 352
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x80

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 353
    const-string v3, "UPDATE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    .line 355
    invoke-virtual {p2}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->getAlgorithm()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    :cond_0
    iget-object p2, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    const-string p2, " SET "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 362
    const-string p2, ","

    const-string v3, "=?"

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz p1, :cond_5

    :try_start_1
    invoke-virtual {p1}, Lcom/litesuits/orm/db/model/ColumnsValue;->checkColumns()Z

    move-result v7

    if-eqz v7, :cond_5

    if-eqz p3, :cond_1

    .line 364
    iget-object v6, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v6, v6

    add-int/2addr v6, v4

    .line 365
    new-array v7, v6, [Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-object v7, v6

    move v6, v4

    .line 367
    :goto_0
    iget-object v8, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v8, v8

    if-ge v5, v8, :cond_4

    if-lez v5, :cond_2

    .line 369
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    :cond_2
    iget-object v8, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v8, v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_3

    .line 373
    iget-object v8, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v8, v8, v5

    invoke-virtual {p1, v8}, Lcom/litesuits/orm/db/model/ColumnsValue;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v7, v5

    if-nez v8, :cond_3

    .line 375
    iget-object v8, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    iget-object v9, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v9, v9, v5

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/model/Property;

    iget-object v8, v8, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v8, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v7, v5

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    move p1, v6

    move-object v6, v7

    goto :goto_3

    .line 379
    :cond_5
    iget-object p1, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result p1

    if-nez p1, :cond_a

    if-eqz p3, :cond_6

    .line 381
    iget-object p1, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    add-int/2addr p1, v4

    .line 382
    new-array v6, p1, [Ljava/lang/Object;

    move-object v10, v6

    move v6, p1

    move-object p1, v10

    goto :goto_1

    :cond_6
    move-object p1, v6

    move v6, v4

    .line 384
    :goto_1
    iget-object v7, v1, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    if-lez v5, :cond_7

    .line 386
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    :cond_7
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_8

    .line 390
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/litesuits/orm/db/model/Property;

    iget-object v8, v8, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v8, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, p1, v5

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_9
    move v10, v6

    move-object v6, p1

    move p1, v10

    goto :goto_3

    :cond_a
    if-eqz p3, :cond_b

    .line 395
    new-array v6, v4, [Ljava/lang/Object;

    :cond_b
    move p1, v4

    :goto_3
    if-eqz p3, :cond_c

    sub-int/2addr p1, v4

    .line 398
    iget-object p2, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {p2, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, v6, p1

    .line 400
    :cond_c
    const-string p0, " WHERE "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object p1, p1, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 402
    iput-object v6, v0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception p0

    .line 404
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_4
    return-object v0
.end method

.method public static buildUpdateSqlArgsOnly(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;)[Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 413
    invoke-static {p0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    .line 417
    invoke-virtual {p1}, Lcom/litesuits/orm/db/model/ColumnsValue;->checkColumns()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 418
    iget-object v3, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v3, v3

    add-int/2addr v3, v1

    .line 419
    new-array v4, v3, [Ljava/lang/Object;

    .line 420
    :goto_0
    iget-object v5, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_3

    .line 421
    iget-object v5, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {p1, v5}, Lcom/litesuits/orm/db/model/ColumnsValue;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v4, v2

    if-nez v5, :cond_0

    .line 423
    iget-object v5, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    iget-object v6, p1, Lcom/litesuits/orm/db/model/ColumnsValue;->columns:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v5, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/litesuits/orm/db/model/Property;

    iget-object v5, v5, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v5, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v4, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 426
    :cond_1
    iget-object p1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 427
    iget-object p1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    add-int v3, v1, p1

    .line 428
    new-array v4, v3, [Ljava/lang/Object;

    .line 429
    iget-object p1, v0, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 430
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/litesuits/orm/db/model/Property;

    iget-object v5, v5, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v5, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v4, v2

    add-int/2addr v2, v1

    goto :goto_1

    .line 434
    :cond_2
    new-array v4, v1, [Ljava/lang/Object;

    move v3, v1

    :cond_3
    sub-int/2addr v3, v1

    .line 436
    iget-object p1, v0, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {p1, p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, v4, v3

    return-object v4
.end method

.method private static getTypeByRelation(Lcom/litesuits/orm/db/model/MapProperty;)Ljava/lang/Class;
    .locals 2

    .line 714
    invoke-virtual {p0}, Lcom/litesuits/orm/db/model/MapProperty;->isToMany()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 715
    iget-object v0, p0, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 716
    invoke-static {v0}, Lcom/litesuits/orm/db/utils/ClassUtil;->isCollection(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 717
    iget-object p0, p0, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getGenericType(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 718
    :cond_0
    invoke-static {v0}, Lcom/litesuits/orm/db/utils/ClassUtil;->isArray(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 719
    iget-object p0, p0, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {p0}, Lcom/litesuits/orm/db/utils/FieldUtil;->getComponentType(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 721
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "OneToMany and ManyToMany Relation, you must use collection or array object"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 725
    :cond_2
    iget-object p0, p0, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    :goto_0
    return-object p0
.end method
