Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757978;
	b=VOoqvPFqak/TyRogBcF5e91hwnwIOG8zniwy7XL++g6UBCs/acgdRZLvJWOCyESgYtMl
	 Rgc32olETrOu+McGrCfKBiRDEStHPBx3dnrc2G8oifpzgm8K9w1lUOb9oXEfHqy+KKsMU
	 chkbdIDZdtYjQ/TGXTORMbMzuFppYsTLRHRlPB9kZsgCD61AOL12MKfcnl8GV2psgOdPB
	 RTgWPBYE4uu18aGQvlJ9rc8HIWwhBzKtmDMIPhtmPwQrG1Irl3uX2CcBZ90tyGIKQe9mI
	 HK2TGk+u+DVhmQFWjH0NTqy4Pzn8C+i2cRV+bapHyTKsWZTOXGU9rGPnQhxuRrYhR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
	b=n6UsW0O/PeQO+nQ0boScwX19EdHS5HsaRY9XgKdWyBHLYGIEsNVhX2gJslwJR1CLYwOd
	 aG6MkSu7YGqNI4gRcd2DzhcIqOELEjUFgV817xzHlPsx2pjFcsVtNAzPy1gMVI+euusDr
	 TpuO++mNvzCnOv8EomgGaIDhUKA/O/0oJvPknewGxb658RLp23AgNS34p4/Lku4N8ujzc
	 /i+UWVr8iGwhrjQS59yLOnqNqZu4GOE8iRtquOcT/nUBGWRGV6XfFqrr23hxtiJwwshNp
	 W/Wm0Q3o3uqsy/NB9s20eItMmtVaY5pDhjHrUhmD/XY45OXxDIthvXwqNCGQOUlINuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=TKvPY+T7;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA630606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA630606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=TKvPY+T7
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso7647547c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797757977; x=1798362777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
        b=TKvPY+T74VyU/Q0OD+3ApecaRYoVNpS+eNQgf/zG/Yyec/dGEmuNj9wfKOLy2+LNhF
         L8yFgsMX314vUa1sav3YEOwtdJmDfU4vMwFCJVZGdorw8b/2LOAl3hbtPbCZTcX+kWhP
         31iIT3+uDpPLEYKvK7OKOvfH7olihIKJ8mDEyf+Ff9HyBDngFMm3R0fbNPP3EUYnge70
         1jGVD9s0lwKjjDqk7N4Y1ZIXynpOypnn/4V0vAspxHyMSZNWQzsw6TSCqIFifuD7VcNK
         9u2nC3Jhuc2MFYb1dvvh8SpMf1U0Ean9im3TQxvgx0zFFQRZeLdFw8kqg/6RAz3Nr/+H
         zw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757977; x=1798362777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
        b=AsOcsovqjZ+r3MfROLyZQpXog+yVQhVPaGoaGLek6nKP8Rbs7kKBBS26l1rC5ZDHXF
         +dXH3tfP7LDgvU56otlsQ58aAVI7G4orZdbIWLee2tLG99BKG7Vu2/qqEMA7kjV8RBSn
         EkdIg7ytshzVeNqi9y8U5zOgSaf0UXHquZX2YQ/ZQYQhFEqHq6tWKgh+BtgCufJ2dvXG
         P3PMTCfHsODfrZ4dCKNv7m5odrk9seHyRBdodJHsmr23bqqQrWSppaw18cElcyU2O6HW
         sL2LmllPHZ6x4teSq0Hu717TjTRB2ZAjRDYud2NmIMoCw8eY15IHIBz3VzhNjW3bv0Kg
         uZpA==
X-Forwarded-Encrypted: i=1; AL+hErGjP0e2TCe+AQYMoQ7XGZRYOXNxeJ4oCnDhTMQf1oJNnXogaXSfLxvYFb8CibERFmV27PPtl0AEUaebF8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAuxGjTlUdZtECQx9cLgylDEMuOKyQepshyFE3ibIhPDWn7G4p
	Imbb4YmbFC3i7IJIRBpbZFFaXiXKMhZBl8ovbBanBurVXvvsJpy8rcfBL0pfg1aR/Zlc
X-Gm-Gg: AZFdTZfsm0+oy4lL3DlsKYqpG2x5RbsqY6SMt+WocwQqLArfx8xdj17HtVAui2Vm8A8
	qIm5zwNjyXg0Bs35/YUcb15AxXGc9s5LClskmxa71EHqIgqP0tCTVOfM1SNT2k/j3xmOqLgFUsO
	kd/ocBeg/wy+lETtH28nDDOIFmbHgLOUwtfTXSAfISF+m2KiZfsA3A8yFYvxNbpTL1a1PQeBG5b
	7KbtibXxyfUo6iS+mlJ2QS919OzrP8SPZzlXHxg5FKKruCKLk1zUmVihQ0SSdrgcnIrOPhjL9wA
	+8EL/S5YE+IPWdS7vSiZJm5WPIUYhkyh4uJLYE2yimXe4IkgslfJRdgJtot3Ybpa+BXwnsYM1T+
	anBGf/Zk+HnNM3OE6MuOMdBjUTd9OxdjsjzOV38mSMBgj/kNml38c+6WalS3j+w5cu01uW0h+kM
	SikTnBQBymekctoDcZNovySIPm4NtNFPzD4iIhuYMZ09RxEiLFhohci9J5s3Ac93/4JoIl47Sih
	I6F6fSjD6Y4ebDtI3btarYnukhluEN7241lS9Rfjng5cKxdvsnx2ktaYKIB3wECeeBbgfRs09KI
	P6TSN3HkVx0VxvVAndfZQXkxRKKj94ZBx9TFZ/oNiRLfTQ==
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr4018093c88.7.1797757976873;
        Sun, 20 Dec 2026 01:12:56 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm14208936eec.26.2026.12.20.01.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:12:56 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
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
	Kapil Vaswani <kapil@presceralabs.ai>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Sun, 20 Dec 2026 09:12:49 +0000
Message-ID: <20261220091249.1574794-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

The FRMR code uses the connection's QP and cm_id with nothing that makes
the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
while the connection drops posts the registration to a freed QP:

  BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
   rds_ib_post_reg_frmr+0x401/0x600
   rds_ib_get_mr+0x189/0x3d0
   __rds_rdma_map+0x5a0/0xc30
  Freed by task 13:
   rdma_destroy_qp+0x97/0x1f0
   rds_ib_conn_path_shutdown+0x19c/0xaa0

and closing a socket at that time makes the MR pool flush read the freed
cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
with an RDS socket on an RDMA device can trigger both.  Here rxe read the
freed QP; in other runs it unlocked a spinlock inside it, which writes
to freed memory.

Registration: add the gate the UEK tree uses (Link below).
__rds_rdma_map() counts the request in cp_rdma_map_pending and then
checks that the path is up; the shutdown marks the path down and waits
for the count to reach zero after rdma_disconnect() has put the QP in
the error state, so that a registration stuck behind other work requests
is flushed.  A full barrier between the two steps makes sure that either
the shutdown waits for the request or the request sees the path down.
Then it fails with -ENODEV as with no QP, which starts the connection and
makes sendmsg() return -EAGAIN.  setsockopt(RDS_GET_MR) passes no
connection and an ODP mapping does not use the QP, so neither is gated.

Invalidation: the teardown already waits for every MR in use, and only
an MR in use needs invalidating, so rds_ib_post_inv() checks the state
before it reads the cm_id.  The completion can release the MR before
ib_post_send() returns, so it counts the MR in use once more until then.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registration mode")
Cc: stable@vger.kernel.org
Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
Suggested-by: Allison Henderson <achender@kernel.org>
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
v6, for Sashiko's review of v5: wait for the map requests after
rdma_disconnect(), since a REG_MR stuck behind other work requests
completes only once the QP is in the error state (v5 could hang; a
forced test did); do not gate ODP mappings; wake only if someone waits.
Tested on rxe with KASAN and lockdep: the hang and the ODP failure show
on v5 and not here; forced delays in each race window and 24 four-minute
stress runs give no report.
v5: https://lore.kernel.org/r/20261218020425.3353819-1-piyus@presceralabs.ai/

 net/rds/connection.c |  1 +
 net/rds/ib_cm.c      |  9 +++++++++
 net/rds/ib_frmr.c    | 21 ++++++++++++++++++---
 net/rds/rdma.c       | 26 ++++++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 5 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623cfc..6df97d07e682 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -152,6 +152,7 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
 	cp->cp_send_gen = 0;
 	cp->cp_reconnect_jiffies = 0;
+	atomic_set(&cp->cp_rdma_map_pending, 0);
 	cp->cp_conn->c_proposed_version = RDS_PROTOCOL_VERSION;
 	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
 	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index 16bfeaaf3b97..ae7846910664 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -1094,6 +1094,15 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 				ic->i_cm_id, err);
 		}
 
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it; see
+		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
+		 * moves the QP to the error state, so their work requests
+		 * complete even if the send queue was stuck.
+		 */
+		wait_event(cp->cp_waitq,
+			   !atomic_read(&cp->cp_rdma_map_pending));
+
 		/* kick off "flush_worker" for all pools in order to reap
 		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
 		 */
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..71f608bf1676 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -270,13 +270,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 {
 	struct ib_send_wr *s_wr;
 	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
-	struct rdma_cm_id *i_cm_id = ibmr->ic->i_cm_id;
+	struct rdma_cm_id *i_cm_id;
 	int ret = -EINVAL;
 
-	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
+	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
+	 * after every MR in use has been released.  So read them only if
+	 * this MR is in use (an MR not in use has nothing to invalidate).
+	 * Acquire: read them only after this check.
+	 */
+	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
 		goto out;
 
-	if (frmr->fr_state != FRMR_IS_INUSE)
+	i_cm_id = ibmr->ic->i_cm_id;
+	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
 		goto out;
 
 	while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <= 0) {
@@ -293,7 +299,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
 	s_wr->send_flags = IB_SEND_SIGNALED;
 
+	/* The invalidation can complete and release the MR before
+	 * ib_post_send() returns, and the shutdown could then free the QP
+	 * that ib_post_send() is still using.  Count one more MR in use
+	 * until it returns, so the shutdown keeps waiting.
+	 */
+	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
 	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);
+	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
+	    wq_has_sleeper(&rds_ib_ring_empty_wait))
+		wake_up(&rds_ib_ring_empty_wait);
 	if (unlikely(ret)) {
 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
 		frmr->fr_inv = false;
diff --git a/net/rds/rdma.c b/net/rds/rdma.c
index 71b57abb96c4..14d2cd6d1e6e 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,27 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
 		rdsdebug("RDS: trans_private nents is %u\n", nents);
 	}
+
+	/* get_mr() uses the connection's QP, and the connection shutdown
+	 * frees that QP.  The shutdown first marks the path down and then
+	 * waits until cp_rdma_map_pending is zero; see
+	 * rds_ib_conn_path_shutdown().  We do the reverse: count ourselves
+	 * first, then check that the path is up.  So either the shutdown
+	 * waits for us, or we see the path down and give up without
+	 * touching the QP.  An ODP mapping does not use the QP, so it needs
+	 * neither.
+	 */
+	if (cp && !need_odp) {
+		atomic_inc(&cp->cp_rdma_map_pending);
+		/* The count must be visible before we read the state. */
+		smp_mb__after_atomic();
+		/* Acquire: if the path is up, its QP is fully set up. */
+		if (atomic_read_acquire(&cp->cp_state) != RDS_CONN_UP) {
+			trans_private = ERR_PTR(-ENODEV);
+			goto get_mr_done;
+		}
+	}
+
 	/* Obtain a transport specific MR. If this succeeds, the
 	 * s/g list is now owned by the MR.
 	 * Note that dma_map() implies that pending writes are
@@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && !need_odp &&
+	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
+	    wq_has_sleeper(&cp->cp_waitq))
+		wake_up_all(&cp->cp_waitq);
 
 	if (IS_ERR(trans_private)) {
 		/* In ODP case, we don't GUP pages, so don't need
diff --git a/net/rds/rds.h b/net/rds/rds.h
index e3937c1ff3a1..182c53427df4 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -120,6 +120,7 @@ struct rds_conn_path {
 
 	struct workqueue_struct	*cp_wq;
 	atomic_t		cp_state;
+	atomic_t		cp_rdma_map_pending;
 	unsigned long		cp_send_gen;
 	unsigned long		cp_flags;
 	unsigned long		cp_reconnect_jiffies;
-- 
2.53.0

