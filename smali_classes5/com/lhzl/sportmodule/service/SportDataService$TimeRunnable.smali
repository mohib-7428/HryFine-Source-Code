.class Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;
.super Ljava/lang/Object;
.source "SportDataService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/service/SportDataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TimeRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/service/SportDataService;


# direct methods
.method private constructor <init>(Lcom/lhzl/sportmodule/service/SportDataService;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lhzl/sportmodule/service/SportDataService;Lcom/lhzl/sportmodule/service/SportDataService$1;)V
    .locals 0

    .line 249
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;-><init>(Lcom/lhzl/sportmodule/service/SportDataService;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 252
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-static {v0}, Lcom/lhzl/sportmodule/service/SportDataService;->access$000(Lcom/lhzl/sportmodule/service/SportDataService;)Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-static {v0}, Lcom/lhzl/sportmodule/service/SportDataService;->access$000(Lcom/lhzl/sportmodule/service/SportDataService;)Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    move-result-object v0

    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-static {v1}, Lcom/lhzl/sportmodule/service/SportDataService;->access$200(Lcom/lhzl/sportmodule/service/SportDataService;)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;->onTimeUpdate(J)V

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-static {v0}, Lcom/lhzl/sportmodule/service/SportDataService;->access$208(Lcom/lhzl/sportmodule/service/SportDataService;)J

    .line 255
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;->this$0:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-static {v0}, Lcom/lhzl/sportmodule/service/SportDataService;->access$300(Lcom/lhzl/sportmodule/service/SportDataService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
