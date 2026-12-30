.class Lcom/lhzl/sportmodule/SportActivity$3;
.super Ljava/lang/Object;
.source "SportActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/SportActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/SportActivity;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/SportActivity;)V
    .locals 0

    .line 1047
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity$3;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 1051
    check-cast p2, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;

    .line 1052
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity$3;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-virtual {p2}, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;->getService()Lcom/lhzl/sportmodule/service/SportDataService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/lhzl/sportmodule/SportActivity;->access$102(Lcom/lhzl/sportmodule/SportActivity;Lcom/lhzl/sportmodule/service/SportDataService;)Lcom/lhzl/sportmodule/service/SportDataService;

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
