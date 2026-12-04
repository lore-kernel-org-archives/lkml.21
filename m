Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406031;
	b=pX8e6QcMLnVqaxfUBDVT11Ofc8i5s+R0mQvFR+hiCNS9+gZStitjctxyn71biLGqZDfI
	 5zptUrqawrXMHT1P55H9MummPhp7/ZR47TcNhVMGDm2ub4L+pd40x8LH9WwF7jheSurMc
	 noYtWPhO4Yj72FFfYRF6ojRTHED1YjN8sV6iPcbGvDyI02VPKf9ya9vHWAk0uj+SkNXBn
	 AJYWp3qqTVsaH97g98ynN0UbAzaW3VXC+WMzUsvoeme6/fWV07vuAQ0UOtNgS5ImDy1/V
	 Ear+sTv7QqZ6P5/UGx4grAN/pLVZEyRrf5cvQ3iRkCctwhVC9U7wFMwL9UIjprnTLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
	b=XFyiBFHucF4N3V9Tsgfc/oddLc8AD1iE0TlxwZukV8vv7t/zzodwNgIxJ8HToBFGifDJ
	 HbaHlG2bHRUnn5UbnKo+VzqMuz3HlIKCwbDnaTQD4NxCwQx+rW+gGdc76nU8QSHK4ck8W
	 9IW9WKswJkjFWWVv2yT4NEXeasCVg6KafU32O8Sai5GrPnplBq1AJ7PC5e6uGRti6AMan
	 nL09ByLiFV5VBxxSmIPnS1c5BXQGfqkv5eWY8WYuEjRNBRlElm7/51bPpfQ+CTaCTswM8
	 1EMgYeTIg66t2ZaXWdk6xN8wiav2h/TQbNKxfKt08/TPyGRN+rwKVuhRi3coeHZOo0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lymBnVwB;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E31606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E31606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lymBnVwB
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so555504b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406030; x=1797010830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=lymBnVwBVEw39wHlCIlmGjhvRF4etZReE9ixOwzvbSa6ZgwlTR064J9DuR0OYUYcjc
         LXJPH7p9dtnmXUsMGe/enzGCncq7zMtRJl4rK8I0sIGNFHtPWPdIrYWAPvK1IaRw9fco
         qTi2BEKc6lLB0RZRTe237P9PQeMgN6+9IgIl4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406030; x=1797010830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=v+x3acpARYMfy9+4E+7/IXl3pJHiqVy6rPYH2eaAKxhaaXHU3VuAs3dyjxyZ1FuKZg
         CLKHUqWFmKk9Sr8QtWxE6LOUNyNKDsSa1Ry643bEKIxSfO5XZmaY4Z1NQKIw+LUjhWjh
         TE7/EqyvEP6aAr/VwxT885Zzig9TyKarByDOuTUdo0TK25e3FJG190TEcmEr4BBKpWfj
         K1DDJxedcL06Nzme9odktkojNjpNsb+7TU65jiRu6I0QsebOIgDhznsDeXYIXwAVxA+8
         /rnBVaJu+N13/KYfWCrunEFdmpibPlQsjDERq4RtN2UCgDAyTG+PbWkz/DAovl6hdfLF
         4xwQ==
X-Forwarded-Encrypted: i=1; AL+hErGIVeK2wp/C0RRIGX8B3eyid8HrxFbSUxBMrulJMbHuiyT6YvIdWcwWV6t7OQdJukuu/AXT7drmdUgCuKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cc13MyHxZZgl4ZJcEICn561bCTnKnh/XvCXlqpB+C80g6td9j
	i9SnsnnNGglsyPIS1qLXjbauXWn1ehVABMYeNlomxRk7Zp5Qa7wnubnDgg3bb12/KGM=
X-Gm-Gg: AZFdTZfy53iU0Hf2GRDN0fe+mjUGkrQEc4f1LzYIoJHThorrzKduZiNbD9oF0QbbFGI
	JPwGcL6Fv9FRQOz8f2zHcHcnQgd8ThJk8cl2tXK+Q7ULRpmXCpM2zWWkzZQI3/lM2R5y+8NxHEp
	cTSnjEtuOl47MiZXSPNo28UssBsoxU0ZuTZ7bDAdfsOEGQrbidLTduRM2+DC53Ps8zeiZyYP6Fh
	vm33myDqUIkGnm3p1rRZ3NMbvtWRpfzXVB04063yjeApWrPUDKRblMoURM9sWK0yXXbf8rNIZWA
	mLTssLIuvuSWpCbKQQ1F6IAPW2zX/71kz/W/Mv+lwmZiHGXa9cfTdfFbuBx3O3XuErwzasGYmVl
	FEsblA5wC7Y4Qqw6axHutw8hEaOHl/7+sb7z1NpPzFO1D/VCbA2NVf18t8aIt3MHDyXR74pqt8z
	/hk0u7W5Bu/pYUpop5UuTmKTRC444Rh1Tre548ZGXeaGsvlrNCa2j5JhRM6gVZFM0tSfyI9ZXOr
	E4pXCpq6gsyYBmVvA3KqAOxVE96ZrmmNQbAGoqdLfVz7igQIyuy7WfDhHc/zqnVeyAdAlbFIk4/
	QW317KSrM+iTD7R6RwCudjCvfgRu0MKfwClH+vdu5/Lf95jIe6HEKtSjiSUkQ71imvHF7DcE536
	6ubBhFIM3yZVj
X-Received: by 2002:a05:6a00:2d0b:b0:893:1336:4816 with SMTP id d2e1a72fcca58-8de2ebaf3d3mr2884908b3a.57.1796406030068;
        Fri, 04 Dec 2026 09:40:30 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:29 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
Date: Sat,  5 Dec 2026 02:40:07 +0900
Message-ID: <20261204174009.274509-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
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

iommu_map_sgtable() returns ssize_t, not int. Storing its return value
in int ret truncates any mapping of 2 GiB or larger (reachable via the
__u32 args->size) to a negative value. The error path then removes the
drm_mm node without calling iommu_unmap(), leaking the IOMMU mapping and
causing subsequent allocations at the same IOVA to fail.

In addition, if iommu_map_sgtable() ever returns a short mapping, the
error path fails to unmap the already mapped range, and the drm_mm node
was sized from the unaligned args->size rather than gem_obj->size.

Store the return value of iommu_map_sgtable() in ssize_t, size the
drm_mm node from gem_obj->size, propagate negative errors directly, and
unmap partial mappings before returning -ENOMEM.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e0f1..c50b685bf6df 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -77,7 +78,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = gem_obj->size;
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -94,19 +95,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0) {
+		drm_err(dev, "failed to map buffer: err=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		ret = mapped;
+		goto err_remove_node;
+	}
+	if ((size_t)mapped < gem_obj->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		if (mapped)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
 		ret = -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.53.0

