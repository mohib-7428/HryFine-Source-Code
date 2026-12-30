.class public final Lcom/five_corp/ad/internal/viewability/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/viewability/a;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/ArrayList;

.field public final d:Lcom/five_corp/ad/internal/hub/global/b;

.field public final e:Lcom/five_corp/ad/internal/time/a;

.field public f:J


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/ad/j;Ljava/lang/String;Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/internal/time/a;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/five_corp/ad/internal/viewability/b;->f:J

    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/b;->a:Lcom/five_corp/ad/internal/viewability/a;

    new-instance p1, Ljava/util/ArrayList;

    if-eqz p2, :cond_0

    iget-object p2, p2, Lcom/five_corp/ad/internal/ad/j;->a:Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/b;->c:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/five_corp/ad/internal/viewability/b;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/five_corp/ad/internal/viewability/b;->d:Lcom/five_corp/ad/internal/hub/global/b;

    iput-object p5, p0, Lcom/five_corp/ad/internal/viewability/b;->e:Lcom/five_corp/ad/internal/time/a;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method
