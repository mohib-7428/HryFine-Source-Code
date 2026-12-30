.class public final Lcom/ironsource/Dd;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/Dd$a;
    }
.end annotation


# static fields
.field public static final a:Lcom/ironsource/Dd$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/ironsource/Dd$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ironsource/Dd$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ironsource/Dd;->a:Lcom/ironsource/Dd$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
