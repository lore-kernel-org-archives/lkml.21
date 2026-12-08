Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747087;
	b=IbfkD9L9zjDxjMy88q+izfuWbqpfeQ6+zCMttTuxlQQeCS7oNYmNjbRvkapXKcwgeXm9
	 MbQ1xuHx2sWkwoOqiYrsXpZOFIY1qRlULpqvETG5KBV6nHd4TD81FYnyiUaSonAPCQZFf
	 zpYJPzp2h/cht6w+XBFq/IlPzTeU4RYeWnlXHdzG8aOhEek4MTBHCHVRZ7PhlFACX5wCq
	 KM08LEAHKBcYuFGrnSinVIQ2cvj5wHuxo1qB1N7fG30tvQRZ94OU1XV1Tg0cNyhFBNoff
	 2WNLLPLrnfcDRX6tuWQQrx9dH5VGRPu+D+jmlBvIiGyHyiHAgmO5LfdA2sG00xQl+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dX0LpRu+m9Nhm1id0cvfXRr/f91f/+V/C7xKe5blzVI=;
	b=dvtteA7wH71L3tV8xPB5237odWhFS8ZLwHU2X+sPz3MDHEmnHt08wEAvb4avXkH3zqVt
	 n7QoxuoCkF2briaFyKipxcBhsRxBHA1+BPwd+uoeOYiKk3w8z3aeFXu79PqTaRnH3AavQ
	 dkY3WIrGew1/o5PMv1BHa5Yrb/UcnL/yzH4flFZtpfTKMK/rPgzAl65DGFqjyH2lKaf32
	 dW8Im5R4/NTNhK+SENiVDaLW4/+vF2jObXJOrOGLAlZLxQ7tJdgk/Df48EXKPPQ2vPKpM
	 a/Ezv644gxiVRPyyWmRdFQxa7KPbs+VWWvEj4QlvzpORbuoyXq4GDiRtn7dZ9XxgE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jGFOBZDz;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE02606A685
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE02606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jGFOBZDz
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so6174081c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796747085; x=1797351885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dX0LpRu+m9Nhm1id0cvfXRr/f91f/+V/C7xKe5blzVI=;
        b=jGFOBZDzSBq4eCCefI5t53Qq8CdAtzFMGNb2XcLIJu5HZFJGSobSJX+WADEWueuMBg
         JfX78rL11JbKyWX7fiTte/nB86z8HHzuoaWRWA0KzLksA8MzW1tv6jO8E3kn2wCBhwOg
         E9TTrSQgiedkcgCNdcOMOr5iQb64Wduam1Yt4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747085; x=1797351885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dX0LpRu+m9Nhm1id0cvfXRr/f91f/+V/C7xKe5blzVI=;
        b=P3asFRFDmzK7enZ0c7MymGUhx6ecICkFH9FLcZyJ3QTPFtcb1CFf7VayvALK5m8F6H
         qntquBch37Cf1Aq5bPkeo2vfRcWfaGF+B9+b3w6uxvK7X0mT8cNk9HLJXoVT1JgoGzSU
         AHMEx31FzbNGAFygZtA1KVVOOxZroXsQw0I54CY/Z81Bp/dEpiLT0XPItRz8lTywYMnj
         0kF1JtUAnWk1efNAYHLWU00cRppI+UpWW8TkNy6u3OcsBiVyeoQZ92cvPwrpV9Cg0kaa
         WJsnYf8dhARTFrhPPaj2e1K9daXa6A/VMYgVzJCsrJhS+/nBbX0ZGArrL1J3JopmWhLT
         8z3g==
X-Forwarded-Encrypted: i=1; AL+hErFE7P72cby6eJSNOAopEiitIQXDy1N1NoCkJp4CdjtXfImsIqqru4Ese/ax0yooHkEvDAE9oC7jh1myVC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfmAjtHrj7l/bEz9E+98lUoIQ01pqas4YOzsZlvboWN+VsZt8m
	qSaW67z9covWCb42vABEHR/t9oDUlr2EHjxqXdUe2oIx/bAXiy6lV7InrPJbvP8GjGU=
X-Gm-Gg: AZFdTZdYi3GI82D6rW7WjNmmwa68g0PV+sgNIA3wol9a689Tk+mC9uAeLEWOL5nhZqx
	gHWPevHiPNXeZYrR58m58JdpVhSwpcWLvDV5sDgtFdNTCBB/q0qX9eNlWEkfy2aC99AfMZUiyG3
	kzmwwF/D6EE9EApkyjM3nTdlZJYFCUKZjYQbWdD7vN3v/Fyf3qgLt2eM+T1/zjT7/pRaFOsViOA
	Nj4IPkRdXq6xZejLiDBDhA5TzHvvrDRp2k4vy91S5oloKJJVv2hXbfooDjRzuBIx5WmGQ7oMWai
	8bDXUOJmr4MaYKOLnvYyK9PrTO/r9K05+ugAiUqg7lHnXYs6nvWr+/0WCvoolGWamnCBWYDMfiu
	oargCqEH2/osTZO2pAZch7p7OFP8iS2F7+Sekka2zSHSko5l5C3tjhG8PN+KAJuYj3W3KvGicXp
	ackoYlTcbUySY1ne1ByS6yl3JFn4vuZSeDkzGk+VeEXLptwq/q796ffpWfcOSGvmPU3woQGJFHN
	ciYbf+/OneV7r0VOIonmAzVcZBfUHs6LBWgGwzx4Rs5m5/FKP+iO0MD/j8tiOtSq7YYnYwztjzu
	BbIBiKytmf8nesWY44U8u7Xxpk3eIuoprFpSgXGa0Sa5Li/RDi1A+/7QkebxO8ewDDNvT6xnR0S
	WLtUJtaczWmoUVUkCC/l//1x2yUFQi4pF++WllfxlC70ZNQsfdtm5I/d7tHSg/nNUKXybPUEgm7
	ylkBgNFdtMaz0=
X-Received: by 2002:a05:693c:65c3:b0:387:4b14:5d43 with SMTP id 5a478bee46e88-389bc550c14mr10659eec.10.1796747084821;
        Tue, 08 Dec 2026 08:24:44 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56864757eec.4.2026.12.08.08.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:44 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
Date: Tue,  8 Dec 2026 21:54:36 +0530
Message-Id: <20261208162436.291968-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and clears
ic->i_cm_id only afterwards, so in between the field points at freed
memory.  rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv()
read it with nothing that excludes the teardown, and rds_ib_post_inv()'s
NULL test does not catch a dangling pointer:

  BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
  Read of size 8 at addr ffff888022d67010
   rds_ib_flush_mr_pool+0x685/0x9f0
   rds_ib_flush_mrs+0x57/0xc0
   rds_release+0xc9/0x220

Clearing it before the free is not enough on its own: the CM event
handler tells rdma_cm whether to destroy the id by comparing it with
ic->i_cm_id, so a handler running during the teardown would see it
cleared and have rdma_cm destroy the id the teardown destroys too.  Add
rdma_destroy_id_and_clear(), which clears the caller's pointer under the
id's handler_mutex, in the same hold that stops further callbacks, and use
it wherever RDS destroys ic->i_cm_id.  The FRMR readers take one
READ_ONCE() snapshot, rds_ib_post_reg_frmr() gets the NULL test and
returns -ENODEV like rds_ib_get_mr(), and a new cm_id is published only
after its IS_ERR() test.

This does not serialise the two sides: a reader that has already loaded a
non-NULL pointer can still be preempted before using it.  Closing that
would mean giving the registration path the exclusion the other users of
ic->i_cm_id have, which is a larger change than this one.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registration mode")
Cc: stable@vger.kernel.org
Suggested-by: Allison Henderson <achender@kernel.org>
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v4: the Sashiko review of v3 - a CM handler running during the teardown
could see ic->i_cm_id cleared and have rdma_cm destroy the id twice.  It
is now cleared by a new rdma_destroy_id_and_clear(), under the id's
handler_mutex.  One patch for now; I can split out the rdma_cm part.
v3: https://lore.kernel.org/r/20261207121006.2416725-1-piyus@iiitd.ac.in/
Tested with KASAN and lockdep on rxe: with debug-only delays forcing the
review's sequence, v3 hit KASAN in _destroy_id() in 2 of 2 runs and v4 in
0 of 2; v4 also ran the v1 reproducer's 600 s connection-drop loop clean.

 drivers/infiniband/core/cma.c | 11 ++++++++++
 include/rdma/rdma_cm.h        | 14 +++++++++++++
 net/rds/ib_cm.c               | 39 ++++++++++++++++++++++-------------
 net/rds/ib_frmr.c             | 20 ++++++++++++++++--
 net/rds/ib_rdma.c             |  7 ++++++-
 5 files changed, 74 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..d3ced8c4e823 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -2126,6 +2126,17 @@ void rdma_destroy_id(struct rdma_cm_id *id)
 }
 EXPORT_SYMBOL(rdma_destroy_id);
 
+void rdma_destroy_id_and_clear(struct rdma_cm_id **idp)
+{
+	struct rdma_id_private *id_priv =
+		container_of(*idp, struct rdma_id_private, id);
+
+	mutex_lock(&id_priv->handler_mutex);
+	WRITE_ONCE(*idp, NULL);
+	destroy_id_handler_unlock(id_priv);
+}
+EXPORT_SYMBOL(rdma_destroy_id_and_clear);
+
 static int cma_rep_recv(struct rdma_id_private *id_priv)
 {
 	int ret;
diff --git a/include/rdma/rdma_cm.h b/include/rdma/rdma_cm.h
index d639ff889e64..346c7b9b86fc 100644
--- a/include/rdma/rdma_cm.h
+++ b/include/rdma/rdma_cm.h
@@ -168,6 +168,20 @@ struct rdma_cm_id *rdma_create_user_id(rdma_cm_event_handler event_handler,
   */
 void rdma_destroy_id(struct rdma_cm_id *id);
 
+/**
+ * rdma_destroy_id_and_clear - Destroys an RDMA identifier and clears the
+ *   caller's pointer to it.
+ *
+ * @idp: Where the caller keeps the identifier.
+ *
+ * *idp is set to NULL under the identifier's handler lock, in the same
+ * critical section that stops further event callbacks: an event handler for
+ * the identifier has either returned before the pointer is cleared or is
+ * not called again.  Code that reads *idp without a lock sees NULL from then
+ * on rather than a pointer to freed memory.
+ */
+void rdma_destroy_id_and_clear(struct rdma_cm_id **idp);
+
 /**
  * rdma_restrict_node_type - Restrict an RDMA identifier to specific
  *   RDMA device node type.
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index 16bfeaaf3b97..8ed802aaa463 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -901,7 +901,7 @@ int rds_ib_cm_handle_connect(struct rdma_cm_id *cm_id,
 	BUG_ON(cm_id->context);
 	BUG_ON(ic->i_cm_id);
 
-	ic->i_cm_id = cm_id;
+	WRITE_ONCE(ic->i_cm_id, cm_id);
 	cm_id->context = conn;
 
 	/* We got halfway through setting up the ib_connection, if we
@@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
 	struct sockaddr_storage src, dest;
 	rdma_cm_event_handler handler;
 	struct rds_ib_connection *ic;
+	struct rdma_cm_id *cm_id;
 	int ret;
 
 	ic = conn->c_transport_data;
@@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
 	else
 #endif
 		handler = rds_rdma_cm_event_handler;
-	ic->i_cm_id = rdma_create_id(&init_net, handler, conn,
-				     RDMA_PS_TCP, IB_QPT_RC);
-	if (IS_ERR(ic->i_cm_id)) {
-		ret = PTR_ERR(ic->i_cm_id);
-		ic->i_cm_id = NULL;
+	cm_id = rdma_create_id(&init_net, handler, conn,
+			       RDMA_PS_TCP, IB_QPT_RC);
+	if (IS_ERR(cm_id)) {
+		ret = PTR_ERR(cm_id);
 		rdsdebug("rdma_create_id() failed: %d\n", ret);
 		goto out;
 	}
+	/* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
+	 * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
+	 * only, so they must never see an error pointer.
+	 */
+	WRITE_ONCE(ic->i_cm_id, cm_id);
 
 	/* rds_ib_laddr_check() only vouched for the local address being
 	 * on an IB device; the address resolution below picks the device
 	 * on its own, so restrict it to the same kind.
 	 */
-	ret = rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
+	ret = rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
 	if (ret) {
 		rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
-		rdma_destroy_id(ic->i_cm_id);
-		ic->i_cm_id = NULL;
+		rdma_destroy_id_and_clear(&ic->i_cm_id);
 		goto out;
 	}
 
@@ -1045,10 +1049,9 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
 				(struct sockaddr *)&dest,
 				RDS_RDMA_RESOLVE_TIMEOUT_MS);
 	if (ret) {
-		rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_cm_id,
+		rdsdebug("addr resolve failed for cm id %p: %d\n", cm_id,
 			 ret);
-		rdma_destroy_id(ic->i_cm_id);
-		ic->i_cm_id = NULL;
+		rdma_destroy_id_and_clear(&ic->i_cm_id);
 	}
 
 out:
@@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 		if (ic->i_recvs)
 			rds_ib_recv_clear_ring(ic);
 
-		rdma_destroy_id(ic->i_cm_id);
+		/* Clear the pointer before freeing what it points at, so a
+		 * reader that loads it from here on sees NULL instead of a
+		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
+		 * and rds_ib_post_inv() read ic->i_cm_id without holding
+		 * anything that excludes this teardown, so a reader that
+		 * loaded it just before can still use it after the free.
+		 * The CM event handler sees no change: for this id it runs
+		 * entirely before the clear or not at all.
+		 */
+		rdma_destroy_id_and_clear(&ic->i_cm_id);
 
 		/*
 		 * Move connection back to the nodev list.
@@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 		if (ic->rds_ibdev)
 			rds_ib_remove_conn(ic->rds_ibdev, conn);
 
-		ic->i_cm_id = NULL;
 		ic->i_pd = NULL;
 		ic->i_send_cq = NULL;
 		ic->i_recv_cq = NULL;
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..358916c07c9c 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -123,6 +123,7 @@ static void rds_ib_free_frmr(struct rds_ib_mr *ibmr, bool drop)
 static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
 {
 	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
+	struct rdma_cm_id *i_cm_id;
 	struct ib_reg_wr reg_wr;
 	int ret, off = 0;
 
@@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
 			IB_ACCESS_REMOTE_WRITE;
 	reg_wr.wr.send_flags = IB_SEND_SIGNALED;
 
-	ret = ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
+	/* Test it the way rds_ib_post_inv() does.  This catches a teardown
+	 * that has already cleared ic->i_cm_id; it does not exclude one in
+	 * progress, which can still destroy the QP or the cm_id under this
+	 * post.  -ENODEV is what rds_ib_get_mr() reports for the same
+	 * condition, and __rds_rdma_map() turns that into
+	 * rds_conn_connect_if_down() and rds_sendmsg() into -EAGAIN, so the
+	 * caller retries once the connection is back.
+	 */
+	i_cm_id = READ_ONCE(ibmr->ic->i_cm_id);
+	if (!i_cm_id || !i_cm_id->qp) {
+		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
+		ret = -ENODEV;
+		goto out_inc;
+	}
+
+	ret = ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
 	if (unlikely(ret)) {
 		/* Failure here can be because of -ENOMEM as well */
 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
@@ -270,7 +286,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 {
 	struct ib_send_wr *s_wr;
 	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
-	struct rdma_cm_id *i_cm_id = ibmr->ic->i_cm_id;
+	struct rdma_cm_id *i_cm_id = READ_ONCE(ibmr->ic->i_cm_id);
 	int ret = -EINVAL;
 
 	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
index db7e92e7bd29..b85486734a4b 100644
--- a/net/rds/ib_rdma.c
+++ b/net/rds/ib_rdma.c
@@ -549,6 +549,7 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigned long nents,
 	struct rds_ib_device *rds_ibdev;
 	struct rds_ib_mr *ibmr = NULL;
 	struct rds_ib_connection *ic = NULL;
+	struct rdma_cm_id *i_cm_id;
 	int ret;
 
 	rds_ibdev = rds_ib_get_device(rs->rs_bound_addr.s6_addr32[3]);
@@ -604,7 +605,11 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigned long nents,
 
 	if (conn) {
 		ic = conn->c_transport_data;
-		if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
+		/* One snapshot: the teardown can clear ic->i_cm_id between
+		 * two loads of it.
+		 */
+		i_cm_id = ic ? READ_ONCE(ic->i_cm_id) : NULL;
+		if (!i_cm_id || !i_cm_id->qp) {
 			ret = -ENODEV;
 			goto out;
 		}
-- 
2.34.1

