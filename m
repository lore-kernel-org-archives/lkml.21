Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409154;
	b=fj+4+EwB7fwFs6Jb9/xiU2swHJRC+Yns3E9aCXNWQa82M0SgyTKSbyZkc5ppiEgeJPjL
	 KMz4Q+VL5qvxKMXoWIfTinpd2Gug3PMARzxlgsl+BLT6guJoj8rDyZ7raWjqoWZ45XbJm
	 m7CImvVV3zZ17+l9kFhSlBmvMxiUfhjdGieJRivezTEPllBmLSvsWIMAeGAAHWplRQ46t
	 JofStERD68DHV4Kpbi6tadewpjhwdrlpeBPguJ6MFCOsUJFyp2O3UppxP94lrC0vVbAL5
	 BxqgfjJv5xTdIVDGn1DhZ4x32CvN798ZWHZ3V0D1YFr0k8IfQa+AX3KQtWRjYUEquxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
	b=OTub0eBROutl7c3ucEJFeCwWjNKPYZq6ISkXwCI/TbLmCxtZm5sMF9uMoyJ237m1NPbn
	 6iTMdvDrVML7CO6fz+FRDkSdxN+mr0C7tZE0AEvnTCl261qVRaPJdC4MBsxX9Qg2/Qp8Z
	 YoMA2O1JLTb6y4ww1ap6D9WAFeKwA99PWqyCO2kQo9nWtBX8F3/wf3piyiy6hud4l0Cdk
	 daDSy62jZZj7hchENNbdEcm8/01PLv6eljAYgtiIeJ0Q1wKxCEdyGZUU5rAcZvXBIDYJx
	 6EL5dFKvyzMiZixTeVwvdie5dl7xFkgmnlEksfXeCFaByIq6/zqH1dvHhIyWHQPHiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUMEysLQ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ED3606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30ED3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUMEysLQ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413f6dda6so129300a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409153; x=1798013953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
        b=fUMEysLQMVuodUTusSro8lUoH+GI/slmewQUIWQAKIHe+684cNBgJfv++bt9bjkBS+
         K66WwSnPPpdnWaBhQdafgayuSYsuLCbw+qMoXYBvDwh0F2p0n7Zs2rEwY3p4+zkk5Oae
         ltHwGwRnbTBKzxg1NdpzwBwWzwHDIsmxBaGuIqfwhf8RizhqAzdNoozxLh/2LXObw3bz
         29SJ6+lYMLZ5gF3toB5FY/lb8FzoCG6paApxv8SixA31ERoRkoqDLJ66VsJhf43aeHRl
         l7y9hbzA/P3YOOIOAlnZUpPJN3etm4OOiPXfhhuYPsIW8PapIfLLkWyVSMOLcwdTSkfu
         SRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409153; x=1798013953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
        b=vwVzVK+ObAIwvbnxZp3eZ3Clym5Wl0yR6zv6fbzkQiJAIoEU/Z1dBKW6NkHcOddWCX
         LpOQR5IYGa0OzC3nMfduY9TdGXNxS6/EfLYeW9wVcqsO79BU9sTtzYqDc10a5moaFQ1u
         3aWXvJMPnpKCD7gAcjK1Q/ypzwEVtWa2EOmef4tqtLTInZ6ChzOArWDa0L5FCBO8sxmn
         EtmxSsilUrlmuO+KKeCU+K9K3LQ2O16dg7hrd4i8llYrvOqbmpfcWhuJ03KkU9UY15B/
         cjIMpgthBaq10dxsV7wZKg+pf6O5iUtYF/WOLQOuQpoRSLRik1uyjUOp0HTifDcpEstY
         JFlg==
X-Forwarded-Encrypted: i=1; AL+hErHJPGKf3q3ggXiHMOUl0QisH1nT14P5lcPWaF7vbl1pRBhUV/deeKQxcY0YE2PLW9zikAvGFkK5PAYQIFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3jj8RpRtaqqYcG2m62z+7/sPKSYcgBXn9p6r4ZJjcDepgC7+L
	ALMcnla2RfkkzDYvRB5W+jMFZ6MjzQ5ZnZpGEqGPnxVRXDIm917jKAmuggNk1rOA
X-Gm-Gg: AZFdTZf/nnX+ymQOpMuWaQW9Acnybg46bTb8c3DAQqQwW0OwVXKSKjH4jTQ8HhflCNz
	mlNZH69Z4T1wrChUkgZ8OLhmzdUbZOfLLt6o1jj2zCLmEFKJsn47Bn+oxFZTfu9O4KCrzs/A4bH
	CIG4WMJIg4FnFO8Cu/8vcmH+/ZmYdRZ29MVOxCh+PHw2CVdgmjwYebnihYDQkdUw3qc6vnVwd59
	i9acxGyGKopSw1wieoxmP25fTSi1XztuIjnDWrgfuHrx7C7Cdg6Xd9rx969HwZjueGmahKXvVmA
	3eUJtHUV0RbEDEUwlySOciVRylHqPCTmThA+0E7HzICo5LnwXGCA5mCetXHcC4YL9CXFiPN9DAG
	cCet4iIDJxbyOYPlB/OuwtGV9oa7O8R7BzLMe5oSW/hG9ihujQQsGTu0p/rJMc10OQGmDapC9UA
	cg+oB2/NN33r22gqPM+NJmy5rVN9Ckhjd4b/e4my5Tx9UHUBk+O0mukn3SVK3ri95U8+P0tB/v8
	IJ4xdR/f8lYT+uQzeybQtBh5bKFSMu+LFc64W8fo6vDLhRp+RSNQ/4hWxVsjaqs8ewAaHnDo8Bk
	zK3jqzpqi3MkDt+W3TfaG2Wk7U3YP0eoF7Bs6UqTeWumQoM=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3346531a91.4.1797409153382;
        Wed, 16 Dec 2026 00:19:13 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm8610401a91.11.2026.12.16.00.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:19:13 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value handling
Date: Wed, 16 Dec 2026 16:19:08 +0800
Message-ID: <20261216081908.2909797-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

iommu_map_sgtable() returns ssize_t, whereas rocket_ioctl_create_bo()
stores the return value in an int. On 64-bit platforms, mapping a BO
with PAGE_ALIGN(args->size) >= 2 GiB causes a successful return value
to wrap to a negative int (or to 0 at 4 GiB).

The error check then treats the mapping as failed and frees the shmem
backing pages without calling iommu_unmap(), leaving stale IOMMU
mappings pointing to freed pages.

Store the return value in ssize_t mapped, preserve negative error
codes, and call iommu_unmap() on a short mapping before tearing down
the BO.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..2e3a305 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,19 +95,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
-		ret = -ENOMEM;
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0 || (size_t)mapped < args->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%u\n",
+			mapped, args->size);
+		if (mapped > 0)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
+		ret = mapped < 0 ? mapped : -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.56.1

