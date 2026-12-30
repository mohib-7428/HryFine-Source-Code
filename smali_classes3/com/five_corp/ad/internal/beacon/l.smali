.class public final Lcom/five_corp/ad/internal/beacon/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:J

.field public final c:Lcom/five_corp/ad/internal/viewability/c;

.field public final d:Lcom/five_corp/ad/internal/beacon/k;


# direct methods
.method public constructor <init>(Ljava/lang/String;JLcom/five_corp/ad/internal/viewability/c;Lcom/five_corp/ad/internal/beacon/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/beacon/l;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/five_corp/ad/internal/beacon/l;->b:J

    iput-object p4, p0, Lcom/five_corp/ad/internal/beacon/l;->c:Lcom/five_corp/ad/internal/viewability/c;

    iput-object p5, p0, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    return-void
.end method
