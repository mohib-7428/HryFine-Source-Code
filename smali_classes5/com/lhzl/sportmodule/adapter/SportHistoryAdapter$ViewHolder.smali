.class Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "SportHistoryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field dateTv:Landroid/widget/TextView;

.field distanceTv:Landroid/widget/TextView;

.field durationTv:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;


# direct methods
.method public constructor <init>(Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;Landroid/view/View;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->this$0:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    sget p1, Lcom/lhzl/sportmodule/R$id;->sport_history_distance_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->distanceTv:Landroid/widget/TextView;

    .line 82
    sget p1, Lcom/lhzl/sportmodule/R$id;->sport_history_duration_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->durationTv:Landroid/widget/TextView;

    .line 83
    sget p1, Lcom/lhzl/sportmodule/R$id;->sport_history_date_tv:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->dateTv:Landroid/widget/TextView;

    return-void
.end method
