.class Lcom/lhzl/sportmodule/SportSummaryActivity$2;
.super Lcom/github/mikephil/charting/formatter/ValueFormatter;
.source "SportSummaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/SportSummaryActivity;->initClimbSpeedChart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/SportSummaryActivity;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity$2;->this$0:Lcom/lhzl/sportmodule/SportSummaryActivity;

    invoke-direct {p0}, Lcom/github/mikephil/charting/formatter/ValueFormatter;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormattedValue(F)Ljava/lang/String;
    .locals 0

    .line 286
    invoke-static {p1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
