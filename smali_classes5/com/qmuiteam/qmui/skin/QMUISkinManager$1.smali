.class final Lcom/qmuiteam/qmui/skin/QMUISkinManager$1;
.super Ljava/lang/Object;
.source "QMUISkinManager.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategySelector;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/skin/QMUISkinManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public select(Landroid/view/ViewGroup;)Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;
    .locals 1

    .line 84
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_1

    instance-of v0, p1, Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_1

    instance-of v0, p1, Landroid/widget/AdapterView;

    if-nez v0, :cond_1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Lcom/qmuiteam/qmui/skin/annotation/QMUISkinListenWithHierarchyChange;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    sget-object p1, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->LISTEN_ON_LAYOUT:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    return-object p1

    .line 88
    :cond_1
    :goto_0
    sget-object p1, Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;->LISTEN_ON_HIERARCHY_CHANGE:Lcom/qmuiteam/qmui/skin/QMUISkinManager$DispatchListenStrategy;

    return-object p1
.end method
