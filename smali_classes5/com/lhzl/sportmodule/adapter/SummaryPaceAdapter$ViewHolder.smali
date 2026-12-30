.class Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "SummaryPaceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field kmTv:Landroid/widget/TextView;

.field paceTv:Landroid/widget/TextView;

.field paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

.field final synthetic this$0:Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

.field time_tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;Landroid/view/View;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->this$0:Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    sget p1, Lcom/lhzl/sportmodule/R$id;->item_summary_pace_km_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->kmTv:Landroid/widget/TextView;

    .line 101
    sget p1, Lcom/lhzl/sportmodule/R$id;->item_summary_pace_time_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->time_tv:Landroid/widget/TextView;

    .line 102
    sget p1, Lcom/lhzl/sportmodule/R$id;->item_summary_pace_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceTv:Landroid/widget/TextView;

    .line 103
    sget p1, Lcom/lhzl/sportmodule/R$id;->item_summary_pace_progress_view:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    return-void
.end method
