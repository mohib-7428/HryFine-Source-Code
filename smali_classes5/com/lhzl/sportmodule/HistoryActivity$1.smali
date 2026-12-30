.class Lcom/lhzl/sportmodule/HistoryActivity$1;
.super Ljava/lang/Object;
.source "HistoryActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/HistoryActivity;->showPopup(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/HistoryActivity;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/HistoryActivity;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity$1;->this$0:Lcom/lhzl/sportmodule/HistoryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 170
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/lhzl/sportmodule/HistoryActivity$1;->this$0:Lcom/lhzl/sportmodule/HistoryActivity;

    const-class p4, Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 171
    const-string/jumbo p2, "sportMode"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 172
    iget-object p2, p0, Lcom/lhzl/sportmodule/HistoryActivity$1;->this$0:Lcom/lhzl/sportmodule/HistoryActivity;

    invoke-virtual {p2, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    .line 173
    iget-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity$1;->this$0:Lcom/lhzl/sportmodule/HistoryActivity;

    invoke-static {p1}, Lcom/lhzl/sportmodule/HistoryActivity;->access$000(Lcom/lhzl/sportmodule/HistoryActivity;)Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 174
    iget-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity$1;->this$0:Lcom/lhzl/sportmodule/HistoryActivity;

    invoke-static {p1}, Lcom/lhzl/sportmodule/HistoryActivity;->access$000(Lcom/lhzl/sportmodule/HistoryActivity;)Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->dismiss()V

    :cond_0
    return-void
.end method
