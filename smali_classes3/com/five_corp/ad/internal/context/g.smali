.class public final Lcom/five_corp/ad/internal/context/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lcom/five_corp/ad/MediationInfo;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/five_corp/ad/internal/context/g;->c:Lcom/five_corp/ad/MediationInfo;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/five_corp/ad/MediationInfo;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/five_corp/ad/internal/context/g;->c:Lcom/five_corp/ad/MediationInfo;

    return-void
.end method
