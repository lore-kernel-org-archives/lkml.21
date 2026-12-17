Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545737;
	b=0TbbTUjSfH7ngSM6hfcC3IAizR+8wdMj2jkDoAXPXa3EwhNo27K2ESe/yN06N7LGu5n6
	 ZMc4oD8dSaReT2nXED+oRvvhJuPwb7elNfr697xqDa9khEFi9gGr2QZsuu8Dn+rQwyQmI
	 ldyKDohy1SPbijUPSbJ3UQ9W3YBC/y0FUvcvi50vPJsFfJXTTz9xEnOPthvyPWPb0x2FM
	 LZtHqsWOHtmYzbLkos2cURmd+tmqdrXgBuDbP1S/NlQ6YUp+/OItUXl1DMt6tXyCPxOdZ
	 74hOXDZ3M/ll/ogkIiCl3mimTjglcm3mll1os5wPgRgPFMe095qBaDiVipn3XA+AdJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
	b=ISrisBRSBFj6ZMUQoV+tEo6Ec92C3WqfS2ZsW7I1hQZQgFLm8SEx3bt0MMSC3lSia1fq
	 R+DCe/K593h2RTortBssEqndQLTZRRxq7v4HqhmDDEiBLYCpjanm0aY1Dt27+PTzgV3xy
	 F427GOLlV9D1bDWfujCL9Bk1LJQ69mCdU8rYAuXC6JbllVXH5MQunZkDlm0OkzN0aL5sR
	 NQFs1NFeK4ZJ9TOWJnhCzw1ZeYMfRmWWUI4v6dyM/Wkhdsv53mAxycdDzzm+3KIvohBTG
	 TkzoE8rLYgV0n1eBGHTKJA+wGUZIFhFrUuAOS7VSDFOQJo2a9IIFZ8J+MulCrOB9udA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI+blaU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BD2606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BD2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI+blaU0
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so959504a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
        d=google.com; s=arc-20260327;
        b=QhUwa3z8pVb0gVtygKA3EmCXIJ7mKJXDUP44TcazU90dCAZuR06HelvCa1s5V4qlAb
         CpFE7QC8PKfOSYmQuXQrjBRa2R+oovJFDOvI+m/xW+PiNsxtjao0Vm2VJCWOksXkSrbU
         Vtwgz1vmuQmOs3MoAKUfzcgq7xFuKlZipWcM+xWYxMbHAxS81KBcFLu3rvXQaTIkqfz+
         WMa9PNj3yhl0IC7LU0MStTRjklStmeS8ER6YefoVMkE/GVsmU95KaAwkNSOdkzP4Cj4w
         mGdE35LzC8mmU+haE66qvYsuS9gPxyShs9m5Y1CGwUMOay5+vsoZZfAc/5IIaru84cPn
         NEAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        fh=5g5zjvd+VDF2kzTo2Bp27pcxwI8zt6RbTR6olb2tlbM=;
        b=Olq2GZLPHnXz8/yIe2uLHzE4W8JpeaBl4nsy9dHIZjyUHKsrgnN9E43lRqHZ81pIFR
         bCTcc3mbCafLlG/FKe5XDt5BGsF2KTls0/2dMJ+jKK6pz/qYbBtb1haQ81UuhtoMffK1
         8x0y9ScpbYp9SL4W03kATZEhGjHpu0Pkj5CAxq4cI4K/LxpFQvDhRXEQO1xE0oTfYJ8Y
         TWyIuO9xD2T0oOyTmaFTE0ppHLdXG5c4Bh8evc5PhZV7FM6uqe0v8pIXFrnYwS3uSGOL
         jnManOcLL5JYoREUyweGulSQVhrK7rOfIkEpLMyEmZeWNlCGPT/I+3WrGngLOynJCRWW
         c15A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        b=zI+blaU0RpsA6mgZGttS6auRhR6RYgg89ljRureXPH6iCOQKVaPCn2Ft4/94qZcKKs
         ai4qhlYxNeoxx0Peydhy6KNoTt11d2D+usfjW1elSiwEvRGJyBD4K1LlY7ePTZSyY0Gl
         xgULjGckeNAY1lY2TQ0HylJ9/4VOEFGP0Xs4+vxmHau34sc+eYs+V9YLBDIqnQNd5Kq5
         wrw99oU/yUf/T+C9Ascwdb95nkQpSINCzszkzNP22YvT4r1UZJst2DSN8lW4OAlpfRi5
         wJRAp4XUcI36SdEuDZKUCAyjtREMy1xENJC7tqq5NaHL0BhdGbx7U4ugmLWy2yLOi+jp
         4Ggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545736; x=1798150536;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
        b=sSvd3YQ+QUNBoAZce9f9OBDpdu59nE2YSfkAmvA2pSRtB/BQPWaAWRZi/mXRWxe/ko
         FQgOfMVmgp3CjTMDHRN//uI5Zab3TQPqFD6Mg9jkQ5ukxoDWPeahKaA6OGNszhELpGyg
         aL+0Ncb3FmqU173h29jkZva8c2CkumIfypBeJwr0jUVpO4s7aBesWYOOE33BlVXT1+TK
         uXaVaSKPHtfW3W44sdL4fbwmlZqf/fIvBNlkoMgTPnVl9oIDd10ByP9sAR0EqcHPCZNl
         Gki7isrgPzK+ET6RBkjutxMpXnh5ArVGFgeqt1wrNFSzUoVQfKaCWNvIpTZkn2+MP8Il
         WmuA==
X-Forwarded-Encrypted: i=1; AL+hErGr/1DNGkxIUewpPI0YqNHwJ4FmnlM93H0AfKt3O606yYmoYE1kfmrAR5vauPs+ovMJLphfpPtKaaEcLaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHpFevZn+066QMSvWusuBUnl0rOldbCGAuJZ92Ck4JdmmBHt0P
	L9pR9maG3mOVJYjRjWAjQ9cUZHVYdHBj8nysvnhnoMKqecjQOLqQBDoyvtHqnRJufdnQVV6ZJ9k
	+cAD4jL3yr3Ga1um7oSSUb2rizZ87Ldo=
X-Gm-Gg: AZFdTZcRoFaNhUuMYxeCnoZQtgvBvl5Suna5SKTQyvCRivoxozsFkmd7HsR4gFAPn+P
	FauZIvtAs2VVtXrEoyBlRxxIeXAEsIUN3Y5AN2m1ITg8AJeR37DHFWdfD3ISWjEIm9t19MdCX40
	eF6k+oMYxzXwFmsnYMp/QRkcvFLNngftpqcP2kx1RV60TikJ5KR3rAuEWaBlXnjXKXYkc46l0pV
	jruoEOGz4/qoFGUKUqanRA2JNW8tst4w4eqA/JQah0lZ0i9JTw5Rc/P56kYqP+HWmfR4PD36ou9
	mCkdoBL0ttBC1EkjHWHiELuCE/hDvXB2WrDrHDXxgJeDfJKUVROUGLVoZGM5Hn1xU+jPwqTDZA3
	RebzRyUYTII1ceIuxsmnRf2ybe4SbdEGF5h/1EMwtoA9yQ+9LVPkOKF4Nt03eUWyNRQ==
X-Received: by 2002:a05:6a21:8a89:b0:423:9742:e3e6 with SMTP id
 adf61e73a8af0-42b422096aemr96180637.5.1797545735526; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:34 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:34 -0800
X-Gm-Features: Aa3M54ptY7DCB9NgnCQ-WU_IWj3WaPwae9owtk_gh05QnJNCPleq7au-UMVJAcQ
Message-ID: <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
Subject: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM assign
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), fastrpc assigns the reserved-memory
region to the DSP at probe time without allocating it from the device's
DMA pool.  For a reusable shared-dma-pool region, the pages remain free
in the buddy allocator as MIGRATE_CMA while ownership has already been
transferred to the DSP.  The HLOS can then allocate, migrate or map
those pages through CMA, dma-heap or page migration and touch
XPU-protected memory, which hangs the CPU.

If the device has a CMA or coherent DMA pool, allocate the entire
region with dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
calling qcom_scm_assign_mem(), and verify that the returned DMA address
matches the reserved-memory range.  Release the region back to the
HLOS and then free it to the DMA pool on remove and on probe error.
Regions not backed by a DMA pool (no-map reserved memory) are never in
the buddy allocator, so keep their previous handling.

The DMA pool fields in struct device depend on CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT, so guard their accesses with the matching
ifdefs to keep randconfig builds working.

Also set the DMA mask before devm_of_reserved_mem_device_init() so a
coherent pool is validated against the real mask, and initialize the
channel lock before the reserved memory is set up so the release path
can use it.  Keep the devres-managed reserved-memory lifetime instead
of calling of_reserved_mem_device_release() manually.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 156 ++++++++++++++++++++++++++++++++---------
 1 file changed, 124 insertions(+), 32 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ca5af64f3..a0249f101 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -324,6 +324,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	void *remote_heap_cookie;
+	bool remote_heap_assigned;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2625,6 +2627,72 @@ static const struct of_device_id
fastrpc_poll_supported_machines[] __maybe_unuse
 	{},
 };

+static bool fastrpc_has_dma_pool(struct device *dev)
+{
+#ifdef CONFIG_DMA_CMA
+	if (dev->cma_area)
+		return true;
+#endif
+#ifdef CONFIG_DMA_DECLARE_COHERENT
+	if (dev->dma_mem)
+		return true;
+#endif
+	return false;
+}
+
+static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
+					 struct device *rdev)
+{
+	unsigned long flags;
+	void *cookie;
+	phys_addr_t addr;
+	u64 size;
+	bool assigned;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	addr = cctx->remote_heap_addr;
+	size = cctx->remote_heap_size;
+	cookie = cctx->remote_heap_cookie;
+	assigned = cctx->remote_heap_assigned;
+	cctx->remote_heap_addr = 0;
+	cctx->remote_heap_size = 0;
+	cctx->remote_heap_cookie = NULL;
+	cctx->remote_heap_assigned = false;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (!addr && !size && !cookie && !assigned)
+		return;
+
+	if (assigned && cctx->vmcount) {
+		u64 src_perms = 0;
+		struct qcom_scm_vmperm dst_perms;
+		int err, i;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(addr, size, &src_perms,
+					  &dst_perms, 1);
+		if (err) {
+			/*
+			 * Leave the allocation unreleased: returning pages the
+			 * DSP still owns to the buddy allocator can hang the CPU.
+			 */
+			dev_err(rdev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&addr, size, err);
+			return;
+		}
+	}
+
+	if (cookie)
+		dma_free_attrs(rdev, size, cookie, addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2647,21 +2715,57 @@ static int fastrpc_init_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	}

 	/*
-	 * Audio PD (ADSP) is a static PD: cache the region so its lifetime
-	 * is tied to the rpmsg channel instead of being controlled by
-	 * userspace.
+	 * If the region is backed by a DMA pool, allocate it before assigning
+	 * it to remote processors. Reusable CMA pages are still in the buddy
+	 * allocator as MIGRATE_CMA until allocated, so assigning them to
+	 * another VMID while they remain allocatable lets the HLOS touch
+	 * memory owned by the DSP and hangs the CPU.
 	 */
-	if (domain_id == ADSP_DOMAIN_ID) {
-		cctx->remote_heap_addr = res.start;
-		cctx->remote_heap_size = resource_size(&res);
+	if (fastrpc_has_dma_pool(rdev)) {
+		dma_addr_t dma_addr;
+		void *cookie;
+
+		cookie = dma_alloc_attrs(rdev, resource_size(&res), &dma_addr,
+					 GFP_KERNEL,
+					 DMA_ATTR_NO_KERNEL_MAPPING);
+		if (!cookie) {
+			dev_err(rdev, "failed to allocate reserved heap %pR\n",
+				&res);
+			return -ENOMEM;
+		}
+
+		if (dma_addr != res.start) {
+			dev_err(rdev,
+				"reserved heap allocated at %pad, expected %pa\n",
+				&dma_addr, &res.start);
+			dma_free_attrs(rdev, resource_size(&res), cookie,
+				       dma_addr, DMA_ATTR_NO_KERNEL_MAPPING);
+			return -ENOMEM;
+		}
+
+		cctx->remote_heap_cookie = cookie;
 	}

+	/*
+	 * Cache the region so its lifetime is tied to the rpmsg channel
+	 * instead of being controlled by userspace.  Both ADSP and SDSP
+	 * regions are cached for teardown.
+	 */
+	cctx->remote_heap_addr = res.start;
+	cctx->remote_heap_size = resource_size(&res);
+
 	if (!cctx->vmcount)
 		return 0;

 	src_perms = BIT(QCOM_SCM_VMID_HLOS);
-	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+	err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+				  cctx->remote_heap_size, &src_perms,
 				  cctx->vmperms, cctx->vmcount);
+	if (err)
+		return err;
+
+	cctx->remote_heap_assigned = true;
+	return 0;
 }

 static void fastrpc_notify_users(struct fastrpc_user *user)
@@ -2713,9 +2817,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		return -EINVAL;
 	}

-	if (devm_of_reserved_mem_device_init(rdev))
-		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
-
 	vmcount = of_property_read_variable_u32_array(rdev->of_node,
 				"qcom,vmids", &vmids[0], 0, FASTRPC_MAX_VMIDS);
 	if (vmcount < 0)
@@ -2727,6 +2828,13 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	if (!data)
 		return -ENOMEM;

+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+	spin_lock_init(&data->lock);
+
+	if (devm_of_reserved_mem_device_init(rdev))
+		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
+
 	if (vmcount) {
 		data->vmcount = vmcount;
 		for (i = 0; i < data->vmcount; i++) {
@@ -2748,10 +2856,7 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	kref_init(&data->refcount);
 	atomic_set(&data->ctx_seq, 0);

-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
-	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
@@ -2809,10 +2914,15 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
+	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
 	return err;
 }
@@ -2836,25 +2946,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

-	if (cctx->remote_heap_size && cctx->vmcount) {
-		u64 src_perms = 0;
-		int err, i;
-		struct qcom_scm_vmperm dst_perms;
-
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
-
-		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
-		dst_perms.perm = QCOM_SCM_PERM_RWX;
-
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
-		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
-	}
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
