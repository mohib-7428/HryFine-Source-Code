.class Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;
.super Ljava/lang/Object;
.source "PowerManagerUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->acquirePowerLock(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$levelAndFlags:I


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    iput-object p2, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->val$context:Landroid/content/Context;

    iput p3, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->val$levelAndFlags:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$100(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager;

    move-result-object v0

    if-nez v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    iget-object v1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->val$context:Landroid/content/Context;

    const-string v2, "power"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    invoke-static {v0, v1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$102(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/os/PowerManager;)Landroid/os/PowerManager;

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$200(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 104
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$200(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 105
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$202(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/os/PowerManager$WakeLock;)Landroid/os/PowerManager$WakeLock;

    .line 107
    :cond_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$100(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 108
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$100(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager;

    move-result-object v1

    iget v2, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->val$levelAndFlags:I

    const-string v3, "HryFine"

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$202(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Landroid/os/PowerManager$WakeLock;)Landroid/os/PowerManager$WakeLock;

    .line 109
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$200(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    const-wide/32 v1, 0x2bf20

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 110
    iget-object v0, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->access$200(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method
