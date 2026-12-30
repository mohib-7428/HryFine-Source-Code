.class public final enum Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;
.super Ljava/lang/Enum;
.source "QMUISkinManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/skin/QMUISkinManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DispatchListenStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

.field public static final enum LISTEN_ON_HIERARCHY_CHANGE:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

.field public static final enum LISTEN_ON_LAYOUT:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 707
    new-instance v0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    const-string v1, "LISTEN_ON_LAYOUT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->LISTEN_ON_LAYOUT:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    .line 708
    new-instance v1, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    const-string v2, "LISTEN_ON_HIERARCHY_CHANGE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->LISTEN_ON_HIERARCHY_CHANGE:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    .line 706
    filled-new-array {v0, v1}, [Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    move-result-object v0

    sput-object v0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->$VALUES:[Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 706
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;
    .locals 1

    .line 706
    const-class v0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    return-object p0
.end method

.method public static values()[Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;
    .locals 1

    .line 706
    sget-object v0, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->$VALUES:[Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    invoke-virtual {v0}, [Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    return-object v0
.end method
