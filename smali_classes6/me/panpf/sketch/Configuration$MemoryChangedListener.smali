.class Lme/panpf/sketch/Configuration$MemoryChangedListener;
.super Ljava/lang/Object;
.source "Configuration.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/Configuration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MemoryChangedListener"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 789
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 790
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/Configuration$MemoryChangedListener;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 805
    iget-object v0, p0, Lme/panpf/sketch/Configuration$MemoryChangedListener;->context:Landroid/content/Context;

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->onLowMemory()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 795
    iget-object v0, p0, Lme/panpf/sketch/Configuration$MemoryChangedListener;->context:Landroid/content/Context;

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/Sketch;->onTrimMemory(I)V

    return-void
.end method
