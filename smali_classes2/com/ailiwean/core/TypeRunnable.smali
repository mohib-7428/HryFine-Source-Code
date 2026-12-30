.class public Lcom/ailiwean/core/TypeRunnable;
.super Ljava/lang/Object;
.source "TypeRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/TypeRunnable$Range;
    }
.end annotation


# static fields
.field public static final NORMAL:I = 0x0

.field public static final OTHER:I = 0x2

.field public static final SCALE:I = 0x1


# instance fields
.field private final runnable:Ljava/lang/Runnable;

.field final type:I


# direct methods
.method private constructor <init>(ILjava/lang/Runnable;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lcom/ailiwean/core/TypeRunnable;->type:I

    .line 22
    iput-object p2, p0, Lcom/ailiwean/core/TypeRunnable;->runnable:Ljava/lang/Runnable;

    return-void
.end method

.method public static create(ILjava/lang/Runnable;)Lcom/ailiwean/core/TypeRunnable;
    .locals 1

    .line 27
    new-instance v0, Lcom/ailiwean/core/TypeRunnable;

    invoke-direct {v0, p0, p1}, Lcom/ailiwean/core/TypeRunnable;-><init>(ILjava/lang/Runnable;)V

    return-object v0
.end method


# virtual methods
.method public getType()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/ailiwean/core/TypeRunnable;->type:I

    return v0
.end method

.method public run()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/ailiwean/core/TypeRunnable;->runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
