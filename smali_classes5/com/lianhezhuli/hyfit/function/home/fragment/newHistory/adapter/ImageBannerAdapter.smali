.class public Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;
.super Lcom/youth/banner/adapter/BannerAdapter;
.source "ImageBannerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/youth/banner/adapter/BannerAdapter<",
        "Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;",
        "Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;",
        ">;"
    }
.end annotation


# instance fields
.field handler:Landroid/os/Handler;

.field networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Lcom/youth/banner/adapter/BannerAdapter;-><init>(Ljava/util/List;)V

    .line 36
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->handler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public onBindView(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;II)V
    .locals 10

    .line 59
    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getDisplay_style()I

    move-result p3

    const/4 p4, 0x1

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ne p3, p4, :cond_0

    .line 60
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 61
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->rlBigCard:Landroid/widget/RelativeLayout;

    invoke-virtual {p3, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 62
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivBigBanner:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 63
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->cardView:Landroidx/cardview/widget/CardView;

    invoke-virtual {p3, v0}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 64
    invoke-static {}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->createGlideEngine()Lcom/lianhezhuli/hyfit/utils/GlideEngine;

    move-result-object p3

    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getBanner()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivBigBanner:Landroid/widget/ImageView;

    invoke-virtual {p3, p4, v2, v3}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->loadRoundedImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 65
    invoke-static {}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->createGlideEngine()Lcom/lianhezhuli/hyfit/utils/GlideEngine;

    move-result-object p3

    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getIcon()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivGameIcon:Landroid/widget/ImageView;

    invoke-virtual {p3, p4, v2, v3}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->loadRoundedImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto/16 :goto_0

    .line 66
    :cond_0
    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getDisplay_style()I

    move-result p3

    const/4 p4, 0x4

    if-ne p3, p4, :cond_1

    .line 67
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 68
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivBigBanner:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 69
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->rlBigCard:Landroid/widget/RelativeLayout;

    invoke-virtual {p3, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 70
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->cardView:Landroidx/cardview/widget/CardView;

    invoke-virtual {p3, v1}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 71
    invoke-static {}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->createGlideEngine()Lcom/lianhezhuli/hyfit/utils/GlideEngine;

    move-result-object p3

    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getBanner()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivBigBanner:Landroid/widget/ImageView;

    invoke-virtual {p3, p4, v2, v3}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->loadRoundedImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 72
    invoke-static {}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->createGlideEngine()Lcom/lianhezhuli/hyfit/utils/GlideEngine;

    move-result-object p3

    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getIcon()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->ivGameIcon:Landroid/widget/ImageView;

    invoke-virtual {p3, p4, v2, v3}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->loadRoundedImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 74
    new-instance p3, Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    iget-object p4, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->itemView:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->playerView:Landroidx/media3/ui/PlayerView;

    .line 75
    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getVideo()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getBanner()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$1;

    invoke-direct {v9, p0, p1, p2}, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$1;-><init>(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;)V

    move-object v4, p3

    invoke-direct/range {v4 .. v9}, Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;-><init>(Landroid/content/Context;Landroidx/media3/ui/PlayerView;Ljava/lang/String;Ljava/lang/String;Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer$OnVideoPreparedListener;)V

    iput-object p3, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    .line 94
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "data.getVideo()="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getVideo()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    .line 95
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "data.getBanner()="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getBanner()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    goto :goto_0

    .line 97
    :cond_1
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->rlBigCard:Landroid/widget/RelativeLayout;

    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 99
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->rlBigCard:Landroid/widget/RelativeLayout;

    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 100
    invoke-static {}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->createGlideEngine()Lcom/lianhezhuli/hyfit/utils/GlideEngine;

    move-result-object p3

    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getBanner()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3, p4, v2, v3}, Lcom/lianhezhuli/hyfit/utils/GlideEngine;->loadRoundedImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 104
    :goto_0
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->tvGameName:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getDescription()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 106
    iget-object p3, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->tvGameInfo:Landroid/widget/TextView;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 107
    iget-object p1, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->tvGameInfo:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;->getDescription()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 109
    :cond_2
    iget-object p1, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->tvGameInfo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method public bridge synthetic onBindView(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 34
    check-cast p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;

    check-cast p2, Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->onBindView(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;Lcom/lianhezhuli/hyfit/network/bean/GpGameBeanV2$PersonalGameItemBean;II)V

    return-void
.end method

.method public onCreateHolder(Landroid/view/ViewGroup;I)Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;
    .locals 1

    .line 43
    invoke-static {}, Lcom/lianhezhuli/hyfit/MyApp;->getApplication()Lcom/lianhezhuli/hyfit/MyApp;

    move-result-object p1

    const p2, 0x7f0d00f7

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 49
    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    new-instance p2, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;

    invoke-direct {p2, p0, p1}, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;-><init>(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public bridge synthetic onCreateHolder(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->onCreateHolder(Landroid/view/ViewGroup;I)Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;

    invoke-virtual {p0, p1}, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->onViewRecycled(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;)V
    .locals 1

    .line 138
    invoke-super {p0, p1}, Lcom/youth/banner/adapter/BannerAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 139
    iget-object v0, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->playerView:Landroidx/media3/ui/PlayerView;

    if-eqz v0, :cond_0

    .line 141
    iget-object p1, p1, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter$ImageHolder;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->getPlayer()Landroidx/media3/common/Player;

    move-result-object p1

    iget-object v0, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    iget-object v0, v0, Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-ne p1, v0, :cond_0

    .line 142
    iget-object p1, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    invoke-virtual {p1}, Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;->release()V

    const/4 p1, 0x0

    .line 143
    iput-object p1, p0, Lcom/lianhezhuli/hyfit/function/home/fragment/newHistory/adapter/ImageBannerAdapter;->networkLoopPlayer:Lcom/lianhezhuli/hyfit/utils/NetworkLoopPlayer;

    :cond_0
    return-void
.end method
