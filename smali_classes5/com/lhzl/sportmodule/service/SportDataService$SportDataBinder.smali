.class public Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;
.super Landroid/os/Binder;
.source "SportDataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/service/SportDataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SportDataBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/service/SportDataService;


# direct methods
.method public constructor <init>(Lcom/lhzl/sportmodule/service/SportDataService;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/lhzl/sportmodule/service/SportDataService;
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    return-object v0
.end method
