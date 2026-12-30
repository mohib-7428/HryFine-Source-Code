.class public final Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;
.super Lcom/litesuits/orm/LiteOrm;
.source "SingleSQLiteImpl.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "SingleSQLiteImpl"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>(Lcom/litesuits/orm/LiteOrm;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/litesuits/orm/LiteOrm;-><init>(Lcom/litesuits/orm/LiteOrm;)V

    return-void
.end method

.method private constructor <init>(Lcom/litesuits/orm/db/DataBaseConfig;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/litesuits/orm/LiteOrm;-><init>(Lcom/litesuits/orm/db/DataBaseConfig;)V

    return-void
.end method

.method public static declared-synchronized newInstance(Lcom/litesuits/orm/db/DataBaseConfig;)Lcom/litesuits/orm/LiteOrm;
    .locals 2

    const-class v0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;

    monitor-enter v0

    .line 36
    :try_start_0
    new-instance v1, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;

    invoke-direct {v1, p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;-><init>(Lcom/litesuits/orm/db/DataBaseConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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


# virtual methods
.method public cascade()Lcom/litesuits/orm/LiteOrm;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->otherDatabase:Lcom/litesuits/orm/LiteOrm;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;

    invoke-direct {v0, p0}, Lcom/litesuits/orm/db/impl/CascadeSQLiteImpl;-><init>(Lcom/litesuits/orm/LiteOrm;)V

    iput-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->otherDatabase:Lcom/litesuits/orm/LiteOrm;

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->otherDatabase:Lcom/litesuits/orm/LiteOrm;

    return-object v0
.end method

.method public delete(Lcom/litesuits/orm/db/assit/WhereBuilder;)I
    .locals 2

    .line 245
    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/WhereBuilder;->getTableClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 246
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 250
    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/WhereBuilder;->createStatementDelete()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDelete(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 252
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 254
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    :cond_0
    :goto_1
    const/4 p1, -0x1

    return p1
.end method

.method public delete(Ljava/lang/Class;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)I"
        }
    .end annotation

    .line 203
    invoke-virtual {p0, p1}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->deleteAll(Ljava/lang/Class;)I

    move-result p1

    return p1
.end method

.method public delete(Ljava/lang/Class;JJLjava/lang/String;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;JJ",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 283
    invoke-static {p1, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 284
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 285
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_2

    cmp-long v1, p4, p2

    if-ltz v1, :cond_2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x1

    sub-long/2addr p2, v0

    :cond_0
    move-wide v1, p2

    const-wide/32 p2, 0x7fffffff

    cmp-long p2, p4, p2

    if-nez p2, :cond_1

    const-wide/16 p2, -0x1

    move-wide v3, p2

    goto :goto_0

    :cond_1
    sub-long/2addr p4, v1

    move-wide v3, p4

    :goto_0
    move-object v0, p1

    move-object v5, p6

    .line 292
    :try_start_0
    invoke-static/range {v0 .. v5}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDeleteSql(Ljava/lang/Class;JJLjava/lang/String;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 293
    iget-object p2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {p2}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    .line 294
    invoke-virtual {p1, p2}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDelete(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    .line 287
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string/jumbo p2, "start must >=0 and smaller than end"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 296
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 298
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_2

    :goto_1
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    :cond_3
    :goto_2
    const/4 p1, -0x1

    return p1
.end method

.method public delete(Ljava/lang/Class;Lcom/litesuits/orm/db/assit/WhereBuilder;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/litesuits/orm/db/assit/WhereBuilder;",
            ")I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 240
    invoke-virtual {p0, p2}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->delete(Lcom/litesuits/orm/db/assit/WhereBuilder;)I

    move-result p1

    return p1
.end method

.method public delete(Ljava/lang/Object;)I
    .locals 2

    .line 186
    invoke-static {p1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 187
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 191
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDeleteSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDelete(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 193
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 195
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    :cond_0
    :goto_1
    const/4 p1, -0x1

    return p1
.end method

.method public delete(Ljava/util/Collection;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;)I"
        }
    .end annotation

    .line 208
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 210
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 212
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 215
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 217
    :try_start_1
    new-instance v1, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;

    invoke-direct {v1, p0, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl$1;-><init>(Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;Landroid/database/sqlite/SQLiteDatabase;)V

    const/16 v2, 0x3e7

    invoke-static {p1, v2, v1}, Lcom/litesuits/orm/db/assit/CollSpliter;->split(Ljava/util/Collection;ILcom/litesuits/orm/db/assit/CollSpliter$Spliter;)I

    move-result p1

    .line 222
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 224
    :try_start_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 232
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    .line 224
    :try_start_3
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 232
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 230
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :goto_1
    const/4 p1, -0x1

    return p1

    .line 232
    :goto_2
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public deleteAll(Ljava/lang/Class;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 262
    invoke-static {p1, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 263
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 264
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 267
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildDeleteAllSql(Ljava/lang/Class;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 268
    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDelete(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 272
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 270
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 272
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    :cond_0
    :goto_1
    const/4 p1, -0x1

    return p1
.end method

.method public insert(Ljava/util/Collection;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p0, p1, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->insert(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I

    move-result p1

    return p1
.end method

.method public insert(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/litesuits/orm/db/model/ConflictAlgorithm;",
            ")I"
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 115
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 117
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 118
    invoke-static {v1, p2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertAllSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p2

    .line 119
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v2, v0, v1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 120
    invoke-virtual {p2, v0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsertCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 123
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    const/4 p1, -0x1

    return p1

    .line 125
    :goto_2
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public insert(Ljava/lang/Object;)J
    .locals 2

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, p1, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->insert(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)J

    move-result-wide v0

    return-wide v0
.end method

.method public insert(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)J
    .locals 2

    .line 93
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 96
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v1, v0, p1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 97
    invoke-static {p1, p2}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildInsertSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p2

    invoke-virtual {p2, v0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsert(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return-wide p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 99
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    const-wide/16 p1, -0x1

    return-wide p1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public query(Lcom/litesuits/orm/db/assit/QueryBuilder;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;)",
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation

    .line 311
    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->getQueryClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 312
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v0, v0, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 313
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 315
    :try_start_0
    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->createStatement()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v1}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->getQueryClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->query(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 317
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    .line 320
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method public query(Ljava/lang/Class;)Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation

    .line 306
    new-instance v0, Lcom/litesuits/orm/db/assit/QueryBuilder;

    invoke-direct {v0, p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->query(Lcom/litesuits/orm/db/assit/QueryBuilder;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public queryById(JLjava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 326
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->queryById(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public queryById(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 331
    invoke-static {p2, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 332
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    iget-object v3, v1, Lcom/litesuits/orm/db/model/EntityTable;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/litesuits/orm/db/TableManager;->isSQLTableCreated(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 333
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 335
    :try_start_0
    new-instance v2, Lcom/litesuits/orm/db/assit/QueryBuilder;

    invoke-direct {v2, p2}, Lcom/litesuits/orm/db/assit/QueryBuilder;-><init>(Ljava/lang/Class;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v1, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    iget-object v1, v1, Lcom/litesuits/orm/db/model/Primarykey;->column:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "=?"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    aput-object p1, v3, v0

    invoke-virtual {v2, v1, v3}, Lcom/litesuits/orm/db/assit/QueryBuilder;->where(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->createStatement()Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    .line 338
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v1}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Lcom/litesuits/orm/db/assit/SQLStatement;->query(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object p1

    .line 339
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 340
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return-object p1

    :cond_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public save(Ljava/util/Collection;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;)I"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 71
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 73
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 74
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v2, v0, v1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 75
    invoke-static {v1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildReplaceAllSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v1

    .line 76
    invoke-virtual {v1, v0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsertCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 79
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    const/4 p1, -0x1

    return p1

    .line 81
    :goto_2
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public save(Ljava/lang/Object;)J
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 56
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v1, v0, p1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 58
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildReplaceSql(Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsert(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return-wide v0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 60
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    const-wide/16 v0, -0x1

    return-wide v0

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public single()Lcom/litesuits/orm/LiteOrm;
    .locals 0

    return-object p0
.end method

.method public update(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, p1, v0, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->update(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I

    move-result p1

    return p1
.end method

.method public update(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 2

    .line 142
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 144
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 145
    iget-object v1, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v1, v0, p1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 146
    invoke-static {p1, p2, p3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execUpdate(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 148
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 150
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    const/4 p1, -0x1

    return p1

    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public update(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 1

    const/4 v0, 0x0

    .line 137
    invoke-virtual {p0, p1, v0, p2}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->update(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I

    move-result p1

    return p1
.end method

.method public update(Ljava/util/Collection;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 157
    invoke-virtual {p0, p1, v0, v0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->update(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I

    move-result p1

    return p1
.end method

.method public update(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/litesuits/orm/db/model/ColumnsValue;",
            "Lcom/litesuits/orm/db/model/ConflictAlgorithm;",
            ")I"
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->acquireReference()V

    .line 169
    :try_start_0
    invoke-static {p1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 170
    iget-object v0, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mHelper:Lcom/litesuits/orm/db/assit/SQLiteHelper;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/SQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 171
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 172
    iget-object v2, p0, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->mTableManager:Lcom/litesuits/orm/db/TableManager;

    invoke-virtual {v2, v0, v1}, Lcom/litesuits/orm/db/TableManager;->checkOrCreateTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    .line 173
    invoke-static {v1, p2, p3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateAllSql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p3

    .line 174
    invoke-virtual {p3, v0, p1, p2}, Lcom/litesuits/orm/db/assit/SQLStatement;->execUpdateCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 179
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    return p1

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 177
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    const/4 p1, -0x1

    return p1

    .line 179
    :goto_2
    invoke-virtual {p0}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->releaseReference()V

    throw p1
.end method

.method public update(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/litesuits/orm/db/model/ConflictAlgorithm;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 162
    invoke-virtual {p0, p1, v0, p2}, Lcom/litesuits/orm/db/impl/SingleSQLiteImpl;->update(Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/model/ConflictAlgorithm;)I

    move-result p1

    return p1
.end method
