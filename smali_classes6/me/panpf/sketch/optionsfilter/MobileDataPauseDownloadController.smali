.class public Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;
.super Ljava/lang/Object;
.source "MobileDataPauseDownloadController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;
    }
.end annotation


# instance fields
.field private configuration:Lme/panpf/sketch/Configuration;

.field private opened:Z

.field private receiver:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Configuration;)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;

    invoke-virtual {p1}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;-><init>(Landroid/content/Context;Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;)V

    iput-object v0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->receiver:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;

    .line 25
    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->configuration:Lme/panpf/sketch/Configuration;

    return-void
.end method

.method static synthetic access$300(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->updateStatus(Landroid/content/Context;)V

    return-void
.end method

.method private updateStatus(Landroid/content/Context;)V
    .locals 3

    .line 61
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 62
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 64
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 68
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 73
    :goto_0
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {p1, v2}, Lme/panpf/sketch/Configuration;->setPauseDownloadEnabled(Z)Lme/panpf/sketch/Configuration;

    return-void
.end method


# virtual methods
.method public isOpened()Z
    .locals 1

    .line 32
    iget-boolean v0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->opened:Z

    return v0
.end method

.method public setOpened(Z)V
    .locals 1

    .line 41
    iget-boolean v0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->opened:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 44
    :cond_0
    iput-boolean p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->opened:Z

    if-eqz p1, :cond_1

    .line 47
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->receiver:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;

    invoke-static {p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->access$000(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->updateStatus(Landroid/content/Context;)V

    .line 48
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->receiver:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;

    invoke-static {p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->access$100(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)V

    goto :goto_0

    .line 50
    :cond_1
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->configuration:Lme/panpf/sketch/Configuration;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lme/panpf/sketch/Configuration;->setPauseDownloadEnabled(Z)Lme/panpf/sketch/Configuration;

    .line 51
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->receiver:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;

    invoke-static {p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->access$200(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)V

    :goto_0
    return-void
.end method
