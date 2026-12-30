.class public final Lcom/five_corp/ad/AdReportDialogActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/five_corp/ad/AdReportDialogActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u00042\u00020\u0001:\u0001\u0004B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/five_corp/ad/AdReportDialogActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/five_corp/ad/AdReportDialogActivity$Companion;

.field public static final EXTRA_IS_FULLSCREEN:Ljava/lang/String; = "is_fullscreen"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/five_corp/ad/AdReportDialogActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/five_corp/ad/AdReportDialogActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/five_corp/ad/AdReportDialogActivity;->Companion:Lcom/five_corp/ad/AdReportDialogActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/Window;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "getDecorView(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0xb06

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 3
    new-instance v2, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;-><init>(Landroid/view/Window;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    return-void
.end method

.method public static final a(Landroid/view/Window;II)V
    .locals 0

    .line 4
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const/4 v1, 0x3

    .line 2
    invoke-static {p0, v2, v2, v1, v2}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 4
    :cond_0
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    const/16 v1, 0x22

    const/4 v3, 0x0

    if-lt v0, v1, :cond_1

    .line 7
    invoke-virtual {p0, v3, v3, v3}, Landroidx/appcompat/app/AppCompatActivity;->overrideActivityTransition(III)V

    .line 8
    invoke-virtual {p0, p1, v3, v3}, Landroidx/appcompat/app/AppCompatActivity;->overrideActivityTransition(III)V

    .line 9
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "is_fullscreen"

    invoke-virtual {v4, v5, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 10
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v4, 0x1e

    if-lt v0, v4, :cond_2

    .line 12
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 13
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 14
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v5

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v6

    or-int/2addr v5, v6

    invoke-interface {v4, v5}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 15
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v4, 0x2

    .line 16
    invoke-interface {p1, v4}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    goto :goto_0

    .line 17
    :cond_2
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v4, 0x600

    .line 18
    invoke-virtual {p1, v4}, Landroid/view/Window;->addFlags(I)V

    .line 19
    invoke-static {p1}, Lcom/five_corp/ad/AdReportDialogActivity;->a(Landroid/view/Window;)V

    .line 20
    :cond_3
    :goto_0
    sget-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    if-nez p1, :cond_4

    new-instance p1, Lcom/five_corp/ad/internal/ad_report/a;

    invoke-direct {p1}, Lcom/five_corp/ad/internal/ad_report/a;-><init>()V

    sput-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    :cond_4
    sget-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    .line 21
    iget-object v4, p1, Lcom/five_corp/ad/internal/ad_report/a;->a:Lcom/five_corp/ad/internal/ad_report/c;

    .line 22
    iput-object v2, p1, Lcom/five_corp/ad/internal/ad_report/a;->a:Lcom/five_corp/ad/internal/ad_report/c;

    iput-object v2, p1, Lcom/five_corp/ad/internal/ad_report/a;->b:Lcom/five_corp/ad/internal/ad_report/b;

    if-eqz v4, :cond_5

    invoke-interface {v4, p0}, Lcom/five_corp/ad/internal/ad_report/c;->a(Lcom/five_corp/ad/AdReportDialogActivity;)V

    return-void

    .line 23
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    if-ge v0, v1, :cond_6

    .line 24
    invoke-virtual {p0, v3, v3}, Landroidx/appcompat/app/AppCompatActivity;->overridePendingTransition(II)V

    :cond_6
    return-void
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    if-nez p1, :cond_0

    new-instance p1, Lcom/five_corp/ad/internal/ad_report/a;

    invoke-direct {p1}, Lcom/five_corp/ad/internal/ad_report/a;-><init>()V

    sput-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    :cond_0
    sget-object p1, Lcom/five_corp/ad/internal/ad_report/d;->a:Lcom/five_corp/ad/internal/ad_report/a;

    .line 3
    iget-object v0, p1, Lcom/five_corp/ad/internal/ad_report/a;->a:Lcom/five_corp/ad/internal/ad_report/c;

    const/4 v1, 0x0

    .line 4
    iput-object v1, p1, Lcom/five_corp/ad/internal/ad_report/a;->a:Lcom/five_corp/ad/internal/ad_report/c;

    iput-object v1, p1, Lcom/five_corp/ad/internal/ad_report/a;->b:Lcom/five_corp/ad/internal/ad_report/b;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lcom/five_corp/ad/internal/ad_report/c;->a(Lcom/five_corp/ad/AdReportDialogActivity;)V

    return-void

    .line 5
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 6
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-ge p1, v0, :cond_2

    const/4 p1, 0x0

    .line 7
    invoke-virtual {p0, p1, p1}, Landroidx/appcompat/app/AppCompatActivity;->overridePendingTransition(II)V

    :cond_2
    return-void
.end method
