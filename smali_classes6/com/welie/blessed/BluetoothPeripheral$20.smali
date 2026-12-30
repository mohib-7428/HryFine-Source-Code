.class Lcom/welie/blessed/BluetoothPeripheral$20;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/welie/blessed/BluetoothPeripheral;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;[B)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothPeripheral;

.field final synthetic val$bytesToWrite:[B

.field final synthetic val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattDescriptor;[B)V
    .locals 0

    .line 1369
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iput-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$bytesToWrite:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1372
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$3400(Lcom/welie/blessed/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1373
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$bytesToWrite:[B

    invoke-static {v0, v1, v2}, Lcom/welie/blessed/BluetoothPeripheral;->access$3700(Lcom/welie/blessed/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattDescriptor;[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1374
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$bytesToWrite:[B

    invoke-static {v1}, Lcom/welie/blessed/BluetoothBytesParser;->asHexString([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "writing <%s> to descriptor <%s>"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1375
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$3308(Lcom/welie/blessed/BluetoothPeripheral;)I

    goto :goto_0

    .line 1377
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "writeDescriptor failed for descriptor: %s"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1378
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    goto :goto_0

    .line 1381
    :cond_1
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$20;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    :goto_0
    return-void
.end method
