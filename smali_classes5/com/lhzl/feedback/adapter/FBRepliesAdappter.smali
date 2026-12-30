.class public abstract Lcom/lhzl/feedback/adapter/FBRepliesAdappter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "FBRepliesAdappter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "TT;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_replies_item_view:I

    invoke-direct {p0, v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(I)V

    return-void
.end method
