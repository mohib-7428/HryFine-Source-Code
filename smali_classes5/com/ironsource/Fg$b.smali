.class public final Lcom/ironsource/Fg$b;
.super Lcom/ironsource/Fg;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/Fg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final a:Lcom/ironsource/Fg$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/Fg$b;

    invoke-direct {v0}, Lcom/ironsource/Fg$b;-><init>()V

    sput-object v0, Lcom/ironsource/Fg$b;->a:Lcom/ironsource/Fg$b;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, v0}, Lcom/ironsource/Fg;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method
