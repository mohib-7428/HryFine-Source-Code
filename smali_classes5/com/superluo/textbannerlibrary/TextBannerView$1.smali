.class Lcom/superluo/textbannerlibrary/TextBannerView$1;
.super Ljava/lang/Object;
.source "TextBannerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/superluo/textbannerlibrary/TextBannerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/superluo/textbannerlibrary/TextBannerView;


# direct methods
.method constructor <init>(Lcom/superluo/textbannerlibrary/TextBannerView;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView$1;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 165
    iget-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView$1;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {p1}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$000(Lcom/superluo/textbannerlibrary/TextBannerView;)Landroid/widget/ViewFlipper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ViewFlipper;->getDisplayedChild()I

    move-result p1

    .line 166
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$1;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$100(Lcom/superluo/textbannerlibrary/TextBannerView;)Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView$1;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$100(Lcom/superluo/textbannerlibrary/TextBannerView;)Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView$1;->this$0:Lcom/superluo/textbannerlibrary/TextBannerView;

    invoke-static {v1}, Lcom/superluo/textbannerlibrary/TextBannerView;->access$200(Lcom/superluo/textbannerlibrary/TextBannerView;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;->onItemClick(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
