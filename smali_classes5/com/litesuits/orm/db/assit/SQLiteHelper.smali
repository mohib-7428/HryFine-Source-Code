.class public Lcom/litesuits/orm/db/assit/SQLiteHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SQLiteHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;
    }
.end annotation


# instance fields
.field private onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 25
    iput-object p5, p0, Lcom/litesuits/orm/db/assit/SQLiteHelper;->onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLiteHelper;->onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;

    if-eqz v0, :cond_0

    .line 34
    invoke-interface {v0, p1, p2, p3}, Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;->onUpdate(Landroid/database/sqlite/SQLiteDatabase;II)V

    :cond_0
    return-void
.end method
