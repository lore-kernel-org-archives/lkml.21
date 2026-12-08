Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749456;
	b=irsQd3h7KRTE7lw6ebeaQ6xZf4W19XPC6UlinCyjzRPd5DXpak0wpFJBFRTbJEKCfMv6
	 2FpCgxwjRrGWJr0YpV71klFzZLD4wvPmObxaRQ6pXHgZ4eGcqjVJZSMZA/LtQb+V9y2Uw
	 ASLLrHFR+UG5T6S7Nuw4XvH+dU/+/A76uZVoelMMyzZlnAg5QfZ20f+Gb+uLSeHsjZ4tO
	 BaCEKB0dq+vT5I7w/1TL312x9+3huxDSyGaNEqdMOthdEYiUaOZ1SBubmGo3h36U4TwZe
	 BORfaAixGVqGuVS9Se8egOscMpjynbrclo82++xaENANgcBekiUNycKhlpyOXe91Ghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=VqZpvsez5iQCLz1ydM8Uz/8EunZOvj0YWSq5+SoTUNM=;
	b=scntvlsopPdm6rqiOXqKvUJITeCimmOEUkU6D1BR0mbcRKNwVCxf/AH5XLx8HNkeSNii
	 8XqNyVfuXcDlAISGhJmjwlgXf5VtO6UPnmjYOBmXEpqLaFC3YyPG77hq+7w32aUC1R0xE
	 jRPb+Wq59N/1Yu7TQgJFMGxNJrcUcKBXIUFd4YabDwyapBWC/onql4GncZlle91Qzn7jU
	 7hh+3dsvCQtB81jpE/uIzqR/MVNWjl+xp26NDY8qtYm+uGjRlia+ZaWoZJLOk+qSX+VS7
	 ll8dGNuUnM950b4qBE62T50EcDwhd0g8Spduug78017rcnCNJnaou2+RsJhXeITRiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=xn07QnQw;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08606606A334;
	Tue,  8 Dec 2026 17:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08606606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=xn07QnQw
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702efd0c0;
	Wed, 9 Dec 2026 01:04:09 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/4] misc: fastrpc: validate output buffer bounds in fastrpc_put_args()
Date: Wed,  9 Dec 2026 01:04:05 +0800
Message-ID: <20261208170408.51847-2-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2569cd9e403a1kunm39e22d45a225
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTk4fVkxLHkxOSkNJTRlMSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=xn07QnQwMRV7VtcJ/WqCV0Awj8+wgndPVYc05x+kuM/Gb6GY0UA9AN6+vS+6Dh7Rvc7zbmvv52ekAjVTHv3jHxl21NwM5F9VRabn+dRPYU5d4d439uExjCPb7GtNPpTbUyHH+LaTnmILRJdacVJaks4ikQZkMQtzCI+LicPUQ3M=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=VqZpvsez5iQCLz1ydM8Uz/8EunZOvj0YWSq5+SoTUNM=;
	h=date:mime-version:subject:message-id:from;

fastrpc_put_args() copies inline output arguments back to the caller using
rpra[i].buf.pv and rpra[i].buf.len read directly from the invoke payload
buffer ctx->buf->virt, which is DMA-coherent memory shared with and
writable by the remote DSP.

Neither the source address nor the length is validated before copying:
1. A malicious or compromised DSP can overwrite rpra[i].buf.pv with an
   arbitrary kernel virtual address (or point it into the metadata header
   containing kernel pointers), causing copy_to_user() to disclose
   arbitrary kernel memory to userspace.
2. A DSP can set rpra[i].buf.len larger than ctx->args[i].length. For
   kernel-initiated RPCs (such as fastrpc_get_dsp_info(),
   fastrpc_req_mmap(), and fastrpc_req_mem_map()), dst points to a small
   stack or heap buffer, resulting in an out-of-bounds kernel write via
   memcpy().

Read rpra[i].buf.pv and rpra[i].buf.len once with READ_ONCE(), skip
zero-length outputs, and verify that len does not exceed
ctx->args[i].length and that [src, src + len) lies within the inline
payload region [ctx->buf->virt + fastrpc_get_meta_size(ctx),
ctx->buf->virt + ctx->buf->size).

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627..27eb762 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1226,17 +1226,32 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 
 	for (i = inbufs; i < ctx->nbufs; ++i) {
 		if (!ctx->maps[i]) {
-			void *src = (void *)(uintptr_t)rpra[i].buf.pv;
+			u64 src = READ_ONCE(rpra[i].buf.pv);
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
-			u64 len = rpra[i].buf.len;
+			u64 len = READ_ONCE(rpra[i].buf.len);
+			u64 buf_virt = (uintptr_t)ctx->buf->virt;
+			u64 buf_start = buf_virt + fastrpc_get_meta_size(ctx);
+			u64 buf_end = buf_virt + ctx->buf->size;
+
+			if (!len)
+				continue;
+
+			if (len > ctx->args[i].length ||
+			    src < buf_start || src > buf_end ||
+			    len > buf_end - src) {
+				ret = -EINVAL;
+				goto cleanup_fdlist;
+			}
 
 			if (!kernel) {
-				if (copy_to_user((void __user *)dst, src, len)) {
+				if (copy_to_user((void __user *)dst,
+						 (void *)(uintptr_t)src,
+						 len)) {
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

