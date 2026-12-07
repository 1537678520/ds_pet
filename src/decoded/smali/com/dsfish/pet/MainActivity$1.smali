.class Lcom/dsfish/pet/MainActivity$1;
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

    .line 55
    iput-object p1, p0, Lcom/dsfish/pet/MainActivity$1;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 57
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$1;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 58
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dsfish/pet/MainActivity$1;->this$0:Lcom/dsfish/pet/MainActivity;

    .line 59
    invoke-virtual {v1}, Lcom/dsfish/pet/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 60
    iget-object v0, p0, Lcom/dsfish/pet/MainActivity$1;->this$0:Lcom/dsfish/pet/MainActivity;

    const/16 v1, 0x7d1

    invoke-virtual {v0, p1, v1}, Lcom/dsfish/pet/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 61
    goto :goto_0

    .line 62
    :cond_0
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$1;->this$0:Lcom/dsfish/pet/MainActivity;

    const-string v0, "\u5df2\u6388\u6743"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 64
    :goto_0
    return-void
.end method
