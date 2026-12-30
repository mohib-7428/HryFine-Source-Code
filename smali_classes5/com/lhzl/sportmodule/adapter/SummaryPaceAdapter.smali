.class public Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;
.super Landroid/widget/BaseAdapter;
.source "SummaryPaceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private inflater:Landroid/view/LayoutInflater;

.field private paceFastest:D

.field private paceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;"
        }
    .end annotation
.end field

.field private paceSlowest:D


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    if-nez p2, :cond_0

    .line 55
    iget-object p2, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->inflater:Landroid/view/LayoutInflater;

    sget p3, Lcom/lhzl/sportmodule/R$layout;->item_summary_pace_info:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 56
    new-instance p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;

    invoke-direct {p3, p0, p2}, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;-><init>(Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;Landroid/view/View;)V

    .line 57
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;

    .line 62
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    .line 63
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->isComplete()Z

    move-result v0

    if-nez v0, :cond_1

    .line 64
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->kmTv:Landroid/widget/TextView;

    const-string v1, "<1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 67
    :cond_1
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->kmTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getDistance()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    :goto_1
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    .line 71
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    invoke-virtual {v0, v2, v1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->setItemProgress(FI)V

    goto :goto_2

    .line 73
    :cond_2
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v4

    iget-wide v6, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceFastest:D

    cmpl-double v0, v4, v6

    if-nez v0, :cond_3

    .line 74
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v1

    iget-wide v4, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceSlowest:D

    div-double/2addr v1, v4

    double-to-float v1, v1

    invoke-virtual {v0, v1, v3}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->setItemProgress(FI)V

    goto :goto_2

    .line 75
    :cond_3
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v3

    iget-wide v5, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceSlowest:D

    cmpl-double v0, v3, v5

    if-nez v0, :cond_4

    .line 76
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    const/4 v1, 0x2

    invoke-virtual {v0, v2, v1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->setItemProgress(FI)V

    goto :goto_2

    .line 78
    :cond_4
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->paceView:Lcom/lhzl/sportmodule/view/SummaryItemPaceView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceSlowest:D

    div-double/2addr v2, v4

    double-to-float v2, v2

    invoke-virtual {v0, v2, v1}, Lcom/lhzl/sportmodule/view/SummaryItemPaceView;->setItemProgress(FI)V

    .line 81
    :goto_2
    iget-object p3, p3, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter$ViewHolder;->time_tv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public updateData(Ljava/util/List;DD)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;DD)V"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 87
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 88
    iput-wide p2, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceFastest:D

    .line 89
    iput-wide p4, p0, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->paceSlowest:D

    .line 90
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->notifyDataSetChanged()V

    return-void
.end method
