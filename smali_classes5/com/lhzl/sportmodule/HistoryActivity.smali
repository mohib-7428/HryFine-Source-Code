.class public Lcom/lhzl/sportmodule/HistoryActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HistoryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private adapter:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

.field private historyList:Landroid/widget/ListView;

.field private historyStatusView:Landroid/view/View;

.field private mGlobalAction:Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/lhzl/sportmodule/HistoryActivity;)Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/lhzl/sportmodule/HistoryActivity;->mGlobalAction:Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    return-object p0
.end method

.method static synthetic lambda$onClick$4(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 0

    .line 137
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$onCreate$1(JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 0

    .line 85
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object p3

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->deleteByKey(Ljava/lang/Object;)V

    .line 86
    const-string/jumbo p0, "share_name_restore_sport_id"

    invoke-static {p0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 87
    const-string/jumbo p0, "share_name_restore_path_list"

    invoke-static {p0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 88
    invoke-virtual {p2, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setCancelable(Z)V

    .line 89
    invoke-virtual {p2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->dismiss()V

    return-void
.end method

.method private showPopup(Landroid/view/View;)V
    .locals 7

    const/4 v0, 0x4

    .line 156
    new-array v0, v0, [Ljava/lang/String;

    const-string/jumbo v1, "\u5065\u6b65"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string/jumbo v1, "\u8dd1\u6b65"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string/jumbo v4, "\u9a91\u884c"

    aput-object v4, v0, v1

    const-string/jumbo v1, "\u5ba4\u5185\u8dd1"

    const/4 v4, 0x3

    aput-object v1, v0, v4

    .line 162
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 164
    invoke-static {v1, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 166
    new-instance v0, Landroid/widget/ArrayAdapter;

    sget v5, Lcom/lhzl/sportmodule/R$layout;->simple_list_item:I

    invoke-direct {v0, p0, v5, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 167
    new-instance v1, Lcom/lhzl/sportmodule/HistoryActivity$1;

    invoke-direct {v1, p0}, Lcom/lhzl/sportmodule/HistoryActivity$1;-><init>(Lcom/lhzl/sportmodule/HistoryActivity;)V

    const/16 v5, 0x96

    .line 179
    invoke-static {p0, v5}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x12c

    .line 180
    invoke-static {p0, v6}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v6

    .line 178
    invoke-static {p0, v5, v6, v0, v1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopups;->listPopup(Landroid/content/Context;IILandroid/widget/BaseAdapter;Landroid/widget/AdapterView$OnItemClickListener;)Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    move-result-object v0

    .line 183
    invoke-virtual {v0, v4}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->animStyle(I)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    .line 184
    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->preferredDirection(I)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    .line 185
    invoke-virtual {v0, v3}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->shadow(Z)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    const/16 v1, 0xa

    .line 186
    invoke-static {p0, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->edgeProtection(I)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    const/4 v1, 0x5

    .line 187
    invoke-static {p0, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->offsetYIfTop(I)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    .line 188
    invoke-static {p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->skinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)Lcom/qmuiteam/qmui/widget/popup/QMUIBasePopup;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    .line 189
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;->show(Landroid/view/View;)Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->mGlobalAction:Lcom/qmuiteam/qmui/widget/popup/QMUIPopup;

    return-void
.end method


# virtual methods
.method synthetic lambda$onClick$5$com-lhzl-sportmodule-HistoryActivity(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 1

    .line 139
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 140
    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 141
    invoke-virtual {p0, p2}, Lcom/lhzl/sportmodule/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    .line 142
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-lhzl-sportmodule-HistoryActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 58
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/lhzl/sportmodule/SportSummaryActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    iget-object p2, p0, Lcom/lhzl/sportmodule/HistoryActivity;->adapter:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

    invoke-virtual {p2, p3}, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object p2

    const-string p3, "selectRecordId"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 60
    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-lhzl-sportmodule-HistoryActivity(JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 0

    .line 92
    new-instance p4, Landroid/content/Intent;

    const-class p5, Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {p4, p0, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 93
    const-string p5, "restoreDataID"

    invoke-virtual {p4, p5, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 94
    invoke-virtual {p0, p4}, Lcom/lhzl/sportmodule/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    .line 95
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setCancelable(Z)V

    .line 96
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-lhzl-sportmodule-HistoryActivity(JLcom/lhzl/sportmodule/database/bean/SportDataBean;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Landroid/view/View;ILjava/lang/String;)V
    .locals 2

    .line 0
    const/4 p5, 0x1

    if-nez p6, :cond_0

    .line 75
    new-instance p3, Landroid/content/Intent;

    const-class p6, Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {p3, p0, p6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 76
    const-string p6, "restoreDataID"

    invoke-virtual {p3, p6, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 77
    invoke-virtual {p0, p3}, Lcom/lhzl/sportmodule/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    .line 78
    invoke-virtual {p4, p5}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setCancelable(Z)V

    .line 79
    invoke-virtual {p4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->dismiss()V

    goto :goto_0

    :cond_0
    if-ne p6, p5, :cond_2

    .line 81
    invoke-virtual {p3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide p6

    const-wide/high16 v0, 0x4049000000000000L    # 50.0

    cmpg-double p6, p6, v0

    if-ltz p6, :cond_1

    invoke-virtual {p3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide p6

    const-wide/16 v0, 0xf

    cmp-long p3, p6, v0

    if-gez p3, :cond_3

    .line 82
    :cond_1
    new-instance p3, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    invoke-direct {p3, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;-><init>(Landroid/content/Context;)V

    sget p6, Lcom/lhzl/sportmodule/R$string;->sport_can_not_save_msg:I

    .line 83
    invoke-virtual {p3, p6}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setMessage(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    move-result-object p3

    sget p6, Lcom/lhzl/sportmodule/R$string;->text_end:I

    new-instance p7, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda2;

    invoke-direct {p7, p1, p2, p4}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda2;-><init>(JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;)V

    .line 84
    invoke-virtual {p3, p6, p7}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(ILcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p3

    check-cast p3, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    sget p6, Lcom/lhzl/sportmodule/R$string;->sport_continue:I

    new-instance p7, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;

    invoke-direct {p7, p0, p1, p2, p4}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda3;-><init>(Lcom/lhzl/sportmodule/HistoryActivity;JLcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;)V

    .line 91
    invoke-virtual {p3, p6, p7}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(ILcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    .line 97
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object p1

    const/4 p2, 0x0

    .line 98
    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->setCancelable(Z)V

    .line 99
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    goto :goto_0

    .line 102
    :cond_2
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->deleteByKey(Ljava/lang/Object;)V

    .line 103
    const-string/jumbo p1, "share_name_restore_sport_id"

    invoke-static {p1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 104
    const-string/jumbo p1, "share_name_restore_path_list"

    invoke-static {p1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 106
    :cond_3
    :goto_0
    invoke-virtual {p4, p5}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setCancelable(Z)V

    .line 107
    invoke-virtual {p4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->dismiss()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 130
    sget v1, Lcom/lhzl/sportmodule/R$id;->history_start_sport_tv:I

    if-ne v0, v1, :cond_1

    .line 131
    invoke-static {p0}, Lcom/lhzl/sportmodule/utils/SportUtils;->isLocationOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->showPopup(Landroid/view/View;)V

    goto :goto_0

    .line 134
    :cond_0
    new-instance p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    invoke-direct {p1, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v0, "\u8bf7\u5f00\u542f\u5b9a\u4f4d\u529f\u80fd"

    .line 135
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    const-string/jumbo v0, "\u8bf7\u5148\u6253\u5f00\u5b9a\u4f4d\u529f\u80fd\uff0c\u5426\u5219\u65e0\u6cd5\u8bb0\u5f55\u8fd0\u52a8\u8f68\u8ff9\u3002"

    .line 136
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    move-result-object p1

    new-instance v0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda4;-><init>()V

    .line 137
    const-string/jumbo v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(Ljava/lang/CharSequence;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    new-instance v0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda5;-><init>(Lcom/lhzl/sportmodule/HistoryActivity;)V

    .line 138
    const-string/jumbo v1, "\u53bb\u8bbe\u7f6e"

    invoke-virtual {p1, v1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(Ljava/lang/CharSequence;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    .line 143
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object p1

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->setCancelable(Z)V

    .line 145
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    sget p1, Lcom/lhzl/sportmodule/R$layout;->activity_history:I

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->setContentView(I)V

    .line 49
    sget p1, Lcom/lhzl/sportmodule/R$id;->history_status_view:I

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->historyStatusView:Landroid/view/View;

    .line 50
    sget p1, Lcom/lhzl/sportmodule/R$id;->history_list:I

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->historyList:Landroid/widget/ListView;

    .line 51
    sget p1, Lcom/lhzl/sportmodule/R$id;->history_start_sport_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/HistoryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 54
    iget-object v0, p0, Lcom/lhzl/sportmodule/HistoryActivity;->historyStatusView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    new-instance p1, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

    invoke-direct {p1, p0}, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->adapter:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

    .line 56
    iget-object v0, p0, Lcom/lhzl/sportmodule/HistoryActivity;->historyList:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 57
    iget-object p1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->historyList:Landroid/widget/ListView;

    new-instance v0, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/sportmodule/HistoryActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const-wide/16 v0, -0x1

    .line 63
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string/jumbo v2, "share_name_restore_sport_id"

    invoke-static {v2, p1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->getData(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-eqz p1, :cond_0

    .line 66
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object p1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->query(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    .line 67
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 68
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setGravityCenter(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object v0

    const-string/jumbo v1, "\u662f\u5426\u6062\u590d\u4e0a\u6b21\u8fd0\u52a8"

    .line 69
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    const/4 v1, 0x0

    .line 70
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setAddCancelBtn(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    .line 71
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setAllowDrag(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    .line 72
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setNeedRightMark(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object v0

    new-instance v4, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v2, v3, p1}, Lcom/lhzl/sportmodule/HistoryActivity$$ExternalSyntheticLambda1;-><init>(Lcom/lhzl/sportmodule/HistoryActivity;JLcom/lhzl/sportmodule/database/bean/SportDataBean;)V

    .line 73
    invoke-virtual {v0, v4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->setOnSheetItemClickListener(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder$OnSheetItemClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object p1

    const-string/jumbo v0, "\u73b0\u5728\u6062\u590d"

    .line 109
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->addItem(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object p1

    const-string/jumbo v0, "\u505c\u6b62\u5e76\u4fdd\u5b58"

    .line 110
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->addItem(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object p1

    const-string/jumbo v0, "\u4e0d\u6062\u590d"

    .line 111
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->addItem(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomListSheetBuilder;->build()Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    move-result-object p1

    .line 113
    invoke-virtual {p1, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setCancelable(Z)V

    .line 114
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->show()V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 152
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 120
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 121
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->queryAllEnd()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 122
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 123
    iget-object v1, p0, Lcom/lhzl/sportmodule/HistoryActivity;->adapter:Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/adapter/SportHistoryAdapter;->updateData(Ljava/util/List;)V

    :cond_0
    return-void
.end method
