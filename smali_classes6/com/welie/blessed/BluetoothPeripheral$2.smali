.class Lcom/welie/blessed/BluetoothPeripheral$2;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/welie/blessed/BluetoothPeripheral;->delayedDiscoverServices(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothPeripheral;

.field final synthetic val$delay:J


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothPeripheral;J)V
    .locals 0

    .line 483
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iput-wide p2, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->val$delay:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 486
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {v1}, Lcom/welie/blessed/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->val$delay:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "discovering services of \'%s\' with delay of %d ms"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 487
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1902(Lcom/welie/blessed/BluetoothPeripheral;Z)Z

    goto :goto_0

    .line 490
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "discoverServices failed to start"

    invoke-static {v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    :goto_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$2;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$2002(Lcom/welie/blessed/BluetoothPeripheral;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void
.end method
