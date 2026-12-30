.class public Lcom/litesuits/orm/db/assit/SQLStatement;
.super Ljava/lang/Object;
.source "SQLStatement.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final IN_TOP_LIMIT:I = 0x3e7

.field public static final NONE:S = -0x1s

.field public static final NORMAL:S = 0x0s

.field private static final TAG:Ljava/lang/String; = "SQLStatement"

.field private static final serialVersionUID:J = -0x349be654a6838880L


# instance fields
.field public bindArgs:[Ljava/lang/Object;

.field private mStatement:Landroid/database/sqlite/SQLiteStatement;

.field public sql:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V
    .locals 0

    .line 30
    invoke-direct/range {p0 .. p5}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V
    .locals 6

    .line 500
    invoke-static {p1, p2, p5}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingInfo(Ljava/lang/Object;ZLcom/litesuits/orm/db/TableManager;)Lcom/litesuits/orm/db/model/MapInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 501
    invoke-virtual {v4}, Lcom/litesuits/orm/db/model/MapInfo;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 502
    new-instance p1, Lcom/litesuits/orm/db/assit/SQLStatement$4;

    move-object v0, p1

    move-object v1, p0

    move v2, p2

    move v3, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/litesuits/orm/db/assit/SQLStatement$4;-><init>(Lcom/litesuits/orm/db/assit/SQLStatement;ZZLcom/litesuits/orm/db/model/MapInfo;Lcom/litesuits/orm/db/TableManager;)V

    invoke-static {p4, p1}, Lcom/litesuits/orm/db/assit/Transaction;->execute(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/Transaction$Worker;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private printSQL()V
    .locals 3

    .line 533
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_0

    .line 534
    sget-object v0, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SQL Execute: ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] ARGS--> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private realease()V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    if-eqz v0, :cond_0

    .line 540
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_0
    const/4 v0, 0x0

    .line 543
    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 544
    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    return-void
.end method


# virtual methods
.method protected bind(ILjava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_0

    .line 63
    iget-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto/16 :goto_2

    .line 64
    :cond_0
    instance-of v0, p2, Ljava/lang/CharSequence;

    if-nez v0, :cond_8

    instance-of v0, p2, Ljava/lang/Boolean;

    if-nez v0, :cond_8

    instance-of v0, p2, Ljava/lang/Character;

    if-eqz v0, :cond_1

    goto :goto_1

    .line 66
    :cond_1
    instance-of v0, p2, Ljava/lang/Float;

    if-nez v0, :cond_7

    instance-of v0, p2, Ljava/lang/Double;

    if-eqz v0, :cond_2

    goto :goto_0

    .line 68
    :cond_2
    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_3

    .line 69
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    goto :goto_2

    .line 70
    :cond_3
    instance-of v0, p2, Ljava/util/Date;

    if-eqz v0, :cond_4

    .line 71
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    check-cast p2, Ljava/util/Date;

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    goto :goto_2

    .line 72
    :cond_4
    instance-of v0, p2, [B

    if-eqz v0, :cond_5

    .line 73
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    check-cast p2, [B

    check-cast p2, [B

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindBlob(I[B)V

    goto :goto_2

    .line 74
    :cond_5
    instance-of v0, p2, Ljava/io/Serializable;

    if-eqz v0, :cond_6

    .line 75
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-static {p2}, Lcom/litesuits/orm/db/utils/DataUtil;->objectToByte(Ljava/lang/Object;)[B

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindBlob(I[B)V

    goto :goto_2

    .line 77
    :cond_6
    iget-object p2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 67
    :cond_7
    :goto_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    goto :goto_2

    .line 65
    :cond_8
    :goto_1
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_2
    return-void
.end method

.method public execDelete(Landroid/database/sqlite/SQLiteDatabase;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 295
    invoke-virtual {p0, p1, v0, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDeleteWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)I

    move-result p1

    return p1
.end method

.method public execDeleteCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 334
    invoke-virtual {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execDeleteCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)I

    move-result p1

    return p1
.end method

.method public execDeleteCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;",
            "Lcom/litesuits/orm/db/TableManager;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 345
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 346
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 347
    :goto_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    .line 348
    aget-object v0, v1, v0

    invoke-virtual {p0, v2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v0, v2

    goto :goto_0

    .line 356
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    .line 358
    sget-boolean v1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v1, :cond_1

    .line 359
    sget-object v1, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SQL execute delete, changed rows --> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/litesuits/orm/log/OrmLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    :cond_1
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    if-eqz p3, :cond_3

    .line 364
    new-instance v1, Lcom/litesuits/orm/db/assit/SQLStatement$1;

    invoke-direct {v1, p0, p2, p3}, Lcom/litesuits/orm/db/assit/SQLStatement$1;-><init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)V

    invoke-static {p1, v1}, Lcom/litesuits/orm/db/assit/Transaction;->execute(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/Transaction$Worker;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    .line 376
    sget-boolean p2, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p2, :cond_3

    .line 377
    sget-object p2, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Exec delete collection mapping: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string/jumbo p1, "\u6210\u529f"

    goto :goto_1

    :cond_2
    const-string/jumbo p1, "\u5931\u8d25"

    :goto_1
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return v0
.end method

.method public execDeleteWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 304
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 305
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 306
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 307
    :goto_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    .line 308
    aget-object v0, v1, v0

    invoke-virtual {p0, v2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v0, v2

    goto :goto_0

    .line 316
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    .line 318
    sget-boolean v1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v1, :cond_1

    .line 319
    sget-object v1, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SQL execute delete, changed rows--> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/litesuits/orm/log/OrmLog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    :cond_1
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    if-eqz p3, :cond_2

    if-eqz p2, :cond_2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, p2

    move-object v7, p1

    move-object v8, p3

    .line 324
    invoke-direct/range {v3 .. v8}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    :cond_2
    return v0
.end method

.method public execInsert(Landroid/database/sqlite/SQLiteDatabase;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 85
    invoke-virtual {p0, p1, v0, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsertWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)J

    move-result-wide v0

    return-wide v0
.end method

.method public execInsert(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsertWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)J

    move-result-wide p1

    return-wide p1
.end method

.method public execInsertCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 135
    invoke-virtual {p0, p1, p2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execInsertCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)I

    move-result p1

    return p1
.end method

.method public execInsertCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/TableManager;)I
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;",
            "Lcom/litesuits/orm/db/TableManager;",
            ")I"
        }
    .end annotation

    .line 139
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 140
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 141
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_0

    .line 142
    sget-object v0, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string v1, "----> BeginTransaction[insert col]"

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 147
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    move-object v3, v1

    move v7, v2

    .line 149
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 150
    iget-object v4, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 151
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_2

    .line 154
    invoke-static {v5}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    .line 159
    :cond_2
    iget-object v4, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    if-eqz v4, :cond_3

    .line 160
    iget-object v4, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v4, v5}, Lcom/litesuits/orm/db/utils/FieldUtil;->getAssignedKeyObject(Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 161
    invoke-virtual {p0, v2, v4}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    const/4 v6, 0x2

    goto :goto_1

    :cond_3
    move-object v4, v1

    move v6, v2

    .line 163
    :goto_1
    iget-object v8, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-static {v8}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/util/Map;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 165
    iget-object v8, v3, Lcom/litesuits/orm/db/model/EntityTable;->pmap:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/litesuits/orm/db/model/Property;

    add-int/lit8 v10, v6, 0x1

    .line 166
    iget-object v9, v9, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-static {v9, v5}, Lcom/litesuits/orm/db/utils/FieldUtil;->get(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p0, v6, v9}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v6, v10

    goto :goto_2

    .line 169
    :cond_4
    iget-object v6, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v8

    .line 170
    iget-object v6, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {v5, v6, v4, v8, v9}, Lcom/litesuits/orm/db/utils/FieldUtil;->setKeyValueIfneed(Ljava/lang/Object;Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;J)Z

    if-eqz p3, :cond_1

    const/4 v6, 0x1

    move-object v4, p0

    move-object v8, p1

    move-object v9, p3

    .line 172
    invoke-direct/range {v4 .. v9}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    const/4 v7, 0x0

    goto :goto_0

    .line 176
    :cond_5
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_6

    .line 177
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exec insert ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] rows , SQL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    :cond_6
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 180
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_7

    .line 181
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string v0, "----> BeginTransaction[insert col] Successful"

    invoke-static {p3, v0}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :cond_7
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 191
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return p2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 185
    :try_start_1
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_8

    .line 186
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string v0, "----> BeginTransaction[insert col] Failling"

    invoke-static {p3, v0}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    :cond_8
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 191
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    const/4 p1, -0x1

    return p1

    .line 190
    :goto_3
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 191
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p2
.end method

.method public execInsertWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)J
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 102
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 104
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 106
    :goto_0
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 107
    aget-object v1, v2, v1

    invoke-virtual {p0, v3, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v1, v3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 113
    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 118
    sget-boolean v3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v3, :cond_2

    .line 119
    sget-object v3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SQL Execute Insert RowID --> "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "    sql: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    if-eqz p2, :cond_3

    .line 122
    invoke-static {p2}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v3

    iget-object v3, v3, Lcom/litesuits/orm/db/model/EntityTable;->key:Lcom/litesuits/orm/db/model/Primarykey;

    invoke-static {p2, v3, v0, v1, v2}, Lcom/litesuits/orm/db/utils/FieldUtil;->setKeyValueIfneed(Ljava/lang/Object;Lcom/litesuits/orm/db/model/Primarykey;Ljava/lang/Object;J)Z

    :cond_3
    if-eqz p3, :cond_4

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v4, p0

    move-object v5, p2

    move-object v8, p1

    move-object v9, p3

    .line 125
    invoke-direct/range {v4 .. v9}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    :cond_4
    return-wide v1

    :catchall_0
    move-exception p1

    .line 115
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    throw p1
.end method

.method public execUpdate(Landroid/database/sqlite/SQLiteDatabase;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 200
    invoke-virtual {p0, p1, v0, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execUpdateWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)I

    move-result p1

    return p1
.end method

.method public execUpdateCollection(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;",
            "Lcom/litesuits/orm/db/model/ColumnsValue;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 235
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->execUpdateCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/TableManager;)I

    move-result p1

    return p1
.end method

.method public execUpdateCollectionWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;Lcom/litesuits/orm/db/model/ColumnsValue;Lcom/litesuits/orm/db/TableManager;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "*>;",
            "Lcom/litesuits/orm/db/model/ColumnsValue;",
            "Lcom/litesuits/orm/db/TableManager;",
            ")I"
        }
    .end annotation

    .line 243
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 244
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 245
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_0

    .line 246
    sget-object v0, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string v1, "----> BeginTransaction[update col]"

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 250
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v6, v1

    .line 253
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 254
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 255
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_2

    .line 257
    invoke-static {v4}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Object;)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    move-object v2, v1

    .line 259
    :cond_2
    invoke-static {v4, p3}, Lcom/litesuits/orm/db/assit/SQLBuilder;->buildUpdateSqlArgsOnly(Ljava/lang/Object;Lcom/litesuits/orm/db/model/ColumnsValue;)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 260
    invoke-static {v1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    const/4 v9, 0x0

    if-nez v1, :cond_3

    move v1, v9

    .line 261
    :goto_1
    iget-object v3, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v5, v3

    if-ge v1, v5, :cond_3

    add-int/lit8 v5, v1, 0x1

    .line 262
    aget-object v1, v3, v1

    invoke-virtual {p0, v5, v1}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v1, v5

    goto :goto_1

    .line 265
    :cond_3
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    if-eqz p4, :cond_1

    const/4 v5, 0x1

    move-object v3, p0

    move-object v7, p1

    move-object v8, p4

    .line 267
    invoke-direct/range {v3 .. v8}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    move v6, v9

    goto :goto_0

    .line 271
    :cond_4
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_5

    .line 272
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Exec update ["

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "] rows , SQL: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    :cond_5
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 275
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_6

    .line 276
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string p4, "----> BeginTransaction[update col] Successful"

    invoke-static {p3, p4}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :cond_6
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 286
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return p2

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    .line 280
    :try_start_1
    sget-boolean p3, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p3, :cond_7

    .line 281
    sget-object p3, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    const-string p4, "----> BeginTransaction[update col] Failling"

    invoke-static {p3, p4}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :cond_7
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 286
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    const/4 p1, -0x1

    return p1

    .line 285
    :goto_2
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 286
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p2
.end method

.method public execUpdateWithMapping(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Object;Lcom/litesuits/orm/db/TableManager;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 208
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 209
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 210
    :goto_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    .line 211
    aget-object v0, v1, v0

    invoke-virtual {p0, v2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move v0, v2

    goto :goto_0

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result v0

    .line 221
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    .line 222
    sget-boolean v1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v1, :cond_1

    .line 223
    sget-object v1, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SQL Execute update, changed rows --> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    if-eqz p3, :cond_2

    if-eqz p2, :cond_2

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v3, p0

    move-object v4, p2

    move-object v7, p1

    move-object v8, p3

    .line 226
    invoke-direct/range {v3 .. v8}, Lcom/litesuits/orm/db/assit/SQLStatement;->mapRelationToDb(Ljava/lang/Object;ZZLandroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/TableManager;)V

    :cond_2
    return v0
.end method

.method public execute(Landroid/database/sqlite/SQLiteDatabase;)Z
    .locals 3

    .line 387
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    const/4 v0, 0x0

    .line 389
    :try_start_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 390
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    if-eqz p1, :cond_0

    move p1, v0

    .line 391
    :goto_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v2, v1

    if-ge p1, v2, :cond_0

    add-int/lit8 v2, p1, 0x1

    .line 392
    aget-object p1, v1, p1

    invoke-virtual {p0, v2, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move p1, v2

    goto :goto_0

    .line 395
    :cond_0
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->execute()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 398
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 400
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    return v0

    :goto_1
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    throw p1
.end method

.method public query(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation

    .line 436
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    .line 437
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 439
    :try_start_0
    invoke-static {p2, v1}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v1

    .line 440
    new-instance v2, Lcom/litesuits/orm/db/assit/SQLStatement$2;

    invoke-direct {v2, p0, p2, v1, v0}, Lcom/litesuits/orm/db/assit/SQLStatement$2;-><init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Class;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V

    invoke-static {p1, p0, v2}, Lcom/litesuits/orm/db/assit/Querier;->doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 453
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public queryForLong(Landroid/database/sqlite/SQLiteDatabase;)J
    .locals 4

    .line 410
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    const-wide/16 v0, 0x0

    .line 413
    :try_start_0
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    .line 414
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 415
    :goto_0
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    array-length v3, v2

    if-ge p1, v3, :cond_0

    add-int/lit8 v3, p1, 0x1

    .line 416
    aget-object p1, v2, p1

    invoke-virtual {p0, v3, p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->bind(ILjava/lang/Object;)V

    move p1, v3

    goto :goto_0

    .line 419
    :cond_0
    iget-object p1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    move-result-wide v0

    .line 420
    sget-boolean p1, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p1, :cond_1

    .line 421
    sget-object p1, Lcom/litesuits/orm/db/assit/SQLStatement;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQL execute query for count --> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/litesuits/orm/log/OrmLog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 424
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 426
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    return-wide v0

    :goto_2
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->realease()V

    throw p1
.end method

.method public queryOneEntity(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 463
    invoke-direct {p0}, Lcom/litesuits/orm/db/assit/SQLStatement;->printSQL()V

    const/4 v0, 0x0

    .line 464
    invoke-static {p2, v0}, Lcom/litesuits/orm/db/TableManager;->getTable(Ljava/lang/Class;Z)Lcom/litesuits/orm/db/model/EntityTable;

    move-result-object v0

    .line 465
    new-instance v1, Lcom/litesuits/orm/db/assit/SQLStatement$3;

    invoke-direct {v1, p0, p2, v0}, Lcom/litesuits/orm/db/assit/SQLStatement$3;-><init>(Lcom/litesuits/orm/db/assit/SQLStatement;Ljava/lang/Class;Lcom/litesuits/orm/db/model/EntityTable;)V

    invoke-static {p1, p0, v1}, Lcom/litesuits/orm/db/assit/Querier;->doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 486
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SQLStatement [sql="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bindArgs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mStatement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLStatement;->mStatement:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
