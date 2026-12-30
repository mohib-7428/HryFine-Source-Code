.class Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;
.super Ljava/lang/Object;
.source "TextBannerView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/superluo/textbannerlibrary/TextBannerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnimRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/superluo/textbannerlibrary/TextBannerView;


# direct methods
.method private constructor <init>(Lcom/superluo/textbannerlibrary/TextBannerView;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/superluo/textbannerlibrary/TextBannerView;Lcom/superluo/textbannerlibrary/TextBannerView$1;)V
    .locals 0

    .line 196
    invoke-direct {p0, p1}, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;-><init>(Lcom/superluo/textbannerlibrary/TextBannerView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 200
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$400(Lcom/superluo/textbannerlibrary/TextBannerView;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$500(Lcom/superluo/textbannerlibrary/TextBannerView;)I

    move-result v1

    iget-object v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v2}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$600(Lcom/superluo/textbannerlibrary/TextBannerView;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$700(Lcom/superluo/textbannerlibrary/TextBannerView;II)V

    .line 202
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$000(Lcom/superluo/textbannerlibrary/TextBannerView;)Landroid/widget/ViewFlipper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ViewFlipper;->showNext()V

    .line 203
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$800(Lcom/superluo/textbannerlibrary/TextBannerView;)I

    move-result v1

    iget-object v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v2}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$900(Lcom/superluo/textbannerlibrary/TextBannerView;)I

    move-result v2

    add-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/superluo/textbannerlibrary/TextBannerView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-virtual {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->stopViewAnimator()V

    :goto_0
    return-void
.end method
