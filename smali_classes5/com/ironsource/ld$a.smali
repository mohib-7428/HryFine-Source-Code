.class public Lcom/ironsource/ld$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/ld;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Lcom/ironsource/pd;

.field private e:I

.field private f:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/ironsource/ld$a;->a:Z

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/ironsource/ld$a;->b:Z

    .line 4
    iput-boolean v0, p0, Lcom/ironsource/ld$a;->c:Z

    const/4 v1, 0x0

    .line 5
    iput-object v1, p0, Lcom/ironsource/ld$a;->d:Lcom/ironsource/pd;

    .line 6
    iput v0, p0, Lcom/ironsource/ld$a;->e:I

    .line 7
    iput v0, p0, Lcom/ironsource/ld$a;->f:I

    return-void
.end method


# virtual methods
.method public a(Z)Lcom/ironsource/ld$a;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/ironsource/ld$a;->a:Z

    return-object p0
.end method

.method public a(ZI)Lcom/ironsource/ld$a;
    .locals 0

    .line 5
    iput-boolean p1, p0, Lcom/ironsource/ld$a;->c:Z

    .line 6
    iput p2, p0, Lcom/ironsource/ld$a;->f:I

    return-object p0
.end method

.method public a(ZLcom/ironsource/pd;I)Lcom/ironsource/ld$a;
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/ironsource/ld$a;->b:Z

    if-nez p2, :cond_0

    .line 3
    sget-object p2, Lcom/ironsource/pd;->b:Lcom/ironsource/pd;

    :cond_0
    iput-object p2, p0, Lcom/ironsource/ld$a;->d:Lcom/ironsource/pd;

    .line 4
    iput p3, p0, Lcom/ironsource/ld$a;->e:I

    return-object p0
.end method

.method public a()Lcom/ironsource/ld;
    .locals 9

    .line 7
    new-instance v8, Lcom/ironsource/ld;

    iget-boolean v1, p0, Lcom/ironsource/ld$a;->a:Z

    iget-boolean v2, p0, Lcom/ironsource/ld$a;->b:Z

    iget-boolean v3, p0, Lcom/ironsource/ld$a;->c:Z

    iget-object v4, p0, Lcom/ironsource/ld$a;->d:Lcom/ironsource/pd;

    iget v5, p0, Lcom/ironsource/ld$a;->e:I

    iget v6, p0, Lcom/ironsource/ld$a;->f:I

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/ironsource/ld;-><init>(ZZZLcom/ironsource/pd;IILcom/ironsource/ld-IA;)V

    return-object v8
.end method
