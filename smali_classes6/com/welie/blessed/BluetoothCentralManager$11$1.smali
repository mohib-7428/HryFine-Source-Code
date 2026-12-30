.class Lcom/welie/blessed/BluetoothCentralManager$11$1;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/welie/blessed/BluetoothCentralManager$11;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/welie/blessed/BluetoothCentralManager$11;

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothCentralManager$11;I)V
    .locals 0

    .line 1091
    iput-object p1, p0, Lcom/welie/blessed/BluetoothCentralManager$11$1;->this$1:Lcom/welie/blessed/BluetoothCentralManager$11;

    iput p2, p0, Lcom/welie/blessed/BluetoothCentralManager$11$1;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1094
    iget-object v0, p0, Lcom/welie/blessed/BluetoothCentralManager$11$1;->this$1:Lcom/welie/blessed/BluetoothCentralManager$11;

    iget-object v0, v0, Lcom/welie/blessed/BluetoothCentralManager$11;->this$0:Lcom/welie/blessed/BluetoothCentralManager;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothCentralManager;->access$300(Lcom/welie/blessed/BluetoothCentralManager;)Lcom/welie/blessed/BluetoothCentralManagerCallback;

    move-result-object v0

    iget v1, p0, Lcom/welie/blessed/BluetoothCentralManager$11$1;->val$state:I

    invoke-virtual {v0, v1}, Lcom/welie/blessed/BluetoothCentralManagerCallback;->onBluetoothAdapterStateChanged(I)V

    return-void
.end method
