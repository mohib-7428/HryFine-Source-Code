.class public Lcom/litesuits/orm/db/assit/QueryBuilder;
.super Ljava/lang/Object;
.source "QueryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final AND:Ljava/lang/String; = " AND "

.field public static final ASC:Ljava/lang/String; = " ASC"

.field public static final ASTERISK:Ljava/lang/String; = "*"

.field public static final COMMA:Ljava/lang/String; = ","

.field public static final COMMA_HOLDER:Ljava/lang/String; = ",?"

.field public static final DESC:Ljava/lang/String; = " DESC"

.field public static final DISTINCT:Ljava/lang/String; = " DISTINCT "

.field public static final EQUAL_HOLDER:Ljava/lang/String; = "=?"

.field public static final FROM:Ljava/lang/String; = " FROM "

.field public static final GROUP_BY:Ljava/lang/String; = " GROUP BY "

.field public static final HAVING:Ljava/lang/String; = " HAVING "

.field public static final LIMIT:Ljava/lang/String; = " LIMIT "

.field public static final OR:Ljava/lang/String; = " OR "

.field public static final ORDER_BY:Ljava/lang/String; = " ORDER BY "

.field public static final SELECT:Ljava/lang/String; = "SELECT "

.field public static final SELECT_COUNT:Ljava/lang/String; = "SELECT COUNT(*) FROM "

.field private static final limitPattern:Ljava/util/regex/Pattern;


# instance fields
.field protected clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field protected clazzMapping:Ljava/lang/Class;

.field protected columns:[Ljava/lang/String;

.field protected distinct:Z

.field protected group:Ljava/lang/String;

.field protected having:Ljava/lang/String;

.field protected limit:Ljava/lang/String;

.field protected order:Ljava/lang/String;

.field protected whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-string v0, "\\s*\\d+\\s*(,\\s*\\d+\\s*)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limitPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazz:Ljava/lang/Class;

    .line 51
    new-instance v0, Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-direct {v0, p1}, Lcom/litesuits/orm/db/assit/WhereBuilder;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-void
.end method

.method private static appendClause(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 345
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 346
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method private static appendColumns(Ljava/lang/StringBuilder;[Ljava/lang/String;)V
    .locals 4

    .line 355
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 358
    aget-object v2, p1, v1

    if-eqz v2, :cond_1

    if-lez v1, :cond_0

    .line 362
    const-string v3, ","

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 367
    :cond_2
    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private buildWhereIn(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " IN (?"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    if-ge v0, p2, :cond_0

    .line 374
    const-string v1, ",?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 377
    :cond_0
    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static create(Ljava/lang/Class;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 55
    new-instance v0, Lcom/litesuits/orm/db/assit/QueryBuilder;

    invoke-direct {v0, p0}, Lcom/litesuits/orm/db/assit/QueryBuilder;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method


# virtual methods
.method public appendColumns([Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 200
    array-length v1, v0

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/String;

    .line 201
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 202
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    array-length v0, v0

    array-length v2, p1

    invoke-static {p1, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 203
    iput-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    goto :goto_0

    .line 205
    :cond_0
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public appendOrderAscBy(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    const-string v1, " ASC"

    if-nez v0, :cond_0

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    goto :goto_0

    .line 244
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public appendOrderDescBy(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    const-string v1, " DESC"

    if-nez v0, :cond_0

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    goto :goto_0

    .line 253
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public columns([Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    return-object p0
.end method

.method public createStatement()Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 278
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazz:Ljava/lang/Class;

    if-eqz v0, :cond_6

    .line 282
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->group:Ljava/lang/String;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->having:Ljava/lang/String;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "HAVING\u4ec5\u5141\u8bb8\u5728\u6709GroupBy\u7684\u65f6\u5019\u4f7f\u7528(HAVING clauses are only permitted when using a groupBy clause)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 286
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    invoke-static {v0}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limitPattern:Ljava/util/regex/Pattern;

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 287
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid LIMIT clauses:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 291
    :cond_3
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x78

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 293
    const-string v1, "SELECT "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    iget-boolean v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->distinct:Z

    if-eqz v1, :cond_4

    .line 295
    const-string v1, " DISTINCT "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    :cond_4
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    invoke-static {v1}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 298
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->columns:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/litesuits/orm/db/assit/QueryBuilder;->appendColumns(Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    goto :goto_2

    .line 300
    :cond_5
    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    :goto_2
    const-string v1, " FROM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/QueryBuilder;->getTableName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v1}, Lcom/litesuits/orm/db/assit/WhereBuilder;->createWhereString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    const-string v1, " GROUP BY "

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->group:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/litesuits/orm/db/assit/QueryBuilder;->appendClause(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    const-string v1, " HAVING "

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->having:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/litesuits/orm/db/assit/QueryBuilder;->appendClause(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string v1, " ORDER BY "

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/litesuits/orm/db/assit/QueryBuilder;->appendClause(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    const-string v1, " LIMIT "

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/litesuits/orm/db/assit/QueryBuilder;->appendClause(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    new-instance v1, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 312
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    .line 313
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->transToStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    return-object v1

    .line 279
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "U Must Set A Query Entity Class By queryWho(Class) or QueryBuilder(Class)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public createStatementForCount()Lcom/litesuits/orm/db/assit/SQLStatement;
    .locals 3

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x78

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 323
    const-string v1, "SELECT COUNT(*) FROM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/litesuits/orm/db/assit/QueryBuilder;->getTableName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    new-instance v1, Lcom/litesuits/orm/db/assit/SQLStatement;

    invoke-direct {v1}, Lcom/litesuits/orm/db/assit/SQLStatement;-><init>()V

    .line 325
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    if-eqz v2, :cond_0

    .line 326
    invoke-virtual {v2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->createWhereString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    iget-object v2, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->transToStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    .line 329
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    return-object v1
.end method

.method public distinct(Z)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 214
    iput-boolean p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->distinct:Z

    return-object p0
.end method

.method public getQueryClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazz:Ljava/lang/Class;

    return-object v0
.end method

.method public getTableName()Ljava/lang/String;
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazzMapping:Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazz:Ljava/lang/Class;

    invoke-static {v0}, Lcom/litesuits/orm/db/TableManager;->getTableName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 337
    :cond_0
    iget-object v1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazz:Ljava/lang/Class;

    invoke-static {v1, v0}, Lcom/litesuits/orm/db/TableManager;->getMapTableName(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getwhereBuilder()Lcom/litesuits/orm/db/assit/WhereBuilder;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object v0
.end method

.method public groupBy(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 222
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->group:Ljava/lang/String;

    return-object p0
.end method

.method public having(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->having:Ljava/lang/String;

    return-object p0
.end method

.method public limit(II)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    return-object p0
.end method

.method public limit(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 259
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->limit:Ljava/lang/String;

    return-object p0
.end method

.method public orderBy(Ljava/lang/String;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->order:Ljava/lang/String;

    return-object p0
.end method

.method public queryMappingInfo(Ljava/lang/Class;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->clazzMapping:Ljava/lang/Class;

    return-object p0
.end method

.method public where(Lcom/litesuits/orm/db/assit/WhereBuilder;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/litesuits/orm/db/assit/WhereBuilder;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public varargs where(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->where(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public varargs whereAnd(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->and(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public varargs whereAppend(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->append(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereAppendAnd()Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->and()Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereAppendNot()Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->not()Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereAppendOr()Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0}, Lcom/litesuits/orm/db/assit/WhereBuilder;->or()Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereEquals(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->equals(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereGreaterThan(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->greaterThan(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public varargs whereIn(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->in(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereLessThan(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->lessThan(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public whereNoEquals(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->noEquals(Ljava/lang/String;Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method

.method public varargs whereOr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/QueryBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lcom/litesuits/orm/db/assit/QueryBuilder<",
            "TT;>;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/QueryBuilder;->whereBuilder:Lcom/litesuits/orm/db/assit/WhereBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/litesuits/orm/db/assit/WhereBuilder;->or(Ljava/lang/String;[Ljava/lang/Object;)Lcom/litesuits/orm/db/assit/WhereBuilder;

    return-object p0
.end method
