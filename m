Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736566;
	b=JpvsWuy/bK5e9TIyAjWhS6WWnICt1La5CJV7xhSE6nLKTQEqCvp5/J+gebZ4Uag/6amU
	 FZolVYcQX1yaw+yAOfKW0jCnO8DSvccWUrGDqMQHyCOjayiQCSoLrvaSecMvLGpjw4y1J
	 7sAOziTzBgfgy7gXyIQaqzPd52jWUF5KnX86bShiUJ8ZRQP8MrjbJPmGr0d8ZUykDcvih
	 5stN9WxO7//7gkEbmt4CIoUNskj1t6cx0moJPqi1IxL1piYkLfawn9xRf9ufA53Z2px47
	 bmWPK7ZQ8FjWfEKuEDd/WckMFohujLGkTI4DGjFWGj9PUaqkkPQdRVncY9Zv1UO5dLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736566;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=z6yPOzyWIcKZRrFFECzJpCOTrWuZeueahgkQHQo3pWg=;
	b=FDnpKFvO1vwawtgB1FnlGdOaEcIQPNmQXdwLeX2hbo7QosGFRGu1xp4fsFombwc2xb5Q
	 x9/jcL1VaFs8pCsObZGtyrNUAvaCh12dVnUsEEVxFKsxi6D7ylTbamVnYCl0x9Gj1hsoj
	 cBZgnENbGrMO06hqqNgShU+TtUkS41GEb5w8UkdlSGqdCkxgr2ziNku1c+p/YxiHqcnSF
	 sVivH5LwgTwGir1sPu4ZwgvfaT2YvTdveeHz/clrQUN1q5S0e4vJqmaIDvesrfV13iHeu
	 +fXarzHr1GYnH1FHeaGVZhf1y19VRWW3XiBLbXzdw/J06/HBtyOFk+hZxAUr0W4gcMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=4d4Akcp+;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70464606A333;
	Tue,  8 Dec 2026 13:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70464606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=4d4Akcp+
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702b42dba;
	Tue, 8 Dec 2026 21:29:20 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 3/4] misc: fastrpc: exclude mapped buffers from inline overlap calculation
Date: Tue,  8 Dec 2026 21:29:06 +0800
Message-ID: <20261208132907.25686-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa255d82dd303a1kunmcb9b9216116b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkxKVhhJSUIaS0sZTU8YSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=4d4Akcp+3hGIVhZxb9ExZxLvjJI7hL2HabeHWLMBmdx1V/2xrLK2KA+1C0PXPdn2xPSi4z/P2KHwdYLxxAPkZCdRtwQ/dnKO5qFtHe3CSzzF8cQZZSvprS+JEE24dUQJRjB6PnAPT0lagmOdRJk+q5aZNyScIBcTzS7XgCdSKHs=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=z6yPOzyWIcKZRrFFECzJpCOTrWuZeueahgkQHQo3pWg=;
	h=date:mime-version:subject:message-id:from;

fastrpc_get_buff_overlaps() merges user address ranges across all
invoke arguments without distinguishing dma-buf-backed ("mapped",
fd != 0 && fd != -1) arguments from inline arguments. However,
fastrpc_get_payload_size() only reserves payload space for inline
arguments because mapped arguments are not copied into the invoke
payload buffer.

When an inline argument overlaps a mapped argument's user virtual
address range, the mapped argument inflates olaps[oix].offset without
contributing any bytes to the payload buffer. fastrpc_get_args() then
computes rpra[i].buf.pv = args - olaps[oix].offset before
ctx->buf->virt and performs an out-of-bounds kernel write via
copy_from_user() (or out-of-bounds read in fastrpc_put_args()).

Skip mapped and zero-length arguments when computing inline overlap
offsets in fastrpc_get_buff_overlaps(), while retaining all raix
entries for iteration. Also verify inline copy spans remain within the
allocated invoke payload buffer in fastrpc_get_args() and
fastrpc_put_args().

Fixes: 25e8dfb83cda ("misc: fastrpc: take into account of overlapping buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v2:
- Update Fixes tag to 25e8dfb83cda ("misc: fastrpc: take into account of
  overlapping buffers").
- Compare rpra[i].buf.pv as u64 in fastrpc_put_args() for 32-bit safety.

 drivers/misc/fastrpc.c | 41 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 61adce8..20e005e 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -665,17 +665,27 @@ static int fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 	int i;
 
 	for (i = 0; i < ctx->nbufs; ++i) {
+		ctx->olaps[i].raix = i;
+		if ((ctx->args[i].fd != 0 && ctx->args[i].fd != -1) ||
+		    !ctx->args[i].length)
+			continue;
+
 		ctx->olaps[i].start = ctx->args[i].ptr;
 		if (check_add_overflow(ctx->olaps[i].start,
 				       ctx->args[i].length,
 				       &ctx->olaps[i].end))
 			return -EINVAL;
-		ctx->olaps[i].raix = i;
 	}
 
 	sort(ctx->olaps, ctx->nbufs, sizeof(*ctx->olaps), olaps_cmp, NULL);
 
 	for (i = 0; i < ctx->nbufs; ++i) {
+		int raix = ctx->olaps[i].raix;
+
+		if ((ctx->args[raix].fd != 0 && ctx->args[raix].fd != -1) ||
+		    !ctx->args[raix].length)
+			continue;
+
 		/* Falling inside previous range */
 		if (ctx->olaps[i].start < max_end) {
 			ctx->olaps[i].mstart = max_end;
@@ -1198,7 +1208,18 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 				goto bail;
 			}
 
+			if (ctx->olaps[oix].offset >
+			    args - ((uintptr_t)ctx->buf->virt + metalen)) {
+				err = -EINVAL;
+				goto bail;
+			}
+
 			rpra[i].buf.pv = args - ctx->olaps[oix].offset;
+			if (len > (uintptr_t)ctx->buf->virt + pkt_size -
+				  (uintptr_t)rpra[i].buf.pv) {
+				err = -EINVAL;
+				goto bail;
+			}
 			pages[i].addr = ctx->buf->dma_addr -
 					ctx->olaps[oix].offset +
 					(pkt_size - rlen);
@@ -1260,17 +1281,29 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 
 	for (i = inbufs; i < ctx->nbufs; ++i) {
 		if (!ctx->maps[i]) {
-			void *src = (void *)(uintptr_t)rpra[i].buf.pv;
+			u64 src = rpra[i].buf.pv;
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
 			u64 len = rpra[i].buf.len;
+			u64 buf_start = (uintptr_t)ctx->buf->virt;
+			u64 buf_end = buf_start + ctx->buf->size;
+
+			if (!len)
+				continue;
+
+			if (src < buf_start || src > buf_end ||
+			    len > buf_end - src) {
+				ret = -EINVAL;
+				goto cleanup_fdlist;
+			}
 
 			if (!kernel) {
-				if (copy_to_user((void __user *)dst, src, len)) {
+				if (copy_to_user((void __user *)dst,
+						 (void *)(uintptr_t)src, len)) {
 					ret = -EFAULT;
 					goto cleanup_fdlist;
 				}
 			} else {
-				memcpy(dst, src, len);
+				memcpy(dst, (void *)(uintptr_t)src, len);
 			}
 		}
 	}
-- 
2.34.1

