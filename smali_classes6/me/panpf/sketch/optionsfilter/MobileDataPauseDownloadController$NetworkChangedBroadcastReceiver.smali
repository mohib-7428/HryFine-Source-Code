.class Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MobileDataPauseDownloadController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkChangedBroadcastReceiver"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private weakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->context:Landroid/content/Context;

    .line 85
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->weakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic access$000(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)Landroid/content/Context;
    .locals 0

    .line 79
    iget-object p0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->register()V

    return-void
.end method

.method static synthetic access$200(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->unregister()V

    return-void
.end method

.method private register()V
    .locals 3

    .line 100
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 102
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private unregister()V
    .locals 1

    .line 108
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 110
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 90
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 91
    iget-object p2, p0, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController$NetworkChangedBroadcastReceiver;->weakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    if-eqz p2, :cond_0

    .line 93
    invoke-static {p2, p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->access$300(Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;Landroid/content/Context;)V

    :cond_0
    return-void
.end method
