.class Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;
.super Ljava/lang/Object;
.source "ScrollBarHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/ScrollBarHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HiddenScrollBarRunner"
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/zoom/ScrollBarHelper;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/zoom/ScrollBarHelper;Lme/panpf/sketch/zoom/ScrollBarHelper$1;)V
    .locals 0

    .line 140
    invoke-direct {p0, p1}, Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;-><init>(Lme/panpf/sketch/zoom/ScrollBarHelper;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 144
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;->this$0:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-static {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->access$100(Lme/panpf/sketch/zoom/ScrollBarHelper;)Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->start()V

    return-void
.end method
