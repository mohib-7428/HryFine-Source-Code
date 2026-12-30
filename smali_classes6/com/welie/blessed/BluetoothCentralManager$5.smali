.class Lcom/welie/blessed/BluetoothCentralManager$5;
.super Landroid/bluetooth/le/ScanCallback;
.source "BluetoothCentralManager.java"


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

    .line 166
    iput-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanFailed(I)V
    .locals 3

    .line 195
    invoke-static {p1}, Lcom/welie/blessed/ScanFailure;->fromValue(I)Lcom/welie/blessed/ScanFailure;

    move-result-object v0

    .line 196
    invoke-static {}, Lcom/welie/blessed/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "autoConnect scan failed with error code %d (%s)"

    invoke-static {v1, v2, p1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 197
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$600(Lcom/welie/blessed/BluetoothCentralManager;)V

    .line 198
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$1100(Lcom/welie/blessed/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lcom/welie/blessed/BluetoothCentralManager$5$1;

    invoke-direct {v1, p0, v0}, Lcom/welie/blessed/BluetoothCentralManager$5$1;-><init>(Lcom/welie/blessed/BluetoothCentralManager$5;Lcom/welie/blessed/ScanFailure;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 2

    .line 169
    monitor-enter p0

    .line 170
    :try_start_0
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$500(Lcom/welie/blessed/BluetoothCentralManager;)Z

    move-result p1

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    .line 172
    :cond_0
    invoke-static {}, Lcom/welie/blessed/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string v0, "peripheral with address \'%s\' found"

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 173
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$600(Lcom/welie/blessed/BluetoothCentralManager;)V

    .line 175
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    .line 176
    iget-object p2, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    iget-object p2, p2, Lcom/welie/blessed/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/welie/blessed/BluetoothPeripheral;

    .line 177
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$700(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/welie/blessed/BluetoothPeripheralCallback;

    .line 179
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v1}, Lcom/welie/blessed/BluetoothCentralManager;->access$800(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 180
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v1}, Lcom/welie/blessed/BluetoothCentralManager;->access$700(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    iget-object v1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v1, p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$900(Lcom/welie/blessed/BluetoothCentralManager;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    .line 184
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-virtual {p1, p2, v0}, Lcom/welie/blessed/BluetoothCentralManager;->connectPeripheral(Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/BluetoothPeripheralCallback;)V

    .line 187
    :cond_1
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$800(Lcom/welie/blessed/BluetoothCentralManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2

    .line 188
    iget-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$5;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {p1}, Lcom/welie/blessed/BluetoothCentralManager;->access$1000(Lcom/welie/blessed/BluetoothCentralManager;)V

    .line 190
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
