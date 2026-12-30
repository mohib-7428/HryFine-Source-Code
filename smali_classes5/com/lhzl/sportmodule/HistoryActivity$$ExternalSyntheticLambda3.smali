.class public final synthetic Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;


# instance fields
.field public final synthetic f$0:Lcom/lhzl/sportmodule/HistoryActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;


# direct methods
.method public synthetic constructor <init>(Lcom/lhzl/sportmodule/HistoryActivity;JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$0:Lcom/lhzl/sportmodule/HistoryActivity;

    iput-wide p2, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$1:J

    iput-object p4, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$2:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    return-void
.end method


# virtual methods
.method public final onClick(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$0:Lcom/lhzl/sportmodule/HistoryActivity;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$1:J

    iget-object v3, p0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;->f$2:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/lhzl/sportmodule/HistoryActivity;->lambda$onCreate$2$com-lhzl-sportmodule-HistoryActivity(JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V

    return-void
.end method
