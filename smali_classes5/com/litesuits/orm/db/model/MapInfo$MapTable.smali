.class public Lcom/litesuits/orm/db/model/MapInfo$MapTable;
.super Ljava/lang/Object;
.source "MapInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/litesuits/orm/db/model/MapInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MapTable"
.end annotation


# instance fields
.field public column1:Ljava/lang/String;

.field public column2:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->name:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->column1:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/litesuits/orm/db/model/MapInfo$MapTable;->column2:Ljava/lang/String;

    return-void
.end method
