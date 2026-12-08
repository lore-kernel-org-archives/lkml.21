Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749456;
	b=wyr+fNZSTqy8tV+UKL19d9yA3xARfBRajzGLcCayfbY+bQoGiHKqYRfX0PtuhbIu1OPh
	 rGPvvkbPKFuU6Jh7zj9zpMesuWh2QZj17vQey8Ch05HCwpWN+OxxVr3e3iEs4BGllOjCB
	 OGEUrt+ghCjYez7hCYYd8pEDH38swaqFK275oJo69bHEzJ2OOFBskk2FdWUP5gCXBFCQy
	 6oJ8kVhBYOL9TgzGHAAfwSlQfZynN9Zex96MZBRHVCEfxz6UlZ30K4ssEC171UG3t7vPT
	 vjj8LyMICqsr0YEEbthZr2WyT/dwkqqtnm0jJbn4+CXMapQHU+G1Vp8PsqcnYAo3Log==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/dObT6CUrFQh7k7t+FLPY13MQh4nE7XihLTJhoGEnlw=;
	b=wLk9TspS1bSWL4bexvOLKwwxXgtuHnzK+GGvaC6n06PZCvAfnOPFVYjpY1XCyWJl3C9H
	 u3X5ayJ8OmuPTJ5U8o5lsF1WfWfSdQ0odQ0fTw4uNJNwm/zOqFajHVLFpqGCDrw32wVbS
	 3XVmU8/BXnL86A6zlnBkVSI83Dp5v/Kpd4WwUNnpWsQSLVUv3sEKziszjuq0c+6nt93SA
	 ULB1f3lrd7aOa07MBlB/YdS0yJHjJau8g44SQ3b6u0+QnMPRYXMDpiQUA6xGr8nksFu3B
	 LiRfPAjndOQ2bsmEtdPEQD8jT4DsSxNaVDE/WAo11Iq44PyeADOnCsLLOpDszW8ts7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=MwGtn+TE;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C2F606A335;
	Tue,  8 Dec 2026 17:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=MwGtn+TE
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702efd0de;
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
Subject: [PATCH 2/4] misc: fastrpc: restrict fdlist cleanup to DSP-owned DMA handles
Date: Wed,  9 Dec 2026 01:04:06 +0800
Message-ID: <20261208170408.51847-3-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2569cdc7f03a1kunm39e22d45a228
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTxlOVhgfT09PSx4fSk8aHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=MwGtn+TEr7FnJFqtTDZ0pHGDSVPlkfqPJpTzE8I80NDRcL/u4jBQvnCCrSkmXK+hurIO2U1bNfdV6rrqhZYWRzz4sQ91SuyxLxG8bAUWmd55J5JegTMI/EFIGV0+EzbR5Qw3JnPGNzzc7I9e45OFwnJrK5dYCUxkALpMEuiadDs=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=/dObT6CUrFQh7k7t+FLPY13MQh4nE7XihLTJhoGEnlw=;
	h=date:mime-version:subject:message-id:from;

In fastrpc_put_args(), the cleanup_fdlist loop reads file descriptors from
the DSP-writable shared buffer ctx->fdlist and calls
fastrpc_map_lookup(fl, (int)fdlist[i], &mmap, false) followed by
fastrpc_map_put(mmap).

This has three problems:
1. fdlist cleanup is only meant to release DMA handle maps attached for
   arguments at index >= ctx->nbufs (which fastrpc_context_free() does not
   put). However, fastrpc_map_lookup() matches any map on fl->maps,
   including maps owned by ctx->maps[0..ctx->nbufs - 1],
   FASTRPC_IOCTL_MEM_MAP, or fastrpc_init_create_process(). A DSP placing
   such an fd (or repeating the same fd multiple times) in fdlist drops
   references it does not own, causing a deterministic use-after-free /
   double-free when fastrpc_context_free() or fastrpc_req_mem_unmap_impl()
   subsequently puts the same map.
2. Calling fastrpc_map_lookup() with take_ref=false returns a raw pointer
   after dropping fl->lock, allowing a concurrent fastrpc_put_args() or
   unmap to free the map before fastrpc_map_put(mmap) executes.
3. fdlist[i] is read twice from DMA memory without READ_ONCE() and
   blindly truncated from u64 to int.

Track DSP-owned DMA handle maps with a boolean flag on struct fastrpc_map
set only when fastrpc_create_maps() attaches a DMA handle
(i >= ctx->nbufs). Add fastrpc_map_claim_dma_handle() to atomically
locate and clear is_dma_handle under fl->lock, transferring the single
DSP-owned reference to the caller so duplicate fdlist entries,
non-DMA-handle maps, and concurrent responses cannot drop foreign
references or race with fastrpc_free_map(). Remove the now-unused
take_ref parameter from fastrpc_map_lookup() so it always acquires a
reference under fl->lock, and read fdlist[i] once with READ_ONCE() and
bounds-check it against INT_MAX.

Fixes: 8f6c1d8c4f0c ("misc: fastrpc: Add fdlist implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 63 ++++++++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 27eb762..2396565 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -251,6 +251,7 @@ struct fastrpc_map {
 	u64 len;
 	u64 raddr;
 	u32 attr;
+	bool is_dma_handle;
 	struct kref refcount;
 };
 
@@ -433,7 +434,7 @@ static int fastrpc_map_get(struct fastrpc_map *map)
 
 
 static int fastrpc_map_lookup(struct fastrpc_user *fl, int fd,
-			    struct fastrpc_map **ppmap, bool take_ref)
+			      struct fastrpc_map **ppmap)
 {
 	struct fastrpc_map *map = NULL;
 	struct dma_buf *buf;
@@ -448,11 +449,9 @@ static int fastrpc_map_lookup(struct fastrpc_user *fl, int fd,
 		if (map->fd != fd || map->buf != buf)
 			continue;
 
-		if (take_ref) {
-			ret = fastrpc_map_get(map);
-			if (ret)
-				break;
-		}
+		ret = fastrpc_map_get(map);
+		if (ret)
+			break;
 
 		*ppmap = map;
 		ret = 0;
@@ -465,6 +464,32 @@ static int fastrpc_map_lookup(struct fastrpc_user *fl, int fd,
 	return ret;
 }
 
+static struct fastrpc_map *fastrpc_map_claim_dma_handle(struct fastrpc_user *fl,
+							int fd)
+{
+	struct fastrpc_map *map, *found = NULL;
+	struct dma_buf *buf;
+
+	buf = dma_buf_get(fd);
+	if (IS_ERR(buf))
+		return NULL;
+
+	spin_lock(&fl->lock);
+	list_for_each_entry(map, &fl->maps, node) {
+		if (map->fd != fd || map->buf != buf || !map->is_dma_handle)
+			continue;
+
+		map->is_dma_handle = false;
+		found = map;
+		break;
+	}
+	spin_unlock(&fl->lock);
+
+	dma_buf_put(buf);
+
+	return found;
+}
+
 static void fastrpc_buf_free(struct fastrpc_buf *buf)
 {
 	if (!buf)
@@ -881,7 +906,8 @@ static dma_addr_t fastrpc_compute_dma_addr(struct fastrpc_user *fl, dma_addr_t s
 }
 
 static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
-			      u64 len, u32 attr, struct fastrpc_map **ppmap)
+			      u64 len, u32 attr, bool is_dma_handle,
+			      struct fastrpc_map **ppmap)
 {
 	struct fastrpc_session_ctx *sess = fl->sctx;
 	struct fastrpc_map *map = NULL;
@@ -955,6 +981,7 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 			goto get_err;
 		}
 	}
+	map->is_dma_handle = is_dma_handle;
 	spin_lock(&fl->lock);
 	list_add_tail(&map->node, &fl->maps);
 	spin_unlock(&fl->lock);
@@ -975,10 +1002,10 @@ get_err:
 static int fastrpc_map_create(struct fastrpc_user *fl, int fd,
 			      u64 len, u32 attr, struct fastrpc_map **ppmap)
 {
-	if (!fastrpc_map_lookup(fl, fd, ppmap, true))
+	if (!fastrpc_map_lookup(fl, fd, ppmap))
 		return 0;
 
-	return fastrpc_map_attach(fl, fd, len, attr, ppmap);
+	return fastrpc_map_attach(fl, fd, len, attr, false, ppmap);
 }
 
 /*
@@ -1056,10 +1083,14 @@ static int fastrpc_create_maps(struct fastrpc_invoke_ctx *ctx)
 
 		if (i < ctx->nbufs)
 			err = fastrpc_map_create(ctx->fl, ctx->args[i].fd,
-				 ctx->args[i].length, ctx->args[i].attr, &ctx->maps[i]);
+						 ctx->args[i].length,
+						 ctx->args[i].attr,
+						 &ctx->maps[i]);
 		else
 			err = fastrpc_map_attach(ctx->fl, ctx->args[i].fd,
-				 ctx->args[i].length, ctx->args[i].attr, &ctx->maps[i]);
+						 ctx->args[i].length,
+						 ctx->args[i].attr, true,
+						 &ctx->maps[i]);
 		if (err) {
 			dev_err(dev, "Error Creating map %d\n", err);
 			return -EINVAL;
@@ -1259,10 +1290,14 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 cleanup_fdlist:
 	/* Clean up fdlist which is updated by DSP */
 	for (i = 0; i < FASTRPC_MAX_FDLIST; i++) {
-		if (!fdlist[i])
+		u64 fd = READ_ONCE(fdlist[i]);
+
+		if (!fd)
 			break;
-		if (!fastrpc_map_lookup(fl, (int)fdlist[i], &mmap, false))
-			fastrpc_map_put(mmap);
+		if (fd > INT_MAX)
+			continue;
+		mmap = fastrpc_map_claim_dma_handle(fl, (int)fd);
+		fastrpc_map_put(mmap);
 	}
 
 	return ret;
-- 
2.34.1

