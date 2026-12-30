.class Lcom/welie/blessed/BluetoothPeripheral$18;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/welie/blessed/BluetoothPeripheral;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/welie/blessed/WriteType;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothPeripheral;

.field final synthetic val$bytesToWrite:[B

.field final synthetic val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field final synthetic val$writeType:Lcom/welie/blessed/WriteType;


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothPeripheral;[BLcom/welie/blessed/WriteType;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    .line 1254
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iput-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$bytesToWrite:[B

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$writeType:Lcom/welie/blessed/WriteType;

    iput-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1257
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$3400(Lcom/welie/blessed/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1258
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$bytesToWrite:[B

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$writeType:Lcom/welie/blessed/WriteType;

    invoke-static {v0, v1, v2}, Lcom/welie/blessed/BluetoothPeripheral;->access$3500(Lcom/welie/blessed/BluetoothPeripheral;[BLcom/welie/blessed/WriteType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1265
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "value byte array is longer than allowed by MTU, write will fail if peripheral does not support long writes"

    invoke-static {v0, v1}, Lcom/welie/blessed/Logger;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1268
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$bytesToWrite:[B

    iget-object v3, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$writeType:Lcom/welie/blessed/WriteType;

    invoke-static {v0, v1, v2, v3}, Lcom/welie/blessed/BluetoothPeripheral;->access$3600(Lcom/welie/blessed/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/welie/blessed/WriteType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1269
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$bytesToWrite:[B

    invoke-static {v1}, Lcom/welie/blessed/BluetoothBytesParser;->asHexString([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "writing <%s> to characteristic <%s>"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1270
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$3308(Lcom/welie/blessed/BluetoothPeripheral;)I

    goto :goto_0

    .line 1272
    :cond_1
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "writeCharacteristic failed for characteristic: %s"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1273
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    goto :goto_0

    .line 1276
    :cond_2
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$18;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    :goto_0
    return-void
.end method
