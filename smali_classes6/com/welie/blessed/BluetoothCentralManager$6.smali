.class Lcom/welie/blessed/BluetoothCentralManager$6;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Lcom/welie/blessed/BluetoothPeripheral$InternalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/welie/blessed/BluetoothCentralManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothCentralManager;


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothCentralManager;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public connectFailed(Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/HciStatus;)V
    .locals 5

    .line 234
    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 238
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v1}, Lcom/welie/blessed/BluetoothCentralManager;->access$1200(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    .line 239
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 241
    :goto_0
    iget-object v2, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v2, v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$900(Lcom/welie/blessed/BluetoothCentralManager;Ljava/lang/String;)V

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    .line 244
    sget-object v3, Lcom/welie/blessed/HciStatus;->CONNECTION_FAILED_ESTABLISHMENT:Lcom/welie/blessed/HciStatus;

    if-eq p2, v3, :cond_1

    .line 245
    invoke-static {}, Lcom/welie/blessed/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "retrying connection to \'%s\' (%s)"

    invoke-static {p2, v4, v3}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/2addr v1, v2

    .line 247
    iget-object p2, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p2}, Lcom/welie/blessed/BluetoothCentralManager;->access$1200(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/Map;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    iget-object p2, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    iget-object p2, p2, Lcom/welie/blessed/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->connect()V

    goto :goto_1

    .line 251
    :cond_1
    invoke-static {}, Lcom/welie/blessed/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "connection to \'%s\' (%s) failed"

    invoke-static {v1, v2, v0}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 252
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$6$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/welie/blessed/BluetoothCentralManager$6$3;-><init>(Lcom/welie/blessed/BluetoothCentralManager$6;Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/HciStatus;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method public connected(Lcom/welie/blessed/BluetoothPeripheral;)V
    .locals 2

    .line 220
    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 221
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v1, v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$900(Lcom/welie/blessed/BluetoothCentralManager;Ljava/lang/String;)V

    .line 222
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    iget-object v1, v1, Lcom/welie/blessed/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$6$2;

    invoke-direct {v1, p0, p1}, Lcom/welie/blessed/BluetoothCentralManager$6$2;-><init>(Lcom/welie/blessed/BluetoothCentralManager$6;Lcom/welie/blessed/BluetoothPeripheral;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public connecting(Lcom/welie/blessed/BluetoothPeripheral;)V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$6$1;

    invoke-direct {v1, p0, p1}, Lcom/welie/blessed/BluetoothCentralManager$6$1;-><init>(Lcom/welie/blessed/BluetoothCentralManager$6;Lcom/welie/blessed/BluetoothPeripheral;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public disconnected(Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/HciStatus;)V
    .locals 2

    .line 273
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothCentralManager;->access$900(Lcom/welie/blessed/BluetoothCentralManager;Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$6$5;

    invoke-direct {v1, p0, p1, p2}, Lcom/welie/blessed/BluetoothCentralManager$6$5;-><init>(Lcom/welie/blessed/BluetoothCentralManager$6;Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/HciStatus;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public disconnecting(Lcom/welie/blessed/BluetoothPeripheral;)V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$6$4;

    invoke-direct {v1, p0, p1}, Lcom/welie/blessed/BluetoothCentralManager$6$4;-><init>(Lcom/welie/blessed/BluetoothCentralManager$6;Lcom/welie/blessed/BluetoothPeripheral;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getPincode(Lcom/welie/blessed/BluetoothPeripheral;)Ljava/lang/String;
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$6;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$1300(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method
