.class public Lcom/welie/blessed/BluetoothPeripheralManager;
.super Ljava/lang/Object;
.source "BluetoothPeripheralManager.java"


# static fields
.field private static final ADDRESS_IS_NULL:Ljava/lang/String; = "address is null"

.field private static final BLUETOOTH_MANAGER_IS_NULL:Ljava/lang/String; = "BluetoothManager is null"

.field protected static final CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

.field private static final CENTRAL_IS_NULL:Ljava/lang/String; = "central is null"

.field private static final CHARACTERISTIC_IS_NULL:Ljava/lang/String; = "characteristic is null"

.field private static final CHARACTERISTIC_VALUE_IS_NULL:Ljava/lang/String; = "characteristic value is null"

.field private static final CONTEXT_IS_NULL:Ljava/lang/String; = "context is null"

.field private static final DEVICE_IS_NULL:Ljava/lang/String; = "device is null"

.field private static final SERVICE_IS_NULL:Ljava/lang/String; = "service is null"

.field private static final TAG:Ljava/lang/String; = "BluetoothPeripheralManager"


# instance fields
.field private final adapterStateReceiver:Landroid/content/BroadcastReceiver;

.field protected final advertiseCallback:Landroid/bluetooth/le/AdvertiseCallback;

.field private final bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

.field protected final bluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

.field private final bluetoothLeAdvertiser:Landroid/bluetooth/le/BluetoothLeAdvertiser;

.field private final bluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private final callback:Lcom/welie/blessed/BluetoothPeripheralManagerCallback;

.field private centralManager:Lcom/welie/blessed/BluetoothCentralManager;

.field private final centralsWantingIndications:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final centralsWantingNotifications:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final commandQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private volatile commandQueueBusy:Z

.field private final connectedCentralsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/welie/blessed/BluetoothCentral;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private currentNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private currentNotifyValue:[B

.field private currentReadValue:[B

.field private final mainHandler:Landroid/os/Handler;

.field private final writeLongCharacteristicTemporaryBytes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            "[B>;"
        }
    .end annotation
.end field

.field private final writeLongDescriptorTemporaryBytes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothGattDescriptor;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/welie/blessed/BluetoothPeripheralManager;->CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothManager;Lcom/welie/blessed/BluetoothPeripheralManagerCallback;)V
    .locals 3

    .line 486
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralManager:Lcom/welie/blessed/BluetoothCentralManager;

    .line 94
    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueue:Ljava/util/Queue;

    .line 95
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->writeLongCharacteristicTemporaryBytes:Ljava/util/HashMap;

    .line 96
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->writeLongDescriptorTemporaryBytes:Ljava/util/HashMap;

    .line 97
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    .line 98
    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 101
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyValue:[B

    .line 102
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentReadValue:[B

    .line 103
    iput-boolean v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueueBusy:Z

    .line 105
    new-instance v0, Lcom/welie/blessed/BluetoothPeripheralManager$1;

    invoke-direct {v0, p0}, Lcom/welie/blessed/BluetoothPeripheralManager$1;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;)V

    iput-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

    .line 444
    new-instance v1, Lcom/welie/blessed/BluetoothPeripheralManager$2;

    invoke-direct {v1, p0}, Lcom/welie/blessed/BluetoothPeripheralManager$2;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;)V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->advertiseCallback:Landroid/bluetooth/le/AdvertiseCallback;

    .line 791
    new-instance v1, Lcom/welie/blessed/BluetoothPeripheralManager$7;

    invoke-direct {v1, p0}, Lcom/welie/blessed/BluetoothPeripheralManager$7;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;)V

    iput-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->adapterStateReceiver:Landroid/content/BroadcastReceiver;

    .line 487
    const-string v2, "context is null"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    iput-object v2, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->context:Landroid/content/Context;

    .line 488
    const-string v2, "Callback is null"

    invoke-static {p3, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/welie/blessed/BluetoothPeripheralManagerCallback;

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->callback:Lcom/welie/blessed/BluetoothPeripheralManagerCallback;

    .line 489
    const-string p3, "BluetoothManager is null"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/bluetooth/BluetoothManager;

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothManager:Landroid/bluetooth/BluetoothManager;

    .line 490
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p3

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 491
    invoke-virtual {p3}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object p3

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothLeAdvertiser:Landroid/bluetooth/le/BluetoothLeAdvertiser;

    .line 492
    invoke-virtual {p2, p1, v0}, Landroid/bluetooth/BluetoothManager;->openGattServer(Landroid/content/Context;Landroid/bluetooth/BluetoothGattServerCallback;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object p2

    iput-object p2, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    .line 495
    new-instance p2, Landroid/content/IntentFilter;

    const-string p3, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 496
    invoke-virtual {p1, v1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Lcom/welie/blessed/BluetoothPeripheralManager;)Lcom/welie/blessed/BluetoothCentralManager;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralManager:Lcom/welie/blessed/BluetoothCentralManager;

    return-object p0
.end method

.method static synthetic access$100(Lcom/welie/blessed/BluetoothPeripheralManager;)Ljava/util/Map;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/welie/blessed/BluetoothPeripheralManager;[BI)[B
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/welie/blessed/BluetoothPeripheralManager;->chopValue([BI)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Lcom/welie/blessed/BluetoothPeripheralManager;[B)[B
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->nonnullOf([B)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lcom/welie/blessed/BluetoothPeripheralManager;)Ljava/util/HashMap;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->writeLongCharacteristicTemporaryBytes:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/welie/blessed/BluetoothPeripheralManager;)Ljava/util/HashMap;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->writeLongDescriptorTemporaryBytes:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->supportsIndicate(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->supportsNotify(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lcom/welie/blessed/BluetoothPeripheralManager;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/welie/blessed/BluetoothPeripheralManager;)[B
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyValue:[B

    return-object p0
.end method

.method static synthetic access$1802(Lcom/welie/blessed/BluetoothPeripheralManager;[B)[B
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyValue:[B

    return-object p1
.end method

.method static synthetic access$1900(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;[BZ)Z
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/welie/blessed/BluetoothPeripheralManager;->internalNotifyCharacteristicChanged(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;[BZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/welie/blessed/BluetoothPeripheralManager;)Landroid/bluetooth/BluetoothGattServer;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/welie/blessed/BluetoothPeripheralManager;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->handleAdapterState(I)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 72
    sget-object v0, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/welie/blessed/BluetoothPeripheralManager;)Lcom/welie/blessed/BluetoothPeripheralManagerCallback;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->callback:Lcom/welie/blessed/BluetoothPeripheralManagerCallback;

    return-object p0
.end method

.method static synthetic access$500(Lcom/welie/blessed/BluetoothPeripheralManager;)Landroid/os/Handler;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothDevice;)Lcom/welie/blessed/BluetoothCentral;
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentral(Landroid/bluetooth/BluetoothDevice;)Lcom/welie/blessed/BluetoothCentral;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->removeCentral(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic access$800(Lcom/welie/blessed/BluetoothPeripheralManager;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->completedCommand()V

    return-void
.end method

.method static synthetic access$900(Lcom/welie/blessed/BluetoothPeripheralManager;)[B
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentReadValue:[B

    return-object p0
.end method

.method static synthetic access$902(Lcom/welie/blessed/BluetoothPeripheralManager;[B)[B
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentReadValue:[B

    return-object p1
.end method

.method private cancelAllConnectionsWhenBluetoothOff()V
    .locals 4

    .line 824
    invoke-virtual {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->getConnectedCentrals()Ljava/util/Set;

    move-result-object v0

    .line 825
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/welie/blessed/BluetoothCentral;

    .line 826
    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServerCallback:Landroid/bluetooth/BluetoothGattServerCallback;

    iget-object v3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3}, Landroid/bluetooth/BluetoothGattServerCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothDevice;II)V

    goto :goto_0

    .line 828
    :cond_0
    invoke-virtual {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->onAdvertisingStopped()V

    return-void
.end method

.method private cancelConnection(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    .line 693
    const-string v0, "device is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 695
    sget-object v0, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/welie/blessed/BluetoothPeripheralManager;->notNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "cancelConnection with \'%s\' (%s)"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 696
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGattServer;->cancelConnection(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method private chopValue([BI)[B
    .locals 2

    const/4 v0, 0x0

    .line 839
    new-array v0, v0, [B

    if-nez p1, :cond_0

    return-object v0

    .line 843
    :cond_0
    array-length v1, p1

    if-gt p2, v1, :cond_1

    .line 844
    array-length v0, p1

    invoke-static {p1, p2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private completedCommand()V
    .locals 1

    .line 733
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    const/4 v0, 0x0

    .line 734
    iput-boolean v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueueBusy:Z

    .line 735
    invoke-direct {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->nextCommand()V

    return-void
.end method

.method private doesNotSupportNotifying(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 1

    .line 883
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->supportsIndicate(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->supportsNotify(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private enqueue(Ljava/lang/Runnable;)Z
    .locals 2

    .line 720
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 722
    invoke-direct {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->nextCommand()V

    goto :goto_0

    .line 724
    :cond_0
    sget-object v0, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v1, "could not enqueue command"

    invoke-static {v0, v1}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return p1
.end method

.method private getCentral(Landroid/bluetooth/BluetoothDevice;)Lcom/welie/blessed/BluetoothCentral;
    .locals 2

    .line 776
    const-string v0, "device is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 778
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/welie/blessed/BluetoothCentral;

    if-nez v0, :cond_0

    .line 780
    new-instance v0, Lcom/welie/blessed/BluetoothCentral;

    invoke-direct {v0, p1}, Lcom/welie/blessed/BluetoothCentral;-><init>(Landroid/bluetooth/BluetoothDevice;)V

    :cond_0
    return-object v0
.end method

.method private getCentralsByAddress(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/welie/blessed/BluetoothCentral;",
            ">;"
        }
    .end annotation

    .line 941
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 942
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 943
    invoke-virtual {p0, v1}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentral(Ljava/lang/String;)Lcom/welie/blessed/BluetoothCentral;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getConnectedDevices()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothManager:Landroid/bluetooth/BluetoothManager;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothManager;->getConnectedDevices(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private handleAdapterState(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 812
    :pswitch_0
    sget-object p1, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turning off"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 815
    :pswitch_1
    sget-object p1, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turned on"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 818
    :pswitch_2
    sget-object p1, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turning on"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 808
    :pswitch_3
    sget-object p1, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turned off"

    invoke-static {p1, v0}, Lcom/welie/blessed/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    invoke-direct {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->cancelAllConnectionsWhenBluetoothOff()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private internalNotifyCharacteristicChanged(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;[BZ)Z
    .locals 2

    .line 670
    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyValue:[B

    .line 671
    iput-object p2, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->currentNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 673
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    .line 674
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0, p1, p2, p4, p3}, Landroid/bluetooth/BluetoothGattServer;->notifyCharacteristicChanged(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z[B)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    .line 677
    :cond_1
    invoke-virtual {p2, p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 678
    iget-object p3, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {p3, p1, p2, p4}, Landroid/bluetooth/BluetoothGattServer;->notifyCharacteristicChanged(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p1

    return p1
.end method

.method private nextCommand()V
    .locals 3

    .line 743
    monitor-enter p0

    .line 745
    :try_start_0
    iget-boolean v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueueBusy:Z

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 748
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-nez v0, :cond_1

    .line 749
    monitor-exit p0

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 752
    iput-boolean v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->commandQueueBusy:Z

    .line 753
    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/welie/blessed/BluetoothPeripheralManager$6;

    invoke-direct {v2, p0, v0}, Lcom/welie/blessed/BluetoothPeripheralManager$6;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 765
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private nonnullOf([B)[B
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 871
    new-array p1, p1, [B

    :cond_0
    return-object p1
.end method

.method private notifyCharacteristicChanged([BLandroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    .locals 7

    .line 649
    const-string v0, "characteristic value is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 650
    const-string v0, "device is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 651
    const-string v0, "characteristic is null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 653
    invoke-direct {p0, p3}, Lcom/welie/blessed/BluetoothPeripheralManager;->doesNotSupportNotifying(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 655
    :cond_0
    new-instance v6, Lcom/welie/blessed/BluetoothPeripheralManager$5;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p1

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/welie/blessed/BluetoothPeripheralManager$5;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;[BZ)V

    invoke-direct {p0, v6}, Lcom/welie/blessed/BluetoothPeripheralManager;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method private removeCentral(Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 786
    const-string v0, "device is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 788
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private supportsIndicate(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 0

    .line 879
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result p1

    and-int/lit8 p1, p1, 0x20

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private supportsNotify(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 0

    .line 875
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result p1

    and-int/lit8 p1, p1, 0x10

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public add(Landroid/bluetooth/BluetoothGattService;)Z
    .locals 1

    .line 557
    const-string v0, "service is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 559
    new-instance v0, Lcom/welie/blessed/BluetoothPeripheralManager$4;

    invoke-direct {v0, p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager$4;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;Landroid/bluetooth/BluetoothGattService;)V

    invoke-direct {p0, v0}, Lcom/welie/blessed/BluetoothPeripheralManager;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method protected addCentralWantingIndications(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/BluetoothCentral;)V
    .locals 2

    .line 887
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    .line 889
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 890
    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 892
    :cond_0
    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected addCentralWantingNotifications(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/BluetoothCentral;)V
    .locals 2

    .line 896
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    .line 898
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 899
    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 901
    :cond_0
    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cancelConnection(Lcom/welie/blessed/BluetoothCentral;)V
    .locals 1

    .line 688
    const-string v0, "central is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 689
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->cancelConnection(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public close()V
    .locals 2

    .line 511
    invoke-virtual {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->stopAdvertising()V

    .line 512
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->adapterStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 513
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattServer;->close()V

    return-void
.end method

.method copyOf([B)[B
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 857
    new-array p1, p1, [B

    goto :goto_0

    :cond_0
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getCentral(Ljava/lang/String;)Lcom/welie/blessed/BluetoothCentral;
    .locals 1

    .line 770
    const-string v0, "address is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 771
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/welie/blessed/BluetoothCentral;

    return-object p1
.end method

.method public getCentralsWantingIndications(Landroid/bluetooth/BluetoothGattCharacteristic;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            ")",
            "Ljava/util/Set<",
            "Lcom/welie/blessed/BluetoothCentral;",
            ">;"
        }
    .end annotation

    .line 931
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_0

    .line 932
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentralsByAddress(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getCentralsWantingNotifications(Landroid/bluetooth/BluetoothGattCharacteristic;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            ")",
            "Ljava/util/Set<",
            "Lcom/welie/blessed/BluetoothCentral;",
            ">;"
        }
    .end annotation

    .line 936
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_0

    .line 937
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentralsByAddress(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getConnectedCentrals()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/welie/blessed/BluetoothCentral;",
            ">;"
        }
    .end annotation

    .line 709
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->connectedCentralsMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 710
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getServices()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothGattService;",
            ">;"
        }
    .end annotation

    .line 596
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattServer;->getServices()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method notNull(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 861
    const-string p1, ""

    :cond_0
    return-object p1
.end method

.method public notifyCharacteristicChanged([BLandroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 4

    .line 610
    const-string v0, "characteristic value is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 611
    const-string v0, "characteristic is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 613
    invoke-direct {p0, p2}, Lcom/welie/blessed/BluetoothPeripheralManager;->doesNotSupportNotifying(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 616
    :cond_0
    invoke-virtual {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->getConnectedCentrals()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/welie/blessed/BluetoothCentral;

    .line 617
    invoke-virtual {p0, p1, v3, p2}, Lcom/welie/blessed/BluetoothPeripheralManager;->notifyCharacteristicChanged([BLcom/welie/blessed/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v3

    if-nez v3, :cond_1

    move v2, v1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public notifyCharacteristicChanged([BLcom/welie/blessed/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 4

    .line 636
    const-string v0, "central is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 637
    const-string v0, "characteristic value is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 638
    const-string v0, "characteristic is null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 640
    iget-object v0, p2, Lcom/welie/blessed/BluetoothCentral;->device:Landroid/bluetooth/BluetoothDevice;

    .line 641
    invoke-direct {p0, p3}, Lcom/welie/blessed/BluetoothPeripheralManager;->supportsIndicate(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0, p3}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentralsWantingIndications(Landroid/bluetooth/BluetoothGattCharacteristic;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-nez v1, :cond_1

    .line 642
    invoke-virtual {p0, p3}, Lcom/welie/blessed/BluetoothPeripheralManager;->getCentralsWantingNotifications(Landroid/bluetooth/BluetoothGattCharacteristic;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return v2

    .line 645
    :cond_1
    invoke-virtual {p0, p1}, Lcom/welie/blessed/BluetoothPeripheralManager;->copyOf([B)[B

    move-result-object p1

    invoke-direct {p0, p1, v0, p3, v1}, Lcom/welie/blessed/BluetoothPeripheralManager;->notifyCharacteristicChanged([BLandroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p1

    return p1
.end method

.method protected onAdvertisingStopped()V
    .locals 2

    .line 470
    sget-object v0, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string v1, "advertising stopped"

    invoke-static {v0, v1}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/welie/blessed/BluetoothPeripheralManager$3;

    invoke-direct {v1, p0}, Lcom/welie/blessed/BluetoothPeripheralManager$3;-><init>(Lcom/welie/blessed/BluetoothPeripheralManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public remove(Landroid/bluetooth/BluetoothGattService;)Z
    .locals 1

    .line 577
    const-string v0, "service is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 579
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGattServer;->removeService(Landroid/bluetooth/BluetoothGattService;)Z

    move-result p1

    return p1
.end method

.method public removeAllServices()V
    .locals 1

    .line 586
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothGattServer:Landroid/bluetooth/BluetoothGattServer;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattServer;->clearServices()V

    return-void
.end method

.method protected removeCentralFromWantingAnything(Lcom/welie/blessed/BluetoothCentral;)V
    .locals 2

    .line 919
    invoke-virtual {p1}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p1

    .line 921
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 922
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 925
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 926
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-void
.end method

.method protected removeCentralWantingIndications(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/BluetoothCentral;)V
    .locals 1

    .line 905
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingIndications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 907
    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected removeCentralWantingNotifications(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/welie/blessed/BluetoothCentral;)V
    .locals 1

    .line 912
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralsWantingNotifications:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 914
    invoke-virtual {p2}, Lcom/welie/blessed/BluetoothCentral;->getAddress()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setCentralManager(Lcom/welie/blessed/BluetoothCentralManager;)V
    .locals 0

    .line 500
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/welie/blessed/BluetoothCentralManager;

    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->centralManager:Lcom/welie/blessed/BluetoothCentralManager;

    return-void
.end method

.method public startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;)V
    .locals 2

    .line 527
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isMultipleAdvertisementSupported()Z

    move-result v0

    if-nez v0, :cond_0

    .line 528
    sget-object p1, Lcom/welie/blessed/BluetoothPeripheralManager;->TAG:Ljava/lang/String;

    const-string p2, "device does not support advertising"

    invoke-static {p1, p2}, Lcom/welie/blessed/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 530
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothLeAdvertiser:Landroid/bluetooth/le/BluetoothLeAdvertiser;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->advertiseCallback:Landroid/bluetooth/le/AdvertiseCallback;

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V

    :goto_0
    return-void
.end method

.method public stopAdvertising()V
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->bluetoothLeAdvertiser:Landroid/bluetooth/le/BluetoothLeAdvertiser;

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheralManager;->advertiseCallback:Landroid/bluetooth/le/AdvertiseCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->stopAdvertising(Landroid/bluetooth/le/AdvertiseCallback;)V

    .line 539
    invoke-virtual {p0}, Lcom/welie/blessed/BluetoothPeripheralManager;->onAdvertisingStopped()V

    return-void
.end method
