Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872277;
	b=ME0zvmizaMvYAFByx/LkGTxxi3bL82ll60abdX/VX5f7zUJn9uWhgXO5M+iVjaKlkFs2
	 4srdBXMmOxVFlWd4T6d14TUITVA7x/dOAaIhYFoIsC6lLQaP+MUCNpSdB3m4c2Pqn6Vjl
	 S8z9CX7KGDhJJ3NNRafN5F+BMFhKKQnxqLNzRUBHtjspovry5ArLTjoT8me5S7BvzImxt
	 HE5NqFg7iFfdloXDfWsbuEBnmwH63fVo9Ox9tO0IVInOGSv38vjWrBjsFFY5Ls9Kpokq3
	 Yv/01ARbZl6VmPsTKMeBc5qNSmspR8cwmcq1XyVoIfph1ykKa36lQPKe5bWhCCr9eEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
	b=spsLmjbxARuZVVyM2w0Xh4drDmRwudohO0PbmQbeyTvgBugCtfyqeY996ntaiffQavgr
	 J5NvGEfuTzMAh3BfvxFVXg3MQZblH+9bVsl6a3fm6ceZvfnsKeUpU26e9SNEiOdIsb/3X
	 14G/zIOPU52EYmTgIoGv465e4fxswj7kIAQqri3lYZZl0VMZX/3Z5Vh0rrL4KfBaUUbv8
	 fC3AsCsTSobrLYCdOCFxsy+aJHsOaHwD98WLwz6dG/ouhQFlicyY3jCa9/K8wSALuGxgg
	 bNQQQo6Mb7L6oY1Y8zcXcDwqMdhyWmye/nP2hFebsQ5hm52oePwhnV3Y7OZbN1Ij2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oODc8ltw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A0A606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oODc8ltw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso12009235e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872276; x=1797477076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
        b=oODc8ltwb/+tjPj2DXDppsVSo++TaeER00gCT4A+fyciTRC9L1L36RLcIkRh2QM1gQ
         5y2+QVYPjlmC6h6VX7tALLmDYwjj7dBc3RuCK+UqAdywqUq0SRPBtF7ONSsv04QTTytk
         aErsCdbyThkfN867xA7Lo7y+GIlGiQdTYVWoIEZYaDhUUB7QFfONvMx5wkUV0GDyEW7Z
         VtfqvGjbxkOyVazEgr0Up0U4WcSD1ma3Kcaent6MQePtgLhc679YmuqCb34fjLbU4uCU
         rML4OS61ZyLK5c1Ph/eT96sANqSuSAr9FRO+0BOOjJtcWpal5mS+3113Nh0u+95MEfAC
         Nv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872276; x=1797477076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
        b=gYQtVck16v9puktMpv0TZcd9gKweeJ3eAeUghF6TBRvxio3wd+0SNSaZB5M6rUcb7E
         5eq5qq4fbGiJuI+OpzPwJtxifhSWQHrzpychfGf2ZLFUXKfdve5kqe6m9kaUouB3asm7
         APKvhaUBNiqcmcwP31hpsuhUEBz5eceTrs3q4GAxcxetDUCS2YpuzvZKkZz7lw1NKZ4Z
         y4Waaem2B/iTAHko9fjpxpcMDXN7wT6LQWer4Iea78kkiWrfTR8uVIoMRPez+bEDc2I1
         dp7UkpLUBhPI0xGW4XeYuA6wWWV9SgF80atgUJ4qBETcjZhsGVsYYtvDdkNbYJQLxu53
         JCsQ==
X-Forwarded-Encrypted: i=1; AL+hErE3JkhgCI+HMbQkA5bCZOJMOgpLPqdxG6mCXhxZYCK/Sywgc0WAy3c8XWynAqfZHOv4tDJXePbk8YgjccY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bXgLOOfaaUBLWPmH+0HWp0f6yg85nyL3eqOP1nwKQrtDDU2z3
	afhJ56dL36ZQhs4TXBnb8SZRgS+XA2roxqAVHGpSDifXXwi6chUg8jCm
X-Gm-Gg: AZFdTZfl3G65oMqsvMm/8/XQ8Z2wV0FAbpw4BJTYsIz2pZoApgpN8G14zHQGgzFvoJ8
	rU+DavwJUPehG+wJS5NqaZprkXEznUNBK8XCCFv8BQlOQnLEFD6gAw5DTpYZbmkBHvn8zPqwkjX
	zzEolGTpcDjgsYOD92aYXThLIssB+3w7EHYd57psw7zbgzdWo1h+3wkPoCNEtznMVzXtvZBKnk2
	DK10jfC2Xn1O2NgoVcxoiNmCd80x72ZbUbpGOXXk8cz5rLpy7l8C8MqjCvRt1EKFWdQ2bgosSHX
	7I7wmUIMWUlkGg+JQE+jpeulJv/mVKFGs/u+o4oS96/arrnKn8MLBASgsEv4X83wKw4ptu3z29v
	roDkVTtsCbCFyxjSYp1+2Dl8aHtg31CyJiVo+KrjTxG2p4zp6iBMotp44o96GZoI2cPuamU7NqX
	x2W+EcZQABlA2LHCwJTqBTfSqeeQk9W0kuwnb/flvMChw+Qxvd2vNwueF8VTnXFIw+50r1EaQRR
	0RmzSz/gsllq5joHRkqwOA8NTgc5ZaS70FZ6ZLq7wiCCobScaS8dp7uedjZu4p+iyplYsXC7m8z
	vHG8nxoiIpUFKNCG7tR3DO2MlUMTDSqL9MvS0FvcG8i334PJmPat8TYeSKsWZ8Rx51evzHIYYbz
	/86ZzGgg5CTZ9RaLB30fkTK7MHMqSgQDquxX8O/5RnamdOvOcYjJTAazmcwLO0W+Pe6IzYSQPoo
	aoB5iaknIRXsV2
X-Received: by 2002:a05:600c:3506:b0:4a5:26b8:4507 with SMTP id 5b1f17b1804b1-4bc0ed516e3mr89548175e9.21.1796872275757;
        Wed, 09 Dec 2026 19:11:15 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:15 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] NTB: ntb_transport: Handle link events in one work item
Date: Thu, 10 Dec 2026 06:11:02 +0300
Message-Id: <20261210031104.2544-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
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

From: Dave Jiang <dave.jiang@intel.com>

ntb_transport_event_callback() queues link_cleanup on a link-down and
link_work on a link-up. They are separate work items, so they can run in
either order. A cleanup that runs late cancels the pending link_work,
because link_is_up is still false, and nothing queues it again. Or it
tears down the link that link_work has just set up.

A late cleanup also clears the scratchpads after the peer has written
them for the next link-up, and the peer stops writing once it has read
ours. Either way the transport link stays down until the next link
event. It happens when ntb_transport probes shortly before the peer
enables its link.

Handle both directions in link_work. The event callback records a
link-down in a flag and always queues link_work. link_work tears the link
down first when the flag is set, then sets it up if the hardware link is
up. A work item never runs on two CPUs at once, so the teardown always
comes first and nothing has to cancel link_work.

Clear the scratchpads in the event callback, on the link-down itself,
before the peer can write them for the next link-up. ntb_spad_write() is
an MMIO or memory store on every driver with scratchpads, so this is
safe in the callback. Also clear them in probe before the link is
enabled, for values left by an earlier user of the device.

The old link_work ran the whole setup again on every link-up event. That
is what recovered a side that missed a link-down the peer saw.

Keep that recovery without resetting a live link. On an event while the
link is up, read back the VERSION we wrote into the peer's scratchpad.
The peer clears it only when it starts a new handshake. If it is gone,
tear down, drop the peer's stale VERSION and QP_LINKS, and set up again.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb).
With a test-only 200 ms delay of the link-down teardown to force the
order, the link came up in 50 of 50 rounds, against 39 of 50 before.

With the device dropping one end's link-down events, a load/unload churn
test passed 20 of 20 rounds. Without the VERSION read-back, that end
stayed down in the first round.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Reported-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Link: https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 104 +++++++++++++++++++++++++-----------
 1 file changed, 74 insertions(+), 30 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 3cf2d778b..40d1fdf36 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,8 +253,9 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* NT_LINK_DOWN: set by a link-down event, cleared by link_work */
+	unsigned long link_flags;
 	struct delayed_work link_work;
-	struct work_struct link_cleanup;
 
 	struct dentry *debugfs_node_dir;
 
@@ -292,6 +293,8 @@ enum {
 #define NTB_QP_DEF_NUM_ENTRIES	100
 #define NTB_LINK_DOWN_TIMEOUT	10
 
+#define NT_LINK_DOWN		0
+
 static void ntb_transport_rxc_db(unsigned long data);
 static const struct ntb_ctx_ops ntb_transport_ops;
 static struct ntb_client ntb_transport_client;
@@ -1016,16 +1019,27 @@ static void ntb_qp_link_down(struct ntb_transport_qp *qp)
 	schedule_work(&qp->link_cleanup);
 }
 
-static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
+/*
+ * The scratchpad registers keep the values if the remote side goes down,
+ * blast them to give them a sane value the next time they are accessed.
+ * Called from the link event callback, so it must not sleep.
+ */
+static void ntb_transport_clear_spads(struct ntb_transport_ctx *nt)
 {
-	struct ntb_transport_qp *qp;
-	u64 qp_bitmap_alloc;
 	unsigned int i, count;
 
-	if (!atomic_read(&nt->link_is_up))
-		cancel_delayed_work_sync(&nt->link_work);
+	count = ntb_spad_count(nt->ndev);
+	for (i = 0; i < count; i++)
+		ntb_spad_write(nt->ndev, i, 0);
+}
 
-	guard(mutex)(&nt->link_event_lock);
+static void ntb_transport_link_teardown(struct ntb_transport_ctx *nt)
+{
+	struct ntb_transport_qp *qp;
+	u64 qp_bitmap_alloc;
+	unsigned int i;
+
+	lockdep_assert_held(&nt->link_event_lock);
 
 	atomic_set(&nt->link_is_up, false);
 
@@ -1042,32 +1056,22 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 
 	for (i = 0; i < nt->mw_count; i++)
 		ntb_free_mw(nt, i);
-
-	/* The scratchpad registers keep the values if the remote side
-	 * goes down, blast them now to give them a sane value the next
-	 * time they are accessed
-	 */
-	count = ntb_spad_count(nt->ndev);
-	for (i = 0; i < count; i++)
-		ntb_spad_write(nt->ndev, i, 0);
-}
-
-static void ntb_transport_link_cleanup_work(struct work_struct *work)
-{
-	struct ntb_transport_ctx *nt =
-		container_of(work, struct ntb_transport_ctx, link_cleanup);
-
-	ntb_transport_link_cleanup(nt);
 }
 
+/*
+ * Clear the scratchpads on the link-down event itself, not in the work: a
+ * late clear can wipe what the peer writes for the next link-up, and the
+ * peer does not write again once it has read ours.
+ */
 static void ntb_transport_event_callback(void *data)
 {
 	struct ntb_transport_ctx *nt = data;
 
-	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
-		schedule_delayed_work(&nt->link_work, 0);
-	else
-		schedule_work(&nt->link_cleanup);
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) != 1) {
+		ntb_transport_clear_spads(nt);
+		set_bit(NT_LINK_DOWN, &nt->link_flags);
+	}
+	mod_delayed_work(system_percpu_wq, &nt->link_work, 0);
 }
 
 static void ntb_transport_link_work(struct work_struct *work)
@@ -1082,6 +1086,38 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * One work item handles both directions, so a link-down's teardown
+	 * always runs before the next link-up's setup.
+	 */
+	if (test_and_clear_bit(NT_LINK_DOWN, &nt->link_flags))
+		ntb_transport_link_teardown(nt);
+
+	if (ntb_link_is_up(ndev, NULL, NULL) != 1)
+		return;
+
+	/*
+	 * An event while the link is up. We may have missed a link-down the
+	 * peer saw: it then cleared its scratchpads, including the VERSION we
+	 * wrote, and waits for us to write them again. Otherwise leave the
+	 * live link alone.
+	 */
+	if (atomic_read(&nt->link_is_up)) {
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION)
+			return;
+		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
+		ntb_transport_link_teardown(nt);
+		/*
+		 * Drop what the peer wrote before its reset. VERSION is
+		 * enough for the link info: the peer rewrites the rest on
+		 * every try and writes VERSION last. It sets QP_LINKS bits
+		 * only after it has read the VERSION we write below.
+		 */
+		ntb_spad_write(ndev, VERSION, 0);
+		ntb_spad_write(ndev, QP_LINKS, 0);
+	}
+
 	/* send the local info, in the opposite order of the way we read it */
 
 	if (nt->use_msi) {
@@ -1443,7 +1479,13 @@ static int ntb_transport_probe(struct ntb_client *self, struct ntb_dev *ndev)
 
 	mutex_init(&nt->link_event_lock);
 	INIT_DELAYED_WORK(&nt->link_work, ntb_transport_link_work);
-	INIT_WORK(&nt->link_cleanup, ntb_transport_link_cleanup_work);
+
+	/*
+	 * Clear values left by an earlier user of the device before the link
+	 * is enabled; the link event below clears them only if the link is
+	 * down.
+	 */
+	ntb_transport_clear_spads(nt);
 
 	rc = ntb_set_ctx(ndev, nt, &ntb_transport_ops);
 	if (rc)
@@ -1487,7 +1529,6 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 
 	/* Stop transport work before clients release their QPs. */
 	disable_delayed_work_sync(&nt->link_work);
-	disable_work_sync(&nt->link_cleanup);
 
 	ntb_bus_remove(nt);
 
@@ -1500,7 +1541,10 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 			ntb_transport_free_queue(qp);
 	}
 
-	ntb_transport_link_cleanup(nt);
+	scoped_guard(mutex, &nt->link_event_lock) {
+		ntb_transport_link_teardown(nt);
+		ntb_transport_clear_spads(nt);
+	}
 	ntb_link_disable(ndev);
 	ntb_clear_ctx(ndev);
 
-- 
2.34.1

