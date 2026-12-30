.class public final Lcom/ironsource/xa;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/ironsource/xa;

.field public static final b:Ljava/lang/String; = "aid"

.field public static final c:Ljava/lang/String; = "ap"

.field public static final d:Ljava/lang/String; = "ts"

.field public static final e:Ljava/lang/String; = "rt"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/xa;

    invoke-direct {v0}, Lcom/ironsource/xa;-><init>()V

    sput-object v0, Lcom/ironsource/xa;->a:Lcom/ironsource/xa;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
