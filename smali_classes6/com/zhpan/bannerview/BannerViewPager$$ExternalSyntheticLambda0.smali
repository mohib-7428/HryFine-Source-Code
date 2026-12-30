.class public final synthetic Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/zhpan/bannerview/BaseBannerAdapter$PageClickListener;


# instance fields
.field public final synthetic f$0:Lcom/zhpan/bannerview/BannerViewPager;

.field public final synthetic f$1:Lcom/zhpan/bannerview/BannerViewPager$OnPageClickListener;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/zhpan/bannerview/BannerViewPager;Lcom/zhpan/bannerview/BannerViewPager$OnPageClickListener;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$0:Lcom/zhpan/bannerview/BannerViewPager;

    iput-object p2, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$1:Lcom/zhpan/bannerview/BannerViewPager$OnPageClickListener;

    iput-boolean p3, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onPageClick(Landroid/view/View;II)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$0:Lcom/zhpan/bannerview/BannerViewPager;

    iget-object v1, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$1:Lcom/zhpan/bannerview/BannerViewPager$OnPageClickListener;

    iget-boolean v2, p0, Lcom/zhpan/bannerview/BannerViewPager$$ExternalSyntheticLambda0;->f$2:Z

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/zhpan/bannerview/BannerViewPager;->$r8$lambda$oiXJxf-RQMjyMoZOMgsckgGfLs8(Lcom/zhpan/bannerview/BannerViewPager;Lcom/zhpan/bannerview/BannerViewPager$OnPageClickListener;ZLandroid/view/View;II)V

    return-void
.end method
