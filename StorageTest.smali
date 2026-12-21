.class public LStorageTest;
.super Ljava/lang/Object;
.method public static main([Ljava/lang/String;)V
 .locals 9
 sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
 const-wide v1, 0x280000000L
 const-wide v3, 0xc0000000L
 invoke-static {v1,v2,v3,v4}, Lcom/navas/files/Header40Kt;->usage44(JJ)Ljava/lang/String;
 move-result-object v5
 invoke-virtual {v0,v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
 const-wide v1, 0x2000000000L
 const-wide v3, 0x1800000000L
 invoke-static {v1,v2,v3,v4}, Lcom/navas/files/Header40Kt;->usage44(JJ)Ljava/lang/String;
 move-result-object v5
 invoke-virtual {v0,v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
 const/4 v8, 0x0
 :next
 array-length v1, p0
 if-ge v8,v1,:end
 aget-object v1, p0, v8
 new-instance v2,Lorg/json/JSONObject;
 invoke-direct {v2,v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
 invoke-static {v2}, Lcom/navas/files/Header40Kt;->quota44(Lorg/json/JSONObject;)[J
 move-result-object v5
 const/4 v6,0x0
 aget-wide v3,v5,v6
 const/4 v6,0x1
 aget-wide v1,v5,v6
 const-wide/16 v6,0x0
 cmp-long v5,v1,v6
 if-lez v5,:show
 sub-long v3,v1,v3
 :show
 invoke-static {v1,v2,v3,v4}, Lcom/navas/files/Header40Kt;->usage44(JJ)Ljava/lang/String;
 move-result-object v5
 invoke-virtual {v0,v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
 add-int/lit8 v8,v8,1
 goto :next
 :end
 return-void
.end method
