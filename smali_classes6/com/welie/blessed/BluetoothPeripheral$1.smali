.class Lcom/welie/blessed/BluetoothPeripheral$1;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "BluetoothPeripheral.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/welie/blessed/BluetoothPeripheral;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothPeripheral;


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothPeripheral;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method

.method private failureThatShouldTriggerBonding(Lcom/welie/blessed/GattStatus;)Z
    .locals 1

    .line 344
    sget-object v0, Lcom/welie/blessed/GattStatus;->AUTHORIZATION_FAILED:Lcom/welie/blessed/GattStatus;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/welie/blessed/GattStatus;->INSUFFICIENT_AUTHENTICATION:Lcom/welie/blessed/GattStatus;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/welie/blessed/GattStatus;->INSUFFICIENT_ENCRYPTION:Lcom/welie/blessed/GattStatus;

    if-ne p1, v0, :cond_1

    .line 351
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p1, v0, :cond_1

    .line 352
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string v0, "operation will be retried after bonding, bonding should be in progress"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 2

    .line 294
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 295
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/welie/blessed/BluetoothPeripheral$1;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    :cond_0
    return-void
.end method

.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 1

    .line 283
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {p1, p3}, Lcom/welie/blessed/BluetoothPeripheral;->nonnullOf([B)[B

    move-result-object p1

    .line 284
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/welie/blessed/BluetoothPeripheral$1$5;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattCharacteristic;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 2

    .line 319
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 320
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/welie/blessed/BluetoothPeripheral$1;->onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[BI)V

    :cond_0
    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[BI)V
    .locals 2

    .line 301
    invoke-static {p4}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 302
    sget-object p4, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p4, :cond_0

    .line 303
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "read failed for characteristic <%s>, status \'%s\'"

    invoke-static {p4, v1, v0}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 304
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheral$1;->failureThatShouldTriggerBonding(Lcom/welie/blessed/GattStatus;)Z

    move-result p4

    if-eqz p4, :cond_0

    return-void

    .line 307
    :cond_0
    iget-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {p4, p3}, Lcom/welie/blessed/BluetoothPeripheral;->nonnullOf([B)[B

    move-result-object p3

    .line 308
    iget-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p4}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p4

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$6;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$6;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/GattStatus;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 314
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 2

    .line 326
    invoke-static {p3}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 327
    sget-object p3, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p3, :cond_0

    .line 328
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$900(Lcom/welie/blessed/BluetoothPeripheral;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/welie/blessed/BluetoothBytesParser;->asHexString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "writing <%s> to characteristic <%s> failed, status \'%s\'"

    invoke-static {p3, v1, v0}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 329
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheral$1;->failureThatShouldTriggerBonding(Lcom/welie/blessed/GattStatus;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    .line 332
    :cond_0
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$900(Lcom/welie/blessed/BluetoothPeripheral;)[B

    move-result-object p3

    .line 333
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$902(Lcom/welie/blessed/BluetoothPeripheral;[B)[B

    .line 334
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothPeripheral$1$7;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$7;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/GattStatus;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 340
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    const/4 p1, 0x1

    if-eq p3, p1, :cond_0

    .line 162
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$000(Lcom/welie/blessed/BluetoothPeripheral;)V

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$100(Lcom/welie/blessed/BluetoothPeripheral;)I

    move-result v0

    .line 164
    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v1, p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$102(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 166
    invoke-static {p2}, Lcom/welie/blessed/HciStatus;->fromValue(I)Lcom/welie/blessed/HciStatus;

    move-result-object p2

    .line 167
    sget-object v1, Lcom/welie/blessed/HciStatus;->SUCCESS:Lcom/welie/blessed/HciStatus;

    if-ne p2, v1, :cond_5

    if-eqz p3, :cond_4

    if-eq p3, p1, :cond_3

    const/4 p1, 0x2

    if-eq p3, p1, :cond_2

    const/4 p1, 0x3

    if-eq p3, p1, :cond_1

    .line 184
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string p2, "unknown state received"

    invoke-static {p1, p2}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_1
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "peripheral \'%s\' is disconnecting"

    invoke-static {p1, p3, p2}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$500(Lcom/welie/blessed/BluetoothPeripheral;)Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-interface {p1, p2}, Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;->disconnecting(Lcom/welie/blessed/BluetoothPeripheral;)V

    goto :goto_0

    .line 170
    :cond_2
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$200(Lcom/welie/blessed/BluetoothPeripheral;)V

    goto :goto_0

    .line 180
    :cond_3
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "peripheral \'%s\' is connecting"

    invoke-static {p1, p3, p2}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$500(Lcom/welie/blessed/BluetoothPeripheral;)Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-interface {p1, p2}, Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;->connecting(Lcom/welie/blessed/BluetoothPeripheral;)V

    goto :goto_0

    .line 173
    :cond_4
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1, v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$300(Lcom/welie/blessed/BluetoothPeripheral;I)V

    goto :goto_0

    .line 188
    :cond_5
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1, p2, v0, p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$600(Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/HciStatus;II)V

    :goto_0
    return-void
.end method

.method public onConnectionUpdated(Landroid/bluetooth/BluetoothGatt;IIII)V
    .locals 6

    .line 442
    invoke-static {p5}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object v5

    .line 443
    sget-object p1, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-ne v5, p1, :cond_0

    .line 444
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    int-to-float p5, p2

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr p5, v0

    invoke-static {p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    div-int/lit8 v1, p4, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p5, v0, v1}, [Ljava/lang/Object;

    move-result-object p5

    const-string v0, "connection parameters: interval=%.1fms latency=%d timeout=%ds"

    invoke-static {p1, v0, p5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 445
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5, p1}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 447
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string p5, "connection parameters update failed with status \'%s\'"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, p5, v0}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 450
    :goto_0
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p1

    new-instance p5, Lcom/welie/blessed/BluetoothPeripheral$1$12;

    move-object v0, p5

    move-object v1, p0

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/welie/blessed/BluetoothPeripheral$1$12;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;IIILcom/welie/blessed/GattStatus;)V

    invoke-virtual {p1, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 2

    .line 276
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 277
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getValue()[B

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/welie/blessed/BluetoothPeripheral$1;->onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I[B)V

    :cond_0
    return-void
.end method

.method public onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I[B)V
    .locals 2

    .line 258
    invoke-static {p3}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 259
    sget-object p3, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p3, :cond_0

    .line 260
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {v1}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "reading descriptor <%s> failed for device \'%s, status \'%s\'"

    invoke-static {p3, v1, v0}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 261
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheral$1;->failureThatShouldTriggerBonding(Lcom/welie/blessed/GattStatus;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    .line 264
    :cond_0
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {p3, p4}, Lcom/welie/blessed/BluetoothPeripheral;->nonnullOf([B)[B

    move-result-object p3

    .line 265
    iget-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p4}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p4

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$4;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$4;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/welie/blessed/GattStatus;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 4

    .line 217
    invoke-static {p3}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 218
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p3

    .line 219
    sget-object v0, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, v0, :cond_0

    .line 220
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$900(Lcom/welie/blessed/BluetoothPeripheral;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/welie/blessed/BluetoothBytesParser;->asHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v2

    iget-object v3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {v3}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3, p1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "failed to write <%s> to descriptor of characteristic <%s> for device: \'%s\', status \'%s\' "

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 221
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheral$1;->failureThatShouldTriggerBonding(Lcom/welie/blessed/GattStatus;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$900(Lcom/welie/blessed/BluetoothPeripheral;)[B

    move-result-object v0

    .line 225
    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v2, 0x0

    new-array v2, v2, [B

    invoke-static {v1, v2}, Lcom/welie/blessed/BluetoothPeripheral;->access$902(Lcom/welie/blessed/BluetoothPeripheral;[B)[B

    .line 228
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$1000()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 229
    sget-object p2, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-ne p1, p2, :cond_3

    .line 230
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-nez p2, :cond_2

    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    .line 231
    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 233
    :cond_1
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->DISABLE_NOTIFICATION_VALUE:[B

    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 234
    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$1100(Lcom/welie/blessed/BluetoothPeripheral;)Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 232
    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$1100(Lcom/welie/blessed/BluetoothPeripheral;)Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_3
    :goto_1
    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$2;

    invoke-direct {v0, p0, p3, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$2;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/GattStatus;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 245
    :cond_4
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p3

    new-instance v1, Lcom/welie/blessed/BluetoothPeripheral$1$3;

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$3;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/welie/blessed/GattStatus;)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 252
    :goto_2
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onMtuChanged(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    .line 377
    invoke-static {p3}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 378
    sget-object p3, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p3, :cond_0

    .line 379
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p3

    const-string v0, "change MTU failed, status \'%s\'"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p3, v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 382
    :cond_0
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3, p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$1302(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 383
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$9;

    invoke-direct {v0, p0, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$9;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;ILcom/welie/blessed/GattStatus;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 391
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1400(Lcom/welie/blessed/BluetoothPeripheral;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 392
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$1402(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 393
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    :cond_1
    return-void
.end method

.method public onPhyRead(Landroid/bluetooth/BluetoothGatt;III)V
    .locals 2

    .line 399
    invoke-static {p4}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 400
    sget-object p4, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p4, :cond_0

    .line 401
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p4

    const-string v0, "read Phy failed, status \'%s\'"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p4, v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 403
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2}, Lcom/welie/blessed/PhyType;->fromValue(I)Lcom/welie/blessed/PhyType;

    move-result-object v0

    invoke-static {p3}, Lcom/welie/blessed/PhyType;->fromValue(I)Lcom/welie/blessed/PhyType;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "updated Phy: tx = %s, rx = %s"

    invoke-static {p4, v1, v0}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 406
    :goto_0
    iget-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p4}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p4

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$10;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$10;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;IILcom/welie/blessed/GattStatus;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 412
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onPhyUpdate(Landroid/bluetooth/BluetoothGatt;III)V
    .locals 2

    .line 417
    invoke-static {p4}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 418
    sget-object p4, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p4, :cond_0

    .line 419
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p4

    const-string v0, "update Phy failed, status \'%s\'"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p4, v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 421
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2}, Lcom/welie/blessed/PhyType;->fromValue(I)Lcom/welie/blessed/PhyType;

    move-result-object v0

    invoke-static {p3}, Lcom/welie/blessed/PhyType;->fromValue(I)Lcom/welie/blessed/PhyType;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "updated Phy: tx = %s, rx = %s"

    invoke-static {p4, v1, v0}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 424
    :goto_0
    iget-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p4}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p4

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$11;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$11;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;IILcom/welie/blessed/GattStatus;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 432
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1400(Lcom/welie/blessed/BluetoothPeripheral;)I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 433
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/welie/blessed/BluetoothPeripheral;->access$1402(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 434
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    :cond_1
    return-void
.end method

.method public onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    .line 361
    invoke-static {p3}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p1

    .line 362
    sget-object p3, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p1, p3, :cond_0

    .line 363
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p3

    const-string v0, "reading RSSI failed, status \'%s\'"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p3, v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 366
    :cond_0
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p3}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Lcom/welie/blessed/BluetoothPeripheral$1$8;

    invoke-direct {v0, p0, p2, p1}, Lcom/welie/blessed/BluetoothPeripheral$1$8;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;ILcom/welie/blessed/GattStatus;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 372
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void
.end method

.method public onServiceChanged(Landroid/bluetooth/BluetoothGatt;)V
    .locals 2

    .line 460
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onServiceChangedCalled"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1500(Lcom/welie/blessed/BluetoothPeripheral;)Ljava/util/Queue;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Queue;->clear()V

    .line 464
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1602(Lcom/welie/blessed/BluetoothPeripheral;Z)Z

    .line 465
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const-wide/16 v0, 0x64

    invoke-static {p1, v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1700(Lcom/welie/blessed/BluetoothPeripheral;J)V

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 1

    .line 194
    invoke-static {p2}, Lcom/welie/blessed/GattStatus;->fromValue(I)Lcom/welie/blessed/GattStatus;

    move-result-object p2

    .line 195
    sget-object v0, Lcom/welie/blessed/GattStatus;->SUCCESS:Lcom/welie/blessed/GattStatus;

    if-eq p2, v0, :cond_0

    .line 196
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string v0, "service discovery failed due to internal error \'%s\', disconnecting"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 197
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$700(Lcom/welie/blessed/BluetoothPeripheral;)V

    return-void

    .line 201
    :cond_0
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    move-result-object p1

    .line 202
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-virtual {v0}, Lcom/welie/blessed/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "discovered %d services for \'%s\'"

    invoke-static {p2, v0, p1}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 205
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$500(Lcom/welie/blessed/BluetoothPeripheral;)Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-interface {p1, p2}, Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;->connected(Lcom/welie/blessed/BluetoothPeripheral;)V

    .line 207
    iget-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$1;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/welie/blessed/BluetoothPeripheral$1$1;

    invoke-direct {p2, p0}, Lcom/welie/blessed/BluetoothPeripheral$1$1;-><init>(Lcom/welie/blessed/BluetoothPeripheral$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
