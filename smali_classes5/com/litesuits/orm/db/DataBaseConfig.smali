.class public Lcom/litesuits/orm/db/DataBaseConfig;
.super Ljava/lang/Object;
.source "DataBaseConfig.java"


# static fields
.field public static final DEFAULT_DB_NAME:Ljava/lang/String; = "liteorm.db"

.field public static final DEFAULT_DB_VERSION:I = 0x1


# instance fields
.field public context:Landroid/content/Context;

.field public dbName:Ljava/lang/String;

.field public dbVersion:I

.field public debugged:Z

.field public onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 39
    const-string v0, "liteorm.db"

    invoke-direct {p0, p1, v0}, Lcom/litesuits/orm/db/DataBaseConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 43
    invoke-direct/range {v0 .. v5}, Lcom/litesuits/orm/db/DataBaseConfig;-><init>(Landroid/content/Context;Ljava/lang/String;ZILcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZILcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/litesuits/orm/db/DataBaseConfig;->debugged:Z

    .line 34
    const-string v0, "liteorm.db"

    iput-object v0, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    const/4 v0, 0x1

    .line 35
    iput v0, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    .line 49
    invoke-static {p2}, Lcom/litesuits/orm/db/assit/Checker;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 50
    iput-object p2, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    :cond_0
    if-le p4, v0, :cond_1

    .line 53
    iput p4, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    .line 55
    :cond_1
    iput-boolean p3, p0, Lcom/litesuits/orm/db/DataBaseConfig;->debugged:Z

    .line 56
    iput-object p5, p0, Lcom/litesuits/orm/db/DataBaseConfig;->onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DataBaseConfig [mContext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/litesuits/orm/db/DataBaseConfig;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDbName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDbVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/litesuits/orm/db/DataBaseConfig;->dbVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOnUpdateListener="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/DataBaseConfig;->onUpdateListener:Lcom/litesuits/orm/db/assit/SQLiteHelper$OnUpdateListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
