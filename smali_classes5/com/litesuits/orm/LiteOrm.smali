.class public abstract Lcom/litesuits/orm/LiteOrm;
.super Landroid/database/sqlite/SQLiteClosable;
.source "LiteOrm.java"

# interfaces
.implements Lcom/litesuits/orm/db/DataBase;


# static fields
.field public static final TAG:Ljava/lang/String; = "LiteOrm"


# instance fields
.field protected mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

.field protected mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

.field protected mTableManager:Lcom/litesuits/orm/db/TableManager;

.field protected otherDatabase:Lcom/litesuits/orm/LiteOrm;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>(Lcom/litesuits/orm/LiteOrm;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Landroid/database/sqlite/SQLiteClosable;-><init>()V

    .line 59
    iget-object v0, p1, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    iput-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    .line 60
    iget-object v0, p1, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iput-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    .line 61
    iget-object v0, p1, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iput-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    .line 62
    iput-object p1, p0, Lcom/litesuits/orm/LiteOrm;->otherDatabase:Lcom/litesuits/orm/LiteOrm;

    return-void
.end method

.method protected constructor <init>(Lcom/litesuits/orm/db/DataBaseConfig;)V
    .locals 1

    .line 65
    invoke-direct {p0}, Landroid/database/sqlite/SQLiteClosable;-><init>()V

    .line 66
    iget-object v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    .line 67
    iget-object v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 68
    const-string v0, "liteorm.db"

    iput-object v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    .line 70
    :cond_0
    iget v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    if-gtz v0, :cond_1

    const/4 v0, 0x1

    .line 71
    iput v0, p1, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    .line 73
    :cond_1
    iput-object p1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    .line 74
    iget-boolean p1, p1, Lcom/litesuits/orm/db/DataBaseConfig;->debugged:Z

    invoke-virtual {p0, p1}, Lcom/litesuits/orm/LiteOrm;->setDebugged(Z)V

    .line 75
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->openOrCreateDatabase()Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method private initDatabasePath(Ljava/lang/String;)V
    .locals 4

    .line 91
    sget-object v0, Lcom/litesuits/orm/LiteOrm;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "create  database path: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object p1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object p1, p1, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v1, v1, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "context database path: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 95
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 96
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    .line 97
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create database, parent file mkdirs: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  path:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private keepMapping(Ljava/util/Collection;Ljava/util/Collection;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TE;>;",
            "Ljava/util/Collection<",
            "TT;>;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 419
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 420
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 421
    invoke-static {v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v2

    .line 422
    invoke-static {v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    .line 423
    iget-object v4, v2, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    if-eqz v4, :cond_11

    .line 424
    iget-object v4, v2, Lcom/litesuits/orm/db/model/EntityTable;->mappingList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/litesuits/orm/db/model/MapProperty;

    .line 426
    iget-object v6, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    .line 427
    invoke-virtual {v5}, Lcom/litesuits/orm/db/model/MapProperty;->isToMany()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 429
    invoke-static {v6}, Lcom/litesuits/orm/db/utils/ClassUtil;->isCollection(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 430
    iget-object v6, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v6}, Lcom/litesuits/orm/db/utils/FieldUtil;->getGenericType(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object v6

    goto :goto_0

    .line 431
    :cond_1
    invoke-virtual {v6}, Ljava/lang/Class;->isArray()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 432
    iget-object v6, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v6}, Lcom/litesuits/orm/db/utils/FieldUtil;->getComponentType(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object v6

    goto :goto_0

    .line 434
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "OneToMany and ManyToMany Relation, Must use collection or array object"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    if-ne v6, v1, :cond_0

    .line 441
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 442
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 444
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_4
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 446
    iget-object v11, v2, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v11, v11, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v11, v10}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 448
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 449
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 453
    :cond_5
    invoke-virtual {p0, v0, v1, v7}, Lcom/litesuits/orm/LiteOrm;->queryRelation(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v7

    .line 454
    invoke-static {v7}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 455
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 457
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 459
    iget-object v1, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, v0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 461
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 465
    :cond_7
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 466
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/litesuits/orm/db/model/RelationKey;

    .line 467
    iget-object v2, v1, Lcom/litesuits/orm/db/model/RelationKey;->key1:Ljava/lang/String;

    invoke-virtual {v8, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 468
    iget-object v1, v1, Lcom/litesuits/orm/db/model/RelationKey;->key2:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v2, :cond_8

    if-eqz v1, :cond_8

    .line 470
    invoke-virtual {v5}, Lcom/litesuits/orm/db/model/MapProperty;->isToMany()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 472
    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    if-nez v3, :cond_9

    .line 474
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 475
    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    :cond_9
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 479
    :cond_a
    iget-object v3, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v3, v2, v1}, Lcom/litesuits/orm/db/utils/FieldUtil;->set(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 484
    :cond_b
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result p1

    if-nez p1, :cond_10

    .line 485
    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 486
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 487
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    .line 488
    invoke-static {v6}, Lcom/litesuits/orm/db/utils/ClassUtil;->isCollection(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 489
    iget-object v1, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, v0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    if-nez v1, :cond_d

    .line 491
    iget-object v1, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, v0, p2}, Lcom/litesuits/orm/db/utils/FieldUtil;->set(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    .line 493
    :cond_d
    invoke-interface {v1, p2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_4

    .line 495
    :cond_e
    invoke-static {v6}, Lcom/litesuits/orm/db/utils/ClassUtil;->isArray(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 496
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-static {v6, v1}, Lcom/litesuits/orm/db/utils/ClassUtil;->newArray(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    .line 497
    invoke-interface {p2, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 498
    iget-object p2, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {p2, v0}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/Object;

    check-cast p2, [Ljava/lang/Object;

    if-nez p2, :cond_f

    .line 500
    iget-object p2, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {p2, v0, v1}, Lcom/litesuits/orm/db/utils/FieldUtil;->set(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    .line 502
    :cond_f
    invoke-static {p2, v1}, Lcom/litesuits/orm/db/utils/DataUtil;->concat([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    .line 503
    iget-object v1, v5, Lcom/litesuits/orm/db/model/MapProperty;->field:Ljava/lang/reflect/Field;

    invoke-static {v1, v0, p2}, Lcom/litesuits/orm/db/utils/FieldUtil;->set(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_10
    const/4 p1, 0x1

    return p1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public static newCascadeInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/litesuits/orm/LiteOrm;
    .locals 1

    .line 130
    new-instance v0, Lcom/litesuits/orm/db/DataBaseConfig;

    invoke-direct {v0, p0, p1}, Lcom/litesuits/orm/db/DataBaseConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/litesuits/orm/LiteOrm;->newCascadeInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized newCascadeInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;
    .locals 1

    const-class v0, Lcom/litesuits/orm/LiteOrm;

    monitor-enter v0

    .line 140
    :try_start_0
    invoke-static {p0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;->newInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static newSingleInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/litesuits/orm/LiteOrm;
    .locals 1

    .line 109
    new-instance v0, Lcom/litesuits/orm/db/DataBaseConfig;

    invoke-direct {v0, p0, p1}, Lcom/litesuits/orm/db/DataBaseConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/litesuits/orm/LiteOrm;->newSingleInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized newSingleInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;
    .locals 1

    const-class v0, Lcom/litesuits/orm/LiteOrm;

    monitor-enter v0

    .line 119
    :try_start_0
    invoke-static {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->newInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static releaseMemory()I
    .locals 1

    .line 412
    invoke-static {}, Landroid/database/sqlite/SQLiteDatabase;->releaseMemory()I

    move-result v0

    return v0
.end method


# virtual methods
.method public abstract cascade()Lcom/litesuits/orm/LiteOrm;
.end method

.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 382
    :try_start_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 383
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public createSQLStatement(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 1

    .line 224
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v0, p1, p2}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public deleteDatabase()Z
    .locals 4

    .line 340
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->justRelease()V

    .line 342
    sget-object v1, Lcom/litesuits/orm/LiteOrm;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "data has cleared. delete Database path: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/litesuits/orm/LiteOrm;->deleteDatabase(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public deleteDatabase(Ljava/io/File;)Z
    .locals 5

    .line 348
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 353
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v1

    .line 354
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-journal"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    or-int/2addr v1, v2

    .line 355
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-shm"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    or-int/2addr v1, v2

    .line 356
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-wal"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    or-int/2addr v1, v2

    .line 358
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 360
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "-mj"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 361
    new-instance v3, Lcom/litesuits/orm/LiteOrm$2;

    invoke-direct {v3, p0, p1}, Lcom/litesuits/orm/LiteOrm$2;-><init>(Lcom/litesuits/orm/LiteOrm;Ljava/lang/String;)V

    .line 367
    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    array-length v2, p1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p1, v3

    .line 368
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    or-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 375
    :cond_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return v1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    .line 351
    :cond_1
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "file must not be null"

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 373
    :goto_1
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 375
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return v0

    :goto_2
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1
.end method

.method public dropTable(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 251
    invoke-static {p1, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object p1

    iget-object p1, p1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/litesuits/orm/LiteOrm;->dropTable(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public dropTable(Ljava/lang/Object;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 246
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/litesuits/orm/LiteOrm;->dropTable(Ljava/lang/Class;)Z

    move-result p1

    return p1
.end method

.method public dropTable(Ljava/lang/String;)Z
    .locals 1

    .line 256
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    .line 258
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDropTable(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execute(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 260
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 262
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    const/4 p1, 0x0

    return p1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1
.end method

.method public execute(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;)Z
    .locals 0

    .line 229
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    if-eqz p2, :cond_0

    .line 232
    :try_start_0
    invoke-virtual {p2, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execute(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 235
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 237
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1

    :cond_0
    :goto_1
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    const/4 p1, 0x0

    return p1
.end method

.method public getDataBaseConfig()Lcom/litesuits/orm/db/DataBaseConfig;
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    return-object v0
.end method

.method public declared-synchronized getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    monitor-enter p0

    .line 309
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getSQLiteHelper()Lcom/litesuits/orm/db/assit/SQLiteHelper;
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    return-object v0
.end method

.method public getTableManager()Lcom/litesuits/orm/db/TableManager;
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    return-object v0
.end method

.method public declared-synchronized getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    monitor-enter p0

    .line 314
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected justRelease()V
    .locals 2

    .line 394
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 395
    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 396
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->close()V

    .line 397
    iput-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    if-eqz v0, :cond_1

    .line 400
    invoke-virtual {v0}, Lcom/litesuits/orm/db/TableManager;->release()V

    .line 401
    iput-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    :cond_1
    return-void
.end method

.method public mapping(Ljava/util/Collection;Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TE;>;",
            "Ljava/util/Collection<",
            "TT;>;)Z"
        }
    .end annotation

    .line 207
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {p2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 210
    :cond_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    .line 212
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/litesuits/orm/LiteOrm;->keepMapping(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v0

    invoke-direct {p0, p2, p1}, Lcom/litesuits/orm/LiteOrm;->keepMapping(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    or-int/2addr p1, v0

    .line 216
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return v1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1

    :cond_1
    :goto_1
    return v1
.end method

.method protected onAllReferencesReleased()V
    .locals 0

    .line 390
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->justRelease()V

    return-void
.end method

.method public openOrCreateDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 7

    .line 80
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v0, v0, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/litesuits/orm/LiteOrm;->initDatabasePath(Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->justRelease()V

    .line 84
    :cond_0
    new-instance v0, Lcom/litesuits/orm/db/assit/SQLiteHelper;

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v1, v1, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v3, v1, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget v5, v1, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v6, v1, Lcom/litesuits/orm/db/DataBaseConfig;->onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/litesuits/orm/db/assit/SQLiteHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;)V

    iput-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    .line 86
    new-instance v0, Lcom/litesuits/orm/db/TableManager;

    iget-object v1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v1, v1, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    iget-object v2, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v2}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/litesuits/orm/db/TableManager;-><init>(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    iput-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    .line 87
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public openOrCreateDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    .line 334
    iget-object p1, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object p1, p1, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iget-object v0, v0, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 335
    invoke-static {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    return-object p1
.end method

.method public queryCount(Lcom/litesuits/orm/db/assit/QueryBuilder;)J
    .locals 2

    .line 275
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    .line 277
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->getTableName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 278
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 279
    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->createStatementForCount()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 280
    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->queryForLong(Landroid/database/sqlite/SQLiteDatabase;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    const-wide/16 v0, 0x0

    return-wide v0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 285
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 287
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    const-wide/16 v0, -0x1

    return-wide v0

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1
.end method

.method public queryCount(Ljava/lang/Class;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)J"
        }
    .end annotation

    .line 270
    new-instance v0, Lcom/litesuits/orm/db/assit/QueryBuilder;

    invoke-direct {v0, p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/litesuits/orm/LiteOrm;->queryCount(Lcom/litesuits/orm/db/assit/QueryBuilder;)J

    move-result-wide v0

    return-wide v0
.end method

.method public queryRelation(Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/lang/Class;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/litesuits/orm/db/model/RelationKey;",
            ">;"
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    .line 170
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 172
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v5

    .line 173
    invoke-static {p2}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v6

    .line 174
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v1, v5, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    iget-object v2, v6, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/litesuits/orm/db/TableManager;->isSQLMapTableCreated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    new-instance v9, Lcom/litesuits/orm/LiteOrm$1;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lcom/litesuits/orm/LiteOrm$1;-><init>(Lcom/litesuits/orm/LiteOrm;Ljava/lang/Class;Ljava/lang/Class;Ljava/util/List;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V

    const/16 p1, 0x3e7

    invoke-static {p3, p1, v9}, Lcom/litesuits/orm/db/assit/CollSpliter;->split(Ljava/util/Collection;ILcom/litesuits/orm/db/assit/CollSpliter$Spliter;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 198
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return-object v8

    :goto_1
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1
.end method

.method public setDebugged(Z)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mConfig:Lcom/litesuits/orm/db/DataBaseConfig;

    iput-boolean p1, v0, Lcom/litesuits/orm/db/DataBaseConfig;->debugged:Z

    .line 164
    sput-boolean p1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    return-void
.end method

.method public abstract single()Lcom/litesuits/orm/LiteOrm;
.end method

.method public update(Lcom/litesuits/orm/db/assit/WhereBuilder;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 1

    .line 294
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->acquireReference()V

    .line 296
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 297
    invoke-static {p1, p2, p3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Lcom/litesuits/orm/db/assit/WhereBuilder;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 298
    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execUpdate(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 300
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 302
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    const/4 p1, -0x1

    return p1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/LiteOrm;->releaseReference()V

    throw p1
.end method
