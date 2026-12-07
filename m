Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645415;
	b=Y7Diqcy0Bxb2hq5fMOt2lkM8JXiZzppe3bexO9IDVGTQGlsbpKctt6imvdAPwzfdpZsP
	 il7X2r9mcJCe3ubBm/lKAMeYIrk80aV6yZN2tI0GatkCgR4C4pUKWXCZtb95Jjc8G01LW
	 qQa1SZyJ4ZN6ZrlIATWuMCHQOB56iGoK4FbA2ccBt7qYhYfVW7CpyD0LaC/FBrHEI0Jb/
	 1MHji3gdvRYIlrHHdx0/YU0S21/F/W/gHpEUFNGd2pCbhET21F28cSRhfG9IACvsVO/rb
	 LOyFnjmMTEltmgeu0WYgt1PdyQBJckGu34Ca8tKR0S0XELTXyxB40mXAltEYfsiAc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lam4GZPDGbsilqJ9LN/LAxDcHnXOhiTVqeKfgAx/kwk=;
	b=Kb3v8gRaxiHdoCclziiMiPQqKwKukReSo9kjiAwpSVu7/2bWOj/6RKBUb6sq5urVwmBV
	 /X8TqdEPA0QqfGPPrRtUF599dgjmfrP/i7ggwv1REZ1fBMVkqc1s4MlrtjFMZ1mZQBbtK
	 AHAebrZK9kQ5NQaFpR0OiX+wx9lqQN1Eck7waWSXBqtHy5lTNDKZy/8+IPij8x3OZRVto
	 oVKmvx9GDAduEDvpruEekDQ1delGHuW1ee23Mk2Extb5nT5VKEmJOSHZ/jZzK+XANlq4e
	 03pnNC4gp6SEb3Dwmnu2+yCRW2jMcPrbJ11YU6pWGA3wqp2NTo6hSPUqGReEnqt2Mqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=W9KZDKqh;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F0D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=W9KZDKqh
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1962009a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796645414; x=1797250214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lam4GZPDGbsilqJ9LN/LAxDcHnXOhiTVqeKfgAx/kwk=;
        b=W9KZDKqhs7XZrH67Sh1XxBX74hq0uDYHek6ltOrqfdmhDrCe/cRwB4rDELyNwTNOiG
         bMmvmuVBMmgQukYhJ6T0ybKU2peTKym8COuc1YlDNadAbwv7Sr+7GNe6T5kynNdI7TVX
         2sIddMFsprelaEfDRZ077nma92Bpv2z5P/N/w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645414; x=1797250214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lam4GZPDGbsilqJ9LN/LAxDcHnXOhiTVqeKfgAx/kwk=;
        b=i5y7TQfh578EX5j0uCrMUnR57es7SeCzKEDw62KJY4pisFoFMN/CjeqjkiVK9aXLNc
         UTv5DsvCjzcCc28r7KGJ4tAowXwo1SUZwaq7u9URNMh+5ffvT02lvD6NwvMcgidPt5rn
         U53ep3r/mjF+0oDW4gPfBxikdrHW+fBnOC7HOkiqYoKXpiXTEhl4D98cQ97S8giLVUp9
         GTcGi8oYwsvXXafkQNgrq9T5PDsawtGLP00FMwxvHwpgqsuuYFO5qvUI5jurY7cp8uQ6
         pW+1oT7sPsxq+tXVfqW4KjxScLevbr7gaTQ2xj16XNDqBZ5snonWeLiA+mBCOvHhDmXr
         ZH+A==
X-Forwarded-Encrypted: i=1; AL+hErE4pxoo93UueWW/6TfErseUj60mKu6cP4gnnTzJSFEu4ZMU2NQJKWIuLUS1y8uSTjCP2fZjRmqAxQ++xYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGHOnS4V2qKM6vwHaTLa8m29sUT4F/Z89ftDaZnqwYItZjNibX
	BCRSUaiT7+tO9xBv2+IIlCs6ZnY9tSjr264iufVQmRhKQg9hPdYkLg/iODrERe7dvGo=
X-Gm-Gg: AZFdTZfLnBpfaNJ6CCPoXBi0kV0FHY+6xzDTEARxs4LQF9eJRK1OfQAuLgwrefk72w6
	ehNRqvLpB+Xb6B0DwGe1LaNHkvG7jVfWntp6fVY+47wYn2nfzT9AmNx+uzzchZAGV5TH3ZCCqxq
	PGqUrXRVKSornS097OkTfJvGwloI1JmsDHtS8IDnrnRuTaFsyPh63hmOVs39HbCwxzDQmQFQSsU
	XJNyVPC+fyddOZ9IcQB23/eItWITUZ9Pz7DYKiMuaFDgO0ke9cXJHxDsMM7V2P+4IGShwoK9GpJ
	AMB+fm1I/8PKdpG+YGACgFr8eczBfsJ7Tv40Fiiinai8YSVO/hXa9OZQRAxeIHAeg01P5FntNNM
	uVv4l9BKOrG3tLhOOdb898XfY5Uml2sn/LEKhR7n6jKlkKz8DP8euMeZSEteXYAIC9Bpg97AgDL
	Gd4eenXfq5MUVq1C6BSBpT3rd6KZ5nNEKGU03GAlE+QCsiodCnHDBgm+c86D//jgN0G8ofZf+68
	2ftuEpGHp/Q5xctrOwJm4NfHJ4BSGDSPBNmbLp7w+cUXuPqApvezpo9jThKBM9LmM99NrZjmA9n
	V1X07VTJYWbeWtftZlvcWb1G0k/bRRLaJkvRUUV/nlsRQQ5z5w0/9RtgkrAtKJWNKigtNM8vkLc
	MNU0xaa5oKEejWu7W8v+aDfwUBV6lOs/CiXHlbeAOCczkHRflEH8PEoDrk6PEhxyR
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b7e56e688emr4149497a91.25.1796645413889;
        Mon, 07 Dec 2026 04:10:13 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17320284a91.0.2026.12.07.04.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:13 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Allison Henderson <achender@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v3] net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
Date: Mon,  7 Dec 2026 17:40:06 +0530
Message-Id: <20261207121006.2416725-1-piyus@iiitd.ac.in>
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
memory.  The FRMR paths - rds_ib_get_mr() from sendmsg()'s
RDS_CMSG_RDMA_MAP handling, rds_ib_post_reg_frmr(), and rds_ib_post_inv()
from the MR pool flush - read it with nothing that excludes the teardown,
and rds_ib_post_inv()'s NULL test does not catch a dangling pointer (it
is inlined into rds_ib_unreg_frmr()):

  BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
  Read of size 8 at addr ffff888022d67010
   rds_ib_unreg_frmr+0x119/0x860
   rds_ib_flush_mr_pool+0x685/0x9f0
   rds_ib_flush_mrs+0x57/0xc0
   rds_release+0xc9/0x220

Clear ic->i_cm_id with WRITE_ONCE() before destroying it, here and on
the failure paths of rds_ib_conn_path_connect(), and have each reader
take one READ_ONCE() snapshot.  rds_ib_post_reg_frmr() now tests it as
rds_ib_post_inv() does and returns -ENODEV like rds_ib_get_mr(), so
__rds_rdma_map() starts a reconnect and rds_sendmsg() returns -EAGAIN.
Only valid pointers are published: rds_ib_conn_path_connect() stores the
new cm_id after its IS_ERR() test, and the passive side uses WRITE_ONCE().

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
 net/rds/ib_cm.c   | 45 +++++++++++++++++++++++++++++++--------------
 net/rds/ib_frmr.c | 20 ++++++++++++++++++--
 net/rds/ib_rdma.c |  7 ++++++-
 3 files changed, 55 insertions(+), 17 deletions(-)

diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index 16bfeaaf3b97..7a79fc1b87aa 100644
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
@@ -990,24 +991,31 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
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
+		/* Clear it before the free, as rds_ib_conn_path_shutdown()
+		 * does, for the same lockless readers.
+		 */
+		WRITE_ONCE(ic->i_cm_id, NULL);
+		rdma_destroy_id(cm_id);
 		goto out;
 	}
 
@@ -1045,10 +1053,10 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
 				(struct sockaddr *)&dest,
 				RDS_RDMA_RESOLVE_TIMEOUT_MS);
 	if (ret) {
-		rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_cm_id,
+		rdsdebug("addr resolve failed for cm id %p: %d\n", cm_id,
 			 ret);
-		rdma_destroy_id(ic->i_cm_id);
-		ic->i_cm_id = NULL;
+		WRITE_ONCE(ic->i_cm_id, NULL);
+		rdma_destroy_id(cm_id);
 	}
 
 out:
@@ -1077,6 +1085,7 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 {
 	struct rds_connection *conn = cp->cp_conn;
 	struct rds_ib_connection *ic = conn->c_transport_data;
+	struct rdma_cm_id *cm_id;
 	int err = 0;
 
 	rdsdebug("cm %p pd %p cq %p %p qp %p\n", ic->i_cm_id,
@@ -1178,7 +1187,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 		if (ic->i_recvs)
 			rds_ib_recv_clear_ring(ic);
 
-		rdma_destroy_id(ic->i_cm_id);
+		/* Clear the pointer before freeing what it points at, so a
+		 * reader that loads it from here on sees NULL instead of a
+		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
+		 * and rds_ib_post_inv() read ic->i_cm_id without holding
+		 * anything that excludes this teardown, so a reader that
+		 * loaded it just before can still use it after the free.
+		 */
+		cm_id = ic->i_cm_id;
+		WRITE_ONCE(ic->i_cm_id, NULL);
+		rdma_destroy_id(cm_id);
 
 		/*
 		 * Move connection back to the nodev list.
@@ -1186,7 +1204,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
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

