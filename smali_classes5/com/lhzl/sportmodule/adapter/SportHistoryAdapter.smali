.class public Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;
.super Landroid/widget/BaseAdapter;
.source "SportHistoryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private dataBeans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/bean/SportDataBean;",
            ">;"
        }
    .end annotation
.end field

.field private decimalFormat:Ljava/text/DecimalFormat;

.field private inflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 28
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->decimalFormat:Ljava/text/DecimalFormat;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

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
    .locals 7

    if-nez p2, :cond_0

    .line 55
    iget-object p2, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->inflater:Landroid/view/LayoutInflater;

    sget p3, Lcom/lhzl/sportmodule/R$layout;->item_sport_history:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 56
    new-instance p3, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;

    invoke-direct {p3, p0, p2}, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;-><init>(Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;Landroid/view/View;)V

    .line 57
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;

    .line 62
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    .line 63
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->distanceTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v3

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "km"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v0, p3, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->durationTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object p3, p3, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter$ViewHolder;->dateTv:Landroid/widget/TextView;

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public updateData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/bean/SportDataBean;",
            ">;)V"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 71
    iget-object v0, p0, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->dataBeans:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 72
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->notifyDataSetChanged()V

    return-void
.end method
