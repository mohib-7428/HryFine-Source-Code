.class Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;
.super Landroid/os/Handler;
.source "ProgressPieView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/filippudak/ProgressPieView/ProgressPieView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnimationHandler"
.end annotation


# instance fields
.field private mAnimateTo:I

.field final synthetic this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;


# direct methods
.method private constructor <init>(Lcom/filippudak/ProgressPieView/ProgressPieView;)V
    .locals 0

    .line 599
    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/filippudak/ProgressPieView/ProgressPieView;Lcom/filippudak/ProgressPieView/ProgressPieView$1;)V
    .locals 0

    .line 599
    invoke-direct {p0, p1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;-><init>(Lcom/filippudak/ProgressPieView/ProgressPieView;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 609
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$100(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result p1

    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->mAnimateTo:I

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    .line 610
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$100(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->setProgress(I)V

    .line 611
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$200(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {p0, v1, v2, v3}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 612
    :cond_0
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$100(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result p1

    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->mAnimateTo:I

    if-ge p1, v0, :cond_1

    .line 613
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$100(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->setProgress(I)V

    .line 614
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->this$0:Lcom/filippudak/ProgressPieView/ProgressPieView;

    invoke-static {p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->access$200(Lcom/filippudak/ProgressPieView/ProgressPieView;)I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {p0, v1, v2, v3}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 616
    :cond_1
    invoke-virtual {p0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->removeMessages(I)V

    :goto_0
    return-void
.end method

.method public setAnimateTo(I)V
    .locals 0

    .line 604
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->mAnimateTo:I

    return-void
.end method
