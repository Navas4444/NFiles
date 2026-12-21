.class public final Lcom/navas/files/DriveStoragePage;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function0;

.field private final context:Landroid/app/Application;
.field private final email:Ljava/lang/String;
.field private final sheet:Landroidx/compose/runtime/MutableState;

.method public constructor <init>(Lcom/navas/files/FileModel;Ljava/lang/String;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    invoke-virtual {p1}, Lcom/navas/files/FileModel;->getApplication()Landroid/app/Application;
    move-result-object v0
    iput-object v0, p0, Lcom/navas/files/DriveStoragePage;->context:Landroid/app/Application;
    iput-object p2, p0, Lcom/navas/files/DriveStoragePage;->email:Ljava/lang/String;
    iput-object p3, p0, Lcom/navas/files/DriveStoragePage;->sheet:Landroidx/compose/runtime/MutableState;
    return-void
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 5
    iget-object v0, p0, Lcom/navas/files/DriveStoragePage;->sheet:Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0
    invoke-interface {v0,v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/navas/files/DriveStoragePage;->context:Landroid/app/Application;
    const-string v1, "https://drive.google.com/drive/quota"
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;
    move-result-object v1
    const-string v2, "authuser"
    iget-object v3, p0, Lcom/navas/files/DriveStoragePage;->email:Ljava/lang/String;
    invoke-virtual {v1,v2,v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;
    move-result-object v1
    new-instance v2, Landroid/content/Intent;
    const-string v3, "android.intent.action.VIEW"
    invoke-direct {v2,v3,v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    const v3, 0x10000000
    invoke-virtual {v2,v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_start
    invoke-virtual {v0,v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :failed
    goto :end
    :failed
    move-exception v1
    const-string v2, "Open drive.google.com/drive/quota in a browser to check storage."
    const/4 v3, 0x1
    invoke-static {v0,v2,v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :end
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
