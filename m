Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749456;
	b=sqXj4BuVjxLSx8ETIvBhjUHWWluSTmK/DT709gFa20KUyI/onB47ZUyJWE555SxmVx0G
	 mQxGx45FCxovZyMRdFM+vG32Y5/+qzdCTpXI0Xy8klbIeu0oqKpCgKJ02HrA13y/MzV2M
	 Uac3VEr2rMQNdJ/sJBkgYS3WXoadPgP1z9z/Antf0zRHlhDb8DbX/0c+XAl0Ltpq29mPf
	 IE/hgEbZakIGiHMzVlrlGWR6e74J0umIRbgH8aaowe+rKWLoHuDIJuw2lgyBCV4PyQVKu
	 uZDM+VBpay0rDTQSMZpHAiFiR1MlCd6stUu6tUEsoH270ixQMo1M8elI+nN61wdNVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=fZusR/kj+dpA6v8Rr2LrNr7gbpc6MJWlnX8Ru7nh3Ik=;
	b=B864T6NUK88LH76dK0Vzc3zFwzY7ge3UMZgTBe6lvvHSG35Tnpl29w2PLt7LyqQO2b1N
	 wAqlqMvp9C454NzVZmvpWGdQCB5VZU9aJV5UkhVS+HvZDvDkA2M0R71mVWGyDrm3TNCTB
	 6D4JCchsCe0+foaR7JdvcUHRJwpdAeNkUG4B0CFd7EQQLij3fV8fs1SolxA4dtsQmkXzN
	 2lYXi0kqi53/4iO4nrAlh+pr/Pd4E9/TwOZxsl8dM5QTmVbeeZ8f4FERHgsLfC4OSNLmO
	 pH8BG9+oxQE2cU0NTj/w1lq586vWn4Y8P7ewElh3NLMSW0ZicCBRif5PKUvCnctvr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="CGBfCn5/";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08577606A32F;
	Tue,  8 Dec 2026 17:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08577606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=CGBfCn5/
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702efd118;
	Wed, 9 Dec 2026 01:04:10 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/4] misc: fastrpc: prevent duplicate or premature responses in rpmsg callback
Date: Wed,  9 Dec 2026 01:04:07 +0800
Message-ID: <20261208170408.51847-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208170408.51847-1-hujt25@mail2.sysu.edu.cn>
References: <20261208170408.51847-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2569cdeea03a1kunm39e22d45a229
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSB5MVh0aTkpCTh5JSh8ZSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=CGBfCn5/2W0+7pjLAigGFD3w6Ie/uSYYROLHYoc+POUMaDfQyArmKafqHGD7ZXayNSOmn3NiEb0Z2/xwijppeDVP4btHv0jgUxFH0QDeROE9q+dK/UatZzp2HxtriDqKrJTSdRR3C0yrjPy3XDplKhVsUviNjatgHgAn22Am7fU=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=fZusR/kj+dpA6v8Rr2LrNr7gbpc6MJWlnX8Ru7nh3Ik=;
	h=date:mime-version:subject:message-id:from;

fastrpc_invoke_send() takes a single reference on ctx for the in-flight
DSP request, and fastrpc_rpmsg_callback() schedules put_work to drop that
reference upon receiving a response. However, fastrpc_rpmsg_callback()
releases cctx->lock immediately after idr_find() and never checks whether
a response is actually pending for that context:

1. If the DSP sends a duplicate response with the same ctxid and sequence
   number while ctx is still in cctx->ctx_idr, fastrpc_rpmsg_callback()
   schedules put_work a second time, dropping the caller's reference and
   freeing ctx while fastrpc_internal_invoke() is still using it (UAF /
   double-free).
2. Because fastrpc_context_alloc() inserts ctx into cctx->ctx_idr before
   fastrpc_invoke_send() takes the DSP reference (and even before
   kref_init()), a premature response matching the ctxid and sequence
   number causes an unbalanced put on ctx.
3. Reading ctx->ctxid and accessing ctx after releasing cctx->lock races
   with fastrpc_context_free(), which acquires cctx->lock only around
   idr_remove().

Add a rsp_pending flag to struct fastrpc_invoke_ctx, set under cctx->lock
alongside fastrpc_context_get() in fastrpc_invoke_send() and cleared on
rpmsg_send() failure under the same lock. Hold cctx->lock in
fastrpc_rpmsg_callback() across idr_find(), sequence validation, and
atomically claiming rsp_pending (true -> false). Using a dedicated flag
rather than is_work_done preserves polling mode, where
poll_for_remote_response() sets is_work_done before the glink COMPLETE
response arrives to release the DSP's reference.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 43 +++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 2396565..92f511b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -272,6 +272,8 @@ struct fastrpc_invoke_ctx {
 	bool is_work_done;
 	/* process updates poll memory instead of glink response */
 	bool is_polled;
+	/* set while an rpmsg response is expected for this context */
+	bool rsp_pending;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
 	struct completion work;
@@ -1310,6 +1312,7 @@ static int fastrpc_invoke_send(struct fastrpc_session_ctx *sctx,
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_user *fl = ctx->fl;
 	struct fastrpc_msg *msg = &ctx->msg;
+	unsigned long flags;
 	int ret;
 
 	cctx = fl->cctx;
@@ -1324,15 +1327,26 @@ static int fastrpc_invoke_send(struct fastrpc_session_ctx *sctx,
 	msg->sc = ctx->sc;
 	msg->addr = ctx->buf ? ctx->buf->dma_addr : 0;
 	msg->size = roundup(ctx->msg_sz, PAGE_SIZE);
+
+	spin_lock_irqsave(&cctx->lock, flags);
 	fastrpc_context_get(ctx);
+	ctx->rsp_pending = true;
+	spin_unlock_irqrestore(&cctx->lock, flags);
 
 	ret = rpmsg_send(cctx->rpdev->ept, (void *)msg, sizeof(*msg));
+	if (ret) {
+		bool put_ctx;
 
-	if (ret)
-		fastrpc_context_put(ctx);
+		spin_lock_irqsave(&cctx->lock, flags);
+		put_ctx = ctx->rsp_pending;
+		ctx->rsp_pending = false;
+		spin_unlock_irqrestore(&cctx->lock, flags);
 
-	return ret;
+		if (put_ctx)
+			fastrpc_context_put(ctx);
+	}
 
+	return ret;
 }
 
 static u32 fastrpc_read_poll_addr(struct fastrpc_invoke_ctx *ctx)
@@ -2774,6 +2788,7 @@ static int fastrpc_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	struct fastrpc_invoke_ctx *ctx;
 	unsigned long flags;
 	unsigned long ctxid;
+	u64 expected_seq;
 
 	if (len < sizeof(*rsp))
 		return -EINVAL;
@@ -2793,9 +2808,8 @@ static int fastrpc_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	spin_lock_irqsave(&cctx->lock, flags);
 	ctx = idr_find(&cctx->ctx_idr, ctxid);
-	spin_unlock_irqrestore(&cctx->lock, flags);
-
 	if (!ctx) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
 		dev_err(&rpdev->dev, "No context ID matches response\n");
 		return -ENOENT;
 	}
@@ -2808,15 +2822,26 @@ static int fastrpc_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	 * driver would call complete() on the wrong context, waking a thread
 	 * whose buffers are still being accessed by the DSP.
 	 */
-	if (FIELD_GET(FASTRPC_CTXID_SEQ_MASK, rsp->ctx) !=
-	    FIELD_GET(FASTRPC_CTXID_SEQ_MASK, ctx->ctxid)) {
+	expected_seq = FIELD_GET(FASTRPC_CTXID_SEQ_MASK, ctx->ctxid);
+	if (FIELD_GET(FASTRPC_CTXID_SEQ_MASK, rsp->ctx) != expected_seq) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
 		dev_dbg(&rpdev->dev,
 			"Stale glink response ctx 0x%llx (expected seq 0x%llx), dropping\n",
-			rsp->ctx,
-			FIELD_GET(FASTRPC_CTXID_SEQ_MASK, ctx->ctxid));
+			rsp->ctx, expected_seq);
 		return 0;
 	}
 
+	if (!ctx->rsp_pending) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		dev_dbg(&rpdev->dev,
+			"Unexpected or duplicate glink response ctx 0x%llx, dropping\n",
+			rsp->ctx);
+		return 0;
+	}
+
+	ctx->rsp_pending = false;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
 	ctx->retval = rsp->retval;
 	ctx->is_work_done = true;
 	complete(&ctx->work);
-- 
2.34.1

