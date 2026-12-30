.class public Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;
.super Lcom/lhzl/sportmodule/database/bean/DaoMaster$OpenHelper;
.source "MyOpenHelper.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/DaoMaster$OpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/database/bean/DaoMaster$OpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V

    return-void
.end method


# virtual methods
.method public onUpgrade(Lorg/greenrobot/greendao/database/Database;II)V
    .locals 1

    const/4 p2, 0x2

    .line 29
    new-array p2, p2, [Ljava/lang/Class;

    const/4 p3, 0x0

    const-class v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    aput-object v0, p2, p3

    const/4 p3, 0x1

    const-class v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    aput-object v0, p2, p3

    invoke-static {p1, p2}, Lcom/lhzl/sportmodule/database/dao/MigrationHelper;->migrate(Lorg/greenrobot/greendao/database/Database;[Ljava/lang/Class;)V

    return-void
.end method
