Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150027;
	b=LnmLDmKuR1j75jAKNx1TvRdrqIZQ1iV2UISO/MJPtzbP2MR3Usl40iUosdbIr3Fcop2J
	 WpTlwlgBXdzxS4aiTnL11XTILqGrVw5Bajpc5ZSjAK+WocaLdnJp31AmvJxuhZbcNDNXM
	 aZoQwQSsMHywNw1e6Fw+94QKl6/XO0HA9VVdScjPQANTjyIgO+JfgkBF6CcIoj6OVAi8b
	 BZ9Mq3VGg+fmHr8O7AKFA+dsOQjZNujpQuW05BaoSv5/FyyIZq7vQw8YY9IMS0BgOXdhn
	 BXwGy+MiauF6xoIbzb6Q7rzjsLe9bskqe4vSZEusxyn9gZbu0Hb9oreNUtbQ7W+fBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
	b=r+8sR9JUpVLnT/Mn4AB8N5om0MWI6CSV1j5PoxByxF6nZFJBXJuH0FMWyd77Wmnqbxth
	 Ni5DWNgy34RLWTcwshdPG/2W0cRpfUOhHWjRGJVjwhr81H3uRT00tkiOc2DXD4IMwAzNy
	 e9pLMm62tE91RHURf408+ulyMj4AS6o0tW2C+Wz9Z517xOfVXWYrZwohbKiq/kEkfdiB1
	 HDGG+QCPDE67Ebiu9CPiqbDL4llC1s6BNdyMkMBLMpKkP0BCLQLI9UVG59xLzDjqNTF+4
	 JetjB4hPrdS/HYnuRMD9gwwLTy02BJcTtfRg8Ig2cgh4hZtcMYtSAiuEqKcK2w4eNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejQpqp9y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52EB606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejQpqp9y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1949965f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798150025; x=1798754825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
        b=ejQpqp9yCdp9tcm/w20bWRfhKQ3FIy7OjEx/NCIznvrwHgkO9fNX70vnA8k0dtPTqD
         SKzl4QFXTjyoJingWLhAd5mlUhZ5Dg9rvZn6TVyajswv5CP628KccjGOA64asQpZFkZH
         fMM7ogda9Mv4VAsVSWuDBFhstLVJXRjrqF39vlQPAt13g+SbRzzHanS6yDY8M8qaqRO0
         NeOvVl9nXmJc/qOkitUIuKmE9y4le82fZo/VLj70DEkrfrerwfuS5CPgg9OHEGDbR7qh
         o5Le/e73jqV6sAJbmmty3kzwWfuPbF4bQjLslif2ImvrWpE2AGIGy0vNo1caoihY8TwV
         PNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798150025; x=1798754825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
        b=DEmT3Ko7osbMkz32LhgToZT+IQBk8EBruNHbXRb0z6ojfyIBX/5DFD7FxPBVI5qiyf
         oexfLHSIPR8d/FEgq4Xxf6h38cYkvg2nmC23uJ0597zo8N6wwYAYR9ASwGZ7O/ZopjWy
         k9lQ4lP1+99Pn+Zg8CB0hpd8kpr2gMvJTZRLeUyldiak9Lm1jgvySy9pQE6t43EB8pQO
         4kO/OMJwZ967udxr+0idNUUC/FXQv9iDnxQ1ZwzYYOPsJ+IJrrw9PjC2Lpnl5SL2BICG
         YHqkH8ge27lIiOt+Mv5qx7RDU1VyfvZps2Ex0WynYILVrFQWzuPe40TgBqkYK0DiMNiX
         8rng==
X-Forwarded-Encrypted: i=1; AL+hErH+R9ZM2F5Ou88xFTXAh2BnLob9rORtj2XdbkV2ImiDeOKeaOFAeSUkWE9FuPy0WcTzkTIeazxyDVn2gGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1uogKENQ9iRN7eh3g9yA3Qlfm0H+0IYQkLU6RR1Y/sTpd9k9V
	vjQKykH67Q2ED5xAJ4/HIlEmWuNTtdGNfyiNIC+1cBDyEljdKNZn5eqY
X-Gm-Gg: AZFdTZfRw/mke1OQnuQEpo4YCbse0IXmQm3mPaaIzHuc3Agc3KpgnMe54ukTRUmS8LP
	9IZMy2z6hi10RSRGBr7o8Qs5rfSWUttFPpNacLKBNXhQ9edIcDUyZ0R+Put+57JOq7Mv7Tf+Xlo
	P6eci93cqSh6Xzp9z8bMMXEnWrPiqjCadp7xtsMFgBypm0nPE0YGbefuP0aKHz8ix4E5rhyicfU
	QHvOKNfgfP55FufCDUrQDw855SPTHFuXeVFvUm4/RN4+65tbtzQosyCnYZBCmLYMalgm+0ojREZ
	G8ZjOQSEJ91Uj2j7cxkzECUbF2MbkdVMpxGt22CXmeWIQXqylIIsZuCdn2y+hPLu6NxUExL8u5a
	8L46D6Yj+OEluccVphXgAEBLXO5UiYmE6yPmfqmgV7ANJ86k9ihG6ilOa+FUGECvMvFev7BY92I
	aXHoDfqZ4N3tm7rjRhhNUClj/gUxd4IqusSSUZB7H9oWcAz1r7BMC2ruJUNGZQnUtmrDL9bikDJ
	NsumGoniDnJg4O/qNK9b46lwO4N2L7Oh+THxyDG4oEcMr5wSMygappzNp+dVwwgXYGQtY8rdLD9
	iult5Q1fbMkXeLKdGbf2GDPukaFegBZ+W/zH3OX5CVgnS7EmfWs28DZcc6f4k+nTNrc3WOVAob6
	Zg0kX+dI2tUazASndc9tW9SVoUZhDUhUWzrVKrvJXJHtB1quXvusMtfUlwrSRXCjlpEOq
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4f00dc04f6fmr18071279f8f.43.1798150024972;
        Thu, 24 Dec 2026 14:07:04 -0800 (PST)
Received: from hermes-agent.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm10981280f8f.14.2026.12.24.14.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:07:04 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
Date: Thu, 24 Dec 2026 22:06:47 +0000
Message-ID: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

A fastrpc_user outlives the channel while its file is open. Its maps and
buffers are then released through session devices that
fastrpc_rpmsg_remove() has already removed and that have lost their
IOMMU: dma_direct_unmap_sg() takes the IOVA for a physical address, and
dma_free_coherent() would free the wrong pages. On a Surface Pro 11
(X1E80100) this is an Oops in dcache_inval_poc() when the CDSP is stopped
while cdsprpcd is blocked in an invoke.

It was hidden while the pending context of such a daemon was leaked on
channel removal, which kept the user alive for ever.

Take a rwsem for reading around the DMA API calls on those devices, and
mark the channel dead under the write side before they are removed. After
that maps are only detached, and buffers are leaked: user space may still
have them mapped.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on 7.3.10 with this change backported, except the hunk in the probe
    error path: 2 test_resume cycles and 3 hibernations, no Oops; without it,
    the Oops above. On linux-next, and for that hunk, it is only compile tested.

 drivers/misc/fastrpc.c | 99 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 91 insertions(+), 8 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecf..dca90e442de9 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -19,6 +19,7 @@
 #include <linux/sort.h>
 #include <linux/of_platform.h>
 #include <linux/rpmsg.h>
+#include <linux/rwsem.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -336,6 +337,13 @@ struct fastrpc_channel_ctx {
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
+	/*
+	 * Read side: DMA API calls on the session devices and on the rpmsg
+	 * device. Write side: fastrpc_dma_kill(), which sets dma_dead before
+	 * those devices go away.
+	 */
+	struct rw_semaphore dma_sem;
+	bool dma_dead;
 	bool secure;
 	bool unsigned_support;
 	bool poll_mode_supported;
@@ -393,6 +401,47 @@ static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+/*
+ * A fastrpc_user, and with it its maps and buffers, can outlive the channel:
+ * the file stays open after fastrpc_rpmsg_remove() has removed the session
+ * devices. The DMA API must not be used on them from then on, so buffers
+ * that are still around at that point are leaked.
+ */
+static bool fastrpc_dma_get(struct fastrpc_channel_ctx *cctx)
+{
+	down_read(&cctx->dma_sem);
+	if (cctx->dma_dead) {
+		up_read(&cctx->dma_sem);
+		return false;
+	}
+	return true;
+}
+
+/* For callers that may hold a dma-buf reservation lock */
+static bool fastrpc_dma_tryget(struct fastrpc_channel_ctx *cctx)
+{
+	if (!down_read_trylock(&cctx->dma_sem))
+		return false;
+	if (cctx->dma_dead) {
+		up_read(&cctx->dma_sem);
+		return false;
+	}
+	return true;
+}
+
+static void fastrpc_dma_put(struct fastrpc_channel_ctx *cctx)
+{
+	up_read(&cctx->dma_sem);
+}
+
+/* Wait for DMA API calls in flight and refuse new ones */
+static void fastrpc_dma_kill(struct fastrpc_channel_ctx *cctx)
+{
+	down_write(&cctx->dma_sem);
+	cctx->dma_dead = true;
+	up_write(&cctx->dma_sem);
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -417,8 +466,11 @@ static void fastrpc_free_map(struct kref *ref)
 				return;
 			}
 		}
-		dma_buf_unmap_sgt_unlocked(map->attach, map->table,
-					   DMA_BIDIRECTIONAL);
+		if (fastrpc_dma_get(map->fl->cctx)) {
+			dma_buf_unmap_sgt_unlocked(map->attach, map->table,
+						   DMA_BIDIRECTIONAL);
+			fastrpc_dma_put(map->fl->cctx);
+		}
 		dma_buf_detach(map->buf, map->attach);
 		dma_buf_put(map->buf);
 	}
@@ -486,8 +538,15 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	if (fastrpc_dma_get(buf->fl->cctx)) {
+		dma_free_coherent(buf->dev, buf->size, buf->virt,
+				  fastrpc_ipa_to_dma_addr(buf->fl->cctx,
+							  buf->dma_addr));
+		fastrpc_dma_put(buf->fl->cctx);
+	} else {
+		pr_warn_ratelimited("fastrpc: channel removed, leaking a %llu byte buffer\n",
+				    buf->size);
+	}
 	kfree(buf);
 }
 
@@ -511,8 +570,11 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
-				       GFP_KERNEL);
+	if (fastrpc_dma_get(fl->cctx)) {
+		buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+					       GFP_KERNEL);
+		fastrpc_dma_put(fl->cctx);
+	}
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
 		kfree(buf);
@@ -889,9 +951,14 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 	if (!a)
 		return -ENOMEM;
 
+	if (!fastrpc_dma_tryget(buffer->fl->cctx)) {
+		kfree(a);
+		return -ENODEV;
+	}
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
 			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
 			      buffer->size);
+	fastrpc_dma_put(buffer->fl->cctx);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,11 +1003,17 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 {
 	struct fastrpc_buf *buf = dmabuf->priv;
 	size_t size = vma->vm_end - vma->vm_start;
+	int ret;
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	if (!fastrpc_dma_tryget(buf->fl->cctx))
+		return -ENODEV;
+	ret = dma_mmap_coherent(buf->dev, vma, buf->virt,
+				fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	fastrpc_dma_put(buf->fl->cctx);
+
+	return ret;
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
@@ -983,14 +1056,21 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		goto get_err;
 	}
 
+	if (!fastrpc_dma_get(fl->cctx)) {
+		err = -EPIPE;
+		goto attach_err;
+	}
+
 	map->attach = dma_buf_attach(map->buf, sess->dev);
 	if (IS_ERR(map->attach)) {
 		dev_err(sess->dev, "Failed to attach dmabuf\n");
 		err = PTR_ERR(map->attach);
+		fastrpc_dma_put(fl->cctx);
 		goto attach_err;
 	}
 
 	table = dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
+	fastrpc_dma_put(fl->cctx);
 	if (IS_ERR(table)) {
 		err = PTR_ERR(table);
 		goto map_err;
@@ -2909,6 +2989,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	rdev->dma_mask = &data->dma_mask;
 	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
+	init_rwsem(&data->dma_sem);
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
@@ -2982,6 +3063,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
+	fastrpc_dma_kill(data);
 	of_platform_depopulate(rdev);
 	fastrpc_remote_heap_release(data, rpdev);
 	fastrpc_channel_ctx_put(data);
@@ -3014,6 +3096,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 
 	fastrpc_remote_heap_release(cctx, rpdev);
 
+	fastrpc_dma_kill(cctx);
 	fastrpc_cb_devices_destroy(rpdev);
 
 	fastrpc_channel_ctx_put(cctx);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

