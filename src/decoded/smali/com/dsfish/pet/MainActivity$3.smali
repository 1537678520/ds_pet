.class Lcom/dsfish/pet/MainActivity$3;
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

    .line 90
    iput-object p1, p0, Lcom/dsfish/pet/MainActivity$3;->this$0:Lcom/dsfish/pet/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 92
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$3;->this$0:Lcom/dsfish/pet/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/dsfish/pet/MainActivity$3;->this$0:Lcom/dsfish/pet/MainActivity;

    const-class v2, Lcom/dsfish/pet/PetService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/dsfish/pet/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 93
    iget-object p1, p0, Lcom/dsfish/pet/MainActivity$3;->this$0:Lcom/dsfish/pet/MainActivity;

    const-string v0, "\u5df2\u505c\u6b62"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 94
    return-void
.end method
