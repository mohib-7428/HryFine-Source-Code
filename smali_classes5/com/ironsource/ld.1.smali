.class public Lcom/ironsource/ld;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/ld$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Lcom/ironsource/pd;

.field private e:I

.field private f:I


# direct methods
.method private constructor <init>(ZZZLcom/ironsource/pd;II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p1, p0, Lcom/ironsource/ld;->a:Z

    .line 3
    iput-boolean p2, p0, Lcom/ironsource/ld;->b:Z

    .line 4
    iput-boolean p3, p0, Lcom/ironsource/ld;->c:Z

    .line 5
    iput-object p4, p0, Lcom/ironsource/ld;->d:Lcom/ironsource/pd;

    .line 6
    iput p5, p0, Lcom/ironsource/ld;->e:I

    .line 7
    iput p6, p0, Lcom/ironsource/ld;->f:I

    return-void
.end method

.method synthetic constructor <init>(ZZZLcom/ironsource/pd;IILcom/ironsource/ld-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/ironsource/ld;-><init>(ZZZLcom/ironsource/pd;II)V

    return-void
.end method


# virtual methods
.method public a()Lcom/ironsource/pd;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/ld;->d:Lcom/ironsource/pd;

    return-object v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/ironsource/ld;->e:I

    return v0
.end method

.method public c()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/ironsource/ld;->f:I

    return v0
.end method

.method public d()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/ironsource/ld;->b:Z

    return v0
.end method

.method public e()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/ironsource/ld;->a:Z

    return v0
.end method

.method public f()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/ironsource/ld;->c:Z

    return v0
.end method
