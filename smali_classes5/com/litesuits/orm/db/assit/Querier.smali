.class public Lcom/litesuits/orm/db/assit/Querier;
.super Ljava/lang/Object;
.source "Querier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/litesuits/orm/db/assit/Querier$CursorParser;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Querier"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static doQuery(Landroid/database/sqlite/SQLiteDatabase;Lcom/litesuits/orm/db/assit/SQLStatement;Lcom/litesuits/orm/db/assit/Querier$CursorParser;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Lcom/litesuits/orm/db/assit/SQLStatement;",
            "Lcom/litesuits/orm/db/assit/Querier$CursorParser<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 20
    sget-boolean v0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz v0, :cond_0

    .line 21
    sget-object v0, Lcom/litesuits/orm/db/assit/Querier;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "----> Query Start: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/litesuits/orm/db/assit/SQLStatement;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    :cond_0
    iget-object v0, p1, Lcom/litesuits/orm/db/assit/SQLStatement;->sql:Ljava/lang/String;

    iget-object p1, p1, Lcom/litesuits/orm/db/assit/SQLStatement;->bindArgs:[Ljava/lang/Object;

    check-cast p1, [Ljava/lang/String;

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 25
    invoke-virtual {p2, p0, p1}, Lcom/litesuits/orm/db/assit/Querier$CursorParser;->process(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V

    .line 26
    sget-boolean p0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p0, :cond_2

    .line 27
    sget-object p0, Lcom/litesuits/orm/db/assit/Querier;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<---- Query End , cursor size : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/litesuits/orm/log/OrmLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 30
    :cond_1
    sget-boolean p0, Lcom/litesuits/orm/log/OrmLog;->isPrint:Z

    if-eqz p0, :cond_2

    .line 31
    sget-object p0, Lcom/litesuits/orm/db/assit/Querier;->TAG:Ljava/lang/String;

    const-string p1, "<---- Query End : cursor is null"

    invoke-static {p0, p1}, Lcom/litesuits/orm/log/OrmLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    :cond_2
    :goto_0
    invoke-virtual {p2}, Lcom/litesuits/orm/db/assit/Querier$CursorParser;->returnResult()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
