.class Lcom/lhzl/sportmodule/SportActivity$1;
.super Ljava/lang/Object;
.source "SportActivity.java"

# interfaces
.implements Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/SportActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/SportActivity;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/SportActivity;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public end()V
    .locals 4

    .line 243
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$000(Lcom/lhzl/sportmodule/SportActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 245
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$100(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/service/SportDataService;

    move-result-object v0

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-virtual {v0, v1}, Lcom/lhzl/sportmodule/service/SportDataService;->setLocationUpdateListener(Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;)V

    .line 246
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$200(Lcom/lhzl/sportmodule/SportActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$100(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/service/SportDataService;

    move-result-object v0

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v1}, Lcom/lhzl/sportmodule/SportActivity;->access$300(Lcom/lhzl/sportmodule/SportActivity;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v3}, Lcom/lhzl/sportmodule/SportActivity;->access$400(Lcom/lhzl/sportmodule/SportActivity;)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/lhzl/sportmodule/service/SportDataService;->restoreSport(JI)V

    goto :goto_0

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$100(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/service/SportDataService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/service/SportDataService;->sportStart()V

    .line 250
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/lhzl/sportmodule/SportActivity;->access$502(Lcom/lhzl/sportmodule/SportActivity;J)J

    .line 253
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$600(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    move-result-object v0

    if-nez v0, :cond_1

    .line 254
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    new-instance v1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-direct {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;-><init>()V

    invoke-static {v0, v1}, Lcom/lhzl/sportmodule/SportActivity;->access$602(Lcom/lhzl/sportmodule/SportActivity;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    .line 255
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v0}, Lcom/lhzl/sportmodule/SportActivity;->access$600(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    move-result-object v0

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity$1;->this$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-static {v1}, Lcom/lhzl/sportmodule/SportActivity;->access$500(Lcom/lhzl/sportmodule/SportActivity;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStartTime(J)V

    :cond_1
    return-void
.end method

.method public repeat()V
    .locals 0

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method
