.class Lcom/dsfish/pet/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsfish/pet/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsfish/pet/MainActivity;


# direct methods
.method constructor <init>(Lcom/dsfish/pet/MainActivity;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 72
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 73
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    const-string v0, "\u8bf7\u5148\u6388\u4e88\u6d6e\u7a97\u6743\u9650"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 74
    return-void

    .line 76
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    const-class v1, Lcom/dsfish/pet/PetService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 77
    nop

    .line 78
    iget-object v0, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dsfish/pet/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 82
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    const-string v0, "\u5df2\u51fa\u73b0"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 83
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$2;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-virtual {p1}, Lcom/dsfish/pet/MainActivity;->finish()V

    .line 84
    return-void
.end method
