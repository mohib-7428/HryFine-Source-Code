.class public final synthetic Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder$OnSheetItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/lhzl/sportmodule/HistoryActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/lhzl/sportmodule/database/bean/SportDataBean;


# direct methods
.method public synthetic constructor <init>(Lcom/lhzl/sportmodule/HistoryActivity;JLcom/lhzl/sportmodule/database/bean/SportDataBean;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$0:Lcom/lhzl/sportmodule/HistoryActivity;

    iput-wide p2, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$1:J

    iput-object p4, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$2:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    return-void
.end method


# virtual methods
.method public final onClick(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Landroid/view/View;ILjava/lang/String;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$0:Lcom/lhzl/sportmodule/HistoryActivity;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$1:J

    iget-object v3, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;->f$2:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v0 .. v7}, Lcom/lhzl/sportmodule/HistoryActivity;->lambda$onCreate$3$com-lhzl-sportmodule-HistoryActivity(JLcom/lhzl/sportmodule/database/bean/SportDataBean;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method
