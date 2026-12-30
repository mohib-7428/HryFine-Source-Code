.class public final Lcom/five_corp/ad/internal/logger/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Lcom/five_corp/ad/internal/beacon/b;

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/five_corp/ad/internal/logger/b;->a:I

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    iget-object v0, p2, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lcom/five_corp/ad/internal/logger/b;->b:Ljava/lang/String;

    if-eqz p2, :cond_1

    iget-object p1, p2, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    :cond_1
    iput-object p1, p0, Lcom/five_corp/ad/internal/logger/b;->c:Ljava/lang/String;

    iput-object p3, p0, Lcom/five_corp/ad/internal/logger/b;->d:Lcom/five_corp/ad/internal/beacon/b;

    iput-object p4, p0, Lcom/five_corp/ad/internal/logger/b;->e:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/five_corp/ad/internal/logger/b;
    .locals 3

    new-instance v0, Lcom/five_corp/ad/internal/logger/b;

    const/4 v1, 0x4

    const/4 v2, 0x0

    .line 2
    invoke-direct {v0, v1, v2, v2, p0}, Lcom/five_corp/ad/internal/logger/b;-><init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/lang/Throwable;)Lcom/five_corp/ad/internal/logger/b;
    .locals 3

    new-instance v0, Lcom/five_corp/ad/internal/logger/b;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x6

    .line 1
    invoke-direct {v0, v2, v1, v1, p0}, Lcom/five_corp/ad/internal/logger/b;-><init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V

    return-object v0
.end method
