Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725114;
	b=DLe51a+QUg7oTq8WH04QgnrqQj1y0iDD2ad9FIuJUtiLTLdhqUsx7juiX6ry+yYISpmn
	 mRsZcBIfdStyV1j/MrvjH30Mau9bQ/rFx4uexKUsTW5KT7po4dtq0H1oW+K1Og9Pu85Ee
	 WO0qNJTWJVsxHdg2UpDMAbbjSqhOFiouH7HVVA8K4Z37N9uDUzBMxyBFd8Vg6rNUJCkcU
	 JFsA9c6W99Ovoxry/enQPrlWB+rEfuTyh8zFkWGxtGWS+6JCngkhyhca599ruJ++RH6X5
	 zZ5mTo7HKVDSSL5FGUiIXPB5SsUME3AAnzOAfZcscve/T8woGGq86/uCtjw077cziqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725114;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3Tn7GWxkTN8MFiO+GYLQvVTM04yUEdpbBJy6ZECVPvs=;
	b=LmgvC1OertBEYq4H7zxYn2454AnDXw2LLF25HPXbImJ2OX1x6PX3cw8bx0v6BzRWjECi
	 T1dGdiw7b1b6bsz3ax7hBCG/ioRy0ym7lpM9jWZKXR3y5DaRkjuUcoJz6tGwEO4dyMhw2
	 6T1vwe0e4EJY/q4f9XrIFjBhdSxV1ChXrY51mXpakblMfIa0Zhbk9z9B//GssvKlWgjh7
	 TCRYtFZJMdyTPcCrAIX/bU1AIK0n9n3YFMs6YAVfQkrC1OB7T3Faz5J0MdLjpSGBSl+06
	 Ns2aoeDCcXPWKjxh7FZwOBuWCcmHTwIUxGYG09vP9BOCU2yra9u6Jw2fphv79fEyO3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=1eomC1c7;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A29C606A336;
	Tue,  8 Dec 2026 10:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A29C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=1eomC1c7
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7026cd0b6;
	Tue, 8 Dec 2026 18:18:29 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/4] misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
Date: Tue,  8 Dec 2026 18:16:39 +0800
Message-ID: <20261208101641.11732-3-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25529748b03a1kunmb286684215b739
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTBoZVkJKH00fSBhIS0gYQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=1eomC1c7dRYTV1pVfjtgwUq48i0KZWu0n6F5ubctgrmSubL/PYLrb9DayF+cOoXKwBpvKfr713pxHNdic9n9av2GyUgXiaZA3pR+nekDu2v/1zCqSuQJaqFcGWwnB89qoURdvK6YOKg335okcPpy9BygzQ59ZiMciYlM+fqkttA=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=3Tn7GWxkTN8MFiO+GYLQvVTM04yUEdpbBJy6ZECVPvs=;
	h=date:mime-version:subject:message-id:from;

fastrpc_get_buff_overlaps() computes end = ptr + length without
checking for u64 wraparound, and fastrpc_get_payload_size() accumulates
inline invoke argument lengths and FASTRPC_ALIGN padding in a u64
without overflow checks. Crafted inline arguments in
FASTRPC_IOCTL_INVOKE can wrap pkt_size to a small value (smaller than
metalen), causing fastrpc_get_args() to allocate an undersized payload
buffer and underflow rlen = pkt_size - metalen. The subsequent
rlen < mlen check is bypassed, leading to an out-of-bounds kernel write
in copy_from_user() on the input path or an out-of-bounds kernel read
in copy_to_user() on the output path.

In addition, fastrpc_get_args() stored mlen in a signed int, subtracted
alignment padding from rlen without checking rlen first, and jumped to
bail with err == 0 when rlen < mlen.

Reject ptr + length overflow in fastrpc_get_buff_overlaps(), use
overflow-checked arithmetic in fastrpc_get_payload_size() returning 0
on overflow, reject pkt_size < metalen in fastrpc_get_args(), widen
mlen to u64, and return -EINVAL if remaining payload space is
insufficient.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 48 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index fb25cb0..61adce8 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -23,6 +23,7 @@
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <uapi/misc/fastrpc.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/overflow.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/bitops.h>
@@ -658,14 +659,17 @@ static int olaps_cmp(const void *a, const void *b)
 	return st == 0 ? ed : st;
 }
 
-static void fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
+static int fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 {
 	u64 max_end = 0;
 	int i;
 
 	for (i = 0; i < ctx->nbufs; ++i) {
 		ctx->olaps[i].start = ctx->args[i].ptr;
-		ctx->olaps[i].end = ctx->olaps[i].start + ctx->args[i].length;
+		if (check_add_overflow(ctx->olaps[i].start,
+				       ctx->args[i].length,
+				       &ctx->olaps[i].end))
+			return -EINVAL;
 		ctx->olaps[i].raix = i;
 	}
 
@@ -692,6 +696,8 @@ static void fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 			max_end = ctx->olaps[i].end;
 		}
 	}
+
+	return 0;
 }
 
 static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
@@ -726,7 +732,13 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 			return ERR_PTR(-ENOMEM);
 		}
 		ctx->args = args;
-		fastrpc_get_buff_overlaps(ctx);
+		ret = fastrpc_get_buff_overlaps(ctx);
+		if (ret) {
+			kfree(ctx->olaps);
+			kfree(ctx->maps);
+			kfree(ctx);
+			return ERR_PTR(ret);
+		}
 	}
 
 	/* Released in fastrpc_context_put() */
@@ -1034,13 +1046,21 @@ static u64 fastrpc_get_payload_size(struct fastrpc_invoke_ctx *ctx, int metalen)
 	size = ALIGN(metalen, FASTRPC_ALIGN);
 	for (oix = 0; oix < ctx->nbufs; oix++) {
 		int i = ctx->olaps[oix].raix;
+		u64 mlen;
 
 		if (ctx->args[i].fd == 0 || ctx->args[i].fd == -1) {
-
-			if (ctx->olaps[oix].offset == 0)
+			if (ctx->olaps[oix].offset == 0) {
+				if (size > U64_MAX - (FASTRPC_ALIGN - 1))
+					return 0;
 				size = ALIGN(size, FASTRPC_ALIGN);
+			}
+
+			if (check_sub_overflow(ctx->olaps[oix].mend,
+					       ctx->olaps[oix].mstart, &mlen))
+				return 0;
 
-			size += (ctx->olaps[oix].mend - ctx->olaps[oix].mstart);
+			if (check_add_overflow(size, mlen, &size))
+				return 0;
 		}
 	}
 
@@ -1098,6 +1118,8 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 	metalen = fastrpc_get_meta_size(ctx);
 	pkt_size = fastrpc_get_payload_size(ctx, metalen);
+	if (pkt_size < metalen)
+		return -EINVAL;
 
 	err = fastrpc_create_maps(ctx);
 	if (err)
@@ -1125,7 +1147,7 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 	ctx->rpra = rpra;
 
 	for (oix = 0; oix < ctx->nbufs; ++oix) {
-		int mlen;
+		u64 mlen;
 
 		i = ctx->olaps[oix].raix;
 		len = ctx->args[i].length;
@@ -1159,14 +1181,22 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 		} else {
 
 			if (ctx->olaps[oix].offset == 0) {
-				rlen -= ALIGN(args, FASTRPC_ALIGN) - args;
+				u64 pad = ALIGN(args, FASTRPC_ALIGN) - args;
+
+				if (rlen < pad) {
+					err = -EINVAL;
+					goto bail;
+				}
+				rlen -= pad;
 				args = ALIGN(args, FASTRPC_ALIGN);
 			}
 
 			mlen = ctx->olaps[oix].mend - ctx->olaps[oix].mstart;
 
-			if (rlen < mlen)
+			if (rlen < mlen) {
+				err = -EINVAL;
 				goto bail;
+			}
 
 			rpra[i].buf.pv = args - ctx->olaps[oix].offset;
 			pages[i].addr = ctx->buf->dma_addr -
-- 
2.34.1

