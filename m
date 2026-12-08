Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725133;
	b=ZjO6ECFoW89dRTLHAq1cXe7ySmmLc0ClrlOWn6EGwhAySJwOJxB0rWozS5R38nZvBiAi
	 V+OclENRrXDAocqiQJPA4PlhAAsf0R85/7WqvAWgr4ADhsRFiGMkLiwS9mWdPMIeySjKg
	 ufnNfdhaAbbOV1qYccpRDOw9F0cFaf1KoV9d0UHUg2f+pTcSH0D5K+oTqJIcl61yLGSsP
	 NRe7W5svgn4K+2gKQGb3YjC++UM1gITLKMy2WIzqOuiWU0/YyWsE3Dhh6mvwE/CG4VoNl
	 HjEt4SlkppF/OwtpAYNdFdJDvRrvftZaBPuzznlGBcnFS2mvRqrbXIwUs+mzyn3YnfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725133;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=o8EqNj6tMpMwZpFAIjMNEMaIg2TSdjaLGY98dBkqWwM=;
	b=13zjw7s23SCcYrkXkdgCjDTaEDH8DCUkuoiuGeqoFPQiMzFEn9n6/8cM9Kg38K49IZXA
	 em7CBRs8+SmyieMBO4H8xACPwkCEhdKIoX5OP60wSZoyhJaPsV8uvMHrvtEDnXhFhNdbQ
	 UFJPi43teJ4AkHC2T2UP8GOOlyDWRl3uxT5kKM9B3Fm2r37FJWHOl0E/+8/jAcXl/XzYc
	 YY60iJ74PNfs6uza4+rBL19tdUNQ9MTWOQpxEhDHjL+OPN3dYl0y2gRK2QgrDnEVsObjw
	 njkrqL7RKG/xmjcayFnyHE60AS28nkR439ovvIoEgSD/ooH76cDdkbMKvpj9vHtkIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=K6IiNyJw;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19818606A339;
	Tue,  8 Dec 2026 10:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19818606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=K6IiNyJw
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7026d10f0;
	Tue, 8 Dec 2026 18:18:48 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/4] misc: fastrpc: exclude mapped buffers from inline overlap calculation
Date: Tue,  8 Dec 2026 18:16:40 +0800
Message-ID: <20261208101641.11732-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
References: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25529bec903a1kunmb286684215b78a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0IfVkJJTBoYHUpPGEtDSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=K6IiNyJwdFpXv9LZ7Jajpe6BbnTvXoQhdj49MCH2x9Yp+kwpZmsfvZZ5+WKYdwmKt3Q7VRzeBdfVhcslwnSqKZlGyMbyMdq1+Rn9fxI00p1jNRBVzd8Ik9ldEQpq3kmYi4kTuJcVT9ncYvIVIy3tfy/IRXdRplyEMeL7HuKa210=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=o8EqNj6tMpMwZpFAIjMNEMaIg2TSdjaLGY98dBkqWwM=;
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

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 41 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 61adce8..0b57c46 100644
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
+			uintptr_t src = (uintptr_t)rpra[i].buf.pv;
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
 			u64 len = rpra[i].buf.len;
+			uintptr_t buf_start = (uintptr_t)ctx->buf->virt;
+			uintptr_t buf_end = buf_start + ctx->buf->size;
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
+						 (void *)src, len)) {
 					ret = -EFAULT;
 					goto cleanup_fdlist;
 				}
 			} else {
-				memcpy(dst, src, len);
+				memcpy(dst, (void *)src, len);
 			}
 		}
 	}
-- 
2.34.1

