.class public Lcom/ys/module/utils/MyCountTimer;
.super Landroid/os/CountDownTimer;
.source "MyCountTimer.java"


# static fields
.field private static TIME_COUNT:I = 0xea60


# instance fields
.field private btn:Landroid/widget/TextView;

.field private endResId:I

.field private endStrRid:I

.field private handler:Landroid/os/Handler;

.field private normalColor:I

.field private timingColor:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJLandroid/widget/Button;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    .line 23
    iput-object p5, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    .line 24
    iput p6, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/Button;II)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/ys/module/utils/MyCountTimer;-><init>(Landroid/widget/TextView;)V

    .line 55
    iput p2, p0, Lcom/ys/module/utils/MyCountTimer;->normalColor:I

    .line 56
    iput p3, p0, Lcom/ys/module/utils/MyCountTimer;->timingColor:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 4

    .line 48
    sget v0, Lcom/ys/module/utils/MyCountTimer;->TIME_COUNT:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    .line 49
    iput-object p1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    .line 50
    sget p1, Lcom/ys/module/R$string;->get_code_text:I

    iput p1, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;II)V
    .locals 4

    int-to-long v0, p3

    const-wide/16 v2, 0x3e8

    .line 28
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 p3, 0x0

    .line 17
    iput p3, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    .line 29
    iput-object p1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    .line 30
    iput p2, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;III)V
    .locals 4

    int-to-long v0, p4

    const-wide/16 v2, 0x3e8

    .line 34
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 35
    iput-object p1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    .line 36
    iput p2, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    .line 37
    iput p3, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;ILandroid/os/Handler;)V
    .locals 4

    .line 41
    sget v0, Lcom/ys/module/utils/MyCountTimer;->TIME_COUNT:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    .line 42
    iput-object p1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    .line 43
    iput p2, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    .line 44
    iput-object p3, p0, Lcom/ys/module/utils/MyCountTimer;->handler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 61
    iget v0, p0, Lcom/ys/module/utils/MyCountTimer;->normalColor:I

    if-lez v0, :cond_0

    .line 62
    iget-object v1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    iget v1, p0, Lcom/ys/module/utils/MyCountTimer;->endStrRid:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 65
    iget-object v0, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 66
    iget v0, p0, Lcom/ys/module/utils/MyCountTimer;->endResId:I

    if-eqz v0, :cond_1

    .line 67
    iget-object v2, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/ys/module/utils/MyCountTimer;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_2

    .line 70
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    return-void
.end method

.method public onTick(J)V
    .locals 4

    .line 76
    iget v0, p0, Lcom/ys/module/utils/MyCountTimer;->timingColor:I

    if-lez v0, :cond_0

    .line 77
    iget-object v1, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 80
    iget-object v0, p0, Lcom/ys/module/utils/MyCountTimer;->btn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
