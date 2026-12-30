.class Lcom/welie/blessed/BluetoothPeripheral$25;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/welie/blessed/BluetoothPeripheral;->setPreferredPhy(Lcom/welie/blessed/PhyType;Lcom/welie/blessed/PhyType;Lcom/welie/blessed/PhyOptions;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/welie/blessed/BluetoothPeripheral;

.field final synthetic val$phyOptions:Lcom/welie/blessed/PhyOptions;

.field final synthetic val$rxPhy:Lcom/welie/blessed/PhyType;

.field final synthetic val$txPhy:Lcom/welie/blessed/PhyType;


# direct methods
.method constructor <init>(Lcom/welie/blessed/BluetoothPeripheral;Lcom/welie/blessed/PhyType;Lcom/welie/blessed/PhyType;Lcom/welie/blessed/PhyOptions;)V
    .locals 0

    .line 1628
    iput-object p1, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    iput-object p2, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$txPhy:Lcom/welie/blessed/PhyType;

    iput-object p3, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$rxPhy:Lcom/welie/blessed/PhyType;

    iput-object p4, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$phyOptions:Lcom/welie/blessed/PhyOptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1631
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$3400(Lcom/welie/blessed/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1632
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 1633
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1402(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 1634
    invoke-static {}, Lcom/welie/blessed/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$txPhy:Lcom/welie/blessed/PhyType;

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$rxPhy:Lcom/welie/blessed/PhyType;

    iget-object v3, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$phyOptions:Lcom/welie/blessed/PhyOptions;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setting preferred Phy: tx = %s, rx = %s, options = %s"

    invoke-static {v0, v2, v1}, Lcom/welie/blessed/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1635
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iget-object v1, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$txPhy:Lcom/welie/blessed/PhyType;

    iget v1, v1, Lcom/welie/blessed/PhyType;->mask:I

    iget-object v2, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$rxPhy:Lcom/welie/blessed/PhyType;

    iget v2, v2, Lcom/welie/blessed/PhyType;->mask:I

    iget-object v3, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->val$phyOptions:Lcom/welie/blessed/PhyOptions;

    iget v3, v3, Lcom/welie/blessed/PhyOptions;->value:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothGatt;->setPreferredPhy(III)V

    .line 1637
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ne v0, v1, :cond_1

    .line 1640
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/welie/blessed/BluetoothPeripheral;->access$1402(Lcom/welie/blessed/BluetoothPeripheral;I)I

    .line 1641
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$800(Lcom/welie/blessed/BluetoothPeripheral;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/welie/blessed/BluetoothPeripheral$25$1;

    invoke-direct {v1, p0}, Lcom/welie/blessed/BluetoothPeripheral$25$1;-><init>(Lcom/welie/blessed/BluetoothPeripheral$25;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1650
    :cond_0
    iget-object v0, p0, Lcom/welie/blessed/BluetoothPeripheral$25;->this$0:Lcom/welie/blessed/BluetoothPeripheral;

    invoke-static {v0}, Lcom/welie/blessed/BluetoothPeripheral;->access$1200(Lcom/welie/blessed/BluetoothPeripheral;)V

    :cond_1
    :goto_0
    return-void
.end method
