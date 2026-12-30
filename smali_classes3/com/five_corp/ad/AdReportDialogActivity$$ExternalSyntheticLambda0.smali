.class public final synthetic Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/view/Window;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/view/Window;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;->f$0:Landroid/view/Window;

    iput p2, p0, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onSystemUiVisibilityChange(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;->f$0:Landroid/view/Window;

    iget v1, p0, Lcom/five_corp/ad/AdReportDialogActivity$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/five_corp/ad/AdReportDialogActivity;->a(Landroid/view/Window;II)V

    return-void
.end method
