Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749456;
	b=TooSfW2nscjQuz3wQh5BbEhHuN9gFnuVuWjZN3qUyMrAqvVxAKVUHxuUOAXZI+N/X3pk
	 tWtsAsECh6OuMTNkpfjsI9GF40Jf/Q9echr7XoqCgTzZq9s0N9DVXRbUZZERR0svb7rmY
	 lh3VgFPPdoG/s1qRwZtEXEMIB05sCwraUaH07u3TW4nUgMGzyqFNHyPN6ikjSWXYsaeV5
	 pDWqRyTAvE1k0fBLsDc2ZkiKdvqVleflKGVV1QC78LUdWrzTalhSZmXEwPCXeAxjHYBLc
	 3DWUMvF/QeQmW3l5E5WG9Hx1mfj/LvkkVtrkK77Re2NdMWDNRV2f8yDauK2FvfJC9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=gYQA/eRCzX1XG8hJGy9fpOVHqADqGYUWbwmU6Im4Uv8=;
	b=SJaqv10iKDsvxtDIqEbGIBp3pc9bjrlMPx1swPq50GlULm4VVv2mENB29BODGlZ8LXnw
	 GW7+dm13zALsZFm0cEVQJjHrVu5ynN2oKJfVed1SxCkuLOOK2+WOhvGYGr3jcv3Fnq2ep
	 SpMcJHe0YVBBqhoSHf9GyN+WWHzP9JlbkVCpLQGN53gapIMQMvNp6K5d1LysnBjrHQq5y
	 utQEh9GG3vwHALO54B7JWY3h89POfwRetQ9THaIqaQ1JAId6pccOizkxNMFBlYmTgjE3U
	 UWQg8DxoAB9rjzylJ6omSO7OdSF5a3mdQJTqgoE4JMwYSua1ec2eT4pGPYjcn9dIieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=a+zNiApF;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68E5606A336;
	Tue,  8 Dec 2026 17:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68E5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=a+zNiApF
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702efd4fb;
	Wed, 9 Dec 2026 01:04:11 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 4/4] misc: fastrpc: do not treat DSP return values as interrupted invokes
Date: Wed,  9 Dec 2026 01:04:08 +0800
Message-ID: <20261208170408.51847-5-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2569ce1ac03a1kunm39e22d45a22a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0tKVkkdHkxDGkwYTExKSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=a+zNiApFLlYspTKPVaF26tz3OGpocfZ/aJoq7h60qNsobTN2SDrXJ7J76WCaP+nBoIPkk6aINoAy2am2O3OShu3mRd584vgVgh1P7uym0TAPS9Cy30+fZkEsZ8MdaMReOQcNrdjaREfr4xu1lnKLDTuEhlC4/qzy5DpfE8JmLCY=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=gYQA/eRCzX1XG8hJGy9fpOVHqADqGYUWbwmU6Im4Uv8=;
	h=date:mime-version:subject:message-id:from;

In fastrpc_internal_invoke(), the bail path checks
"err != -ERESTARTSYS && err != -ETIMEDOUT" to decide whether to remove ctx
from fl->pending and release the caller's reference, and checks
"err == -ERESTARTSYS" to move fl->mmaps onto
cctx->invoke_interrupted_mmaps.

However, err is also assigned the untrusted DSP response status
ctx->retval (and the return value of fastrpc_invoke_send()). If the DSP
completes a request normally with rsp->retval set to -ETIMEDOUT or
-ERESTARTSYS, the bail path mistakes the completed RPC for an interrupted
or timed-out wait: ctx is left on fl->pending and its cctx->ctx_idr slot
is never released while the file descriptor remains open (exhausting all
255 IDR slots and causing channel-wide -ENOSPC failures), and -ERESTARTSYS
additionally drains fl->mmaps into cctx->invoke_interrupted_mmaps.
Likewise, a failed rpmsg_send() returning -ETIMEDOUT or -ERESTARTSYS would
leak ctx even though no RPC was sent.

Track wait interruption/timeout explicitly with a local boolean set only
when fastrpc_wait_for_completion() returns an error, and gate both the
skipped cleanup and the invoke_interrupted_mmaps transfer on that flag.

Fixes: 387f625585d1 ("misc: fastrpc: handle interrupted contexts")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 92f511b..75565fa 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1420,7 +1420,7 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 {
 	struct fastrpc_invoke_ctx *ctx = NULL;
 	struct fastrpc_buf *buf, *b;
-
+	bool interrupted = false;
 	int err = 0;
 
 	if (!fl->sctx)
@@ -1457,8 +1457,10 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		ctx->is_polled = true;
 
 	err = fastrpc_wait_for_completion(ctx, kernel);
-	if (err)
+	if (err) {
+		interrupted = true;
 		goto bail;
+	}
 
 	/* make sure that all memory writes by DSP are seen by CPU */
 	dma_rmb();
@@ -1473,7 +1475,7 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		goto bail;
 
 bail:
-	if (err != -ERESTARTSYS && err != -ETIMEDOUT) {
+	if (!interrupted) {
 		/* We are done with this compute context */
 		spin_lock(&fl->lock);
 		list_del(&ctx->node);
@@ -1481,7 +1483,7 @@ bail:
 		fastrpc_context_put(ctx);
 	}
 
-	if (err == -ERESTARTSYS) {
+	if (interrupted && err == -ERESTARTSYS) {
 		spin_lock(&fl->lock);
 		list_for_each_entry_safe(buf, b, &fl->mmaps, node) {
 			list_del(&buf->node);
-- 
2.34.1

