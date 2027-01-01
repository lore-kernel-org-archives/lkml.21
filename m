Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762790;
	b=mWAk7W0mB3rYxLQN6lqRqVKRLdoeysdiOZLfkooZdUIAthn2S3dDd1G1M5Jot1SZ4Mal
	 ckBBPtrdOwQkvTdWz6fIxWdo1qs5yqhrmAenTtQzZP7ua3bEQR1xnDS+DfNgX7pQgV6nF
	 6ddC0MfFVz3UnHpUONljYYBTavBlwlOh5S+k12YFds+89fuHPcNmtPe71EbvGycLWSjmI
	 LjGU2r7jxTou2RxNgpZwiWvmobKfkN8QXChu1z/i+FOvqxBtAmsdjVQ/cpf1h1625+GDB
	 WX7agGdBNxsMWl/7xC+iMB8oRNN1YOgdCX4iuAC0KGODdhZFZq0ARyT1rJr8s8EltfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KikSCr1gGzMRNe2T+GI8imAYiJVOTDd9YlpAgbO1yk4=;
	b=mi2tFsqLpqNI+Z28rvdttDDeT+HvHJmkzjWkTycsItDUrk01GAPIhHzZQpCVQXbE7OTy
	 kAWjTPPzHAY5i0/PyLmjyiPPkiNvv3gbC4tpmH5wHGDqx/N0+ypUJt46+rm6epm5hUJO9
	 NIBsNbj9gaMWuli5oVVW0FbIUGTCFk4fLv4LHBDIoCkyTv9LOzEPc9gX9vIGITcs0FnJw
	 O7M9GO1LnTJm/9ucKHJsKCJtdPg9FJb5ASxM+p0N/yXXqW5xdzJOGqtkwxExrV4dQewwl
	 E3q4p5UkYENgecXRrBYO6qRCx9qU70/s+lEJIZ6BTDrodVSCWNFXVQta3DhUuvgsIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsBJJGoy;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF813606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF813606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsBJJGoy
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4548001f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762788; x=1799367588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KikSCr1gGzMRNe2T+GI8imAYiJVOTDd9YlpAgbO1yk4=;
        b=QsBJJGoyFFl2jj3QfAgtNVDi/Cq85/LmFfss2CpFnvRDlrIJsns54k8PS6pfh8TU1i
         uLqP4zaE6SJkkBWjEdzm6iYxyr2YBKAwq6zRqf0XQOD6J6A81a8hXQkOiYjSFFu2vabF
         PkpFGc2I3r1fXq6gV8yC/henwPYDvAQQHWgoMIKp0v2V/K2GMVNBjBW4+z9aD9ro7G3P
         bmpH9hfIEbEFeew1pQ7h5f/YyQCGtSyeB6uZhU5Ysm1zWu66CDo2dfzC5iQEBE4t28FY
         oW9VoLQrvUr7LAo4o1V7mYDjF9YAXaZHACtH3UmHCkcRcGKFiyMEltBo7eoIONIiLfqQ
         g2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762788; x=1799367588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KikSCr1gGzMRNe2T+GI8imAYiJVOTDd9YlpAgbO1yk4=;
        b=EVjet7x7757jvtllGCgF3HvjI5fY/Qb5GLl9jnmRIG5/GgDaQhIDAIpYc55pgsZlG/
         ssqaNTndMSNLK2pZC0r6V8Krdw9OHdWz5KS3cyXihaUL/wcw1ZLEamUWNH+B1PBtrXgO
         YlLQWnb61NrUn0wacltDv6vecNrXnIDHN8tVAQqfyMwmeC+T7KZ0HiFCOsIc6bZgKhh8
         Ta56YELy0o1pRzHap1gfylKUh5ZQecQwMo6h1zi/pncaVRND6Ek3gOtADdkc4xiejT5k
         VM/kpJE9AdMlc4J6f8w+YM9ryQPGCKv5te6JseCuASLHhn/GfPDXeN4HFl8cV0aVh1UM
         WB/w==
X-Forwarded-Encrypted: i=1; AL+hErFYgXH4DoqFHQoYL7YnEnxOQx5vujRhqQflNtqRwMQwueojWV4bmyO0dV3UnMnc4gLC0Ul9t4jtB3zbV+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL5IkuMqVatRy1nRz4Y9IR7NzdSD6TiYbZhIeLfPp9qOFJv6BC
	HZR4pr+FfGyL6jfAZOJpCmYRQ+uDBlUj3SZ8cpGAm9DJpGu2edveFiSROmBzJyQ1
X-Gm-Gg: AZFdTZdzZUfq896Uby2IZol1Jiibt8QBQ/8EGjwexBEuV41QSGV7r8XRWzWWFZcPEEs
	cQmP5UTX4e/0qalTZ/OwSqGRz64V1a63dz4W5I5JaIsoUH+svRbfznNZbZ1ACqnIbIQ3ahfbI+j
	maBe/U6p5SNzZ/Q+0KXHOBvHkijmK9pmIeK5v6FdX4TU4jtwencWPUDDNky0yW8W9FuCUwZVkns
	fZxCGIgnCv/RHnkD1JSFg1Ceuh0tcaar3RaXuvmUlxCQeH+FeMITft36mBcIAN/vFNpCTDGCXHs
	7G9cPRcT1GWKYaBPVz9ZMp4foHN2eKBhwbNAB+uD3F0cExRW1xzE3YRMGi2v8BiXLnHg1UOU5jC
	kOJNBoI/qyRSuihAgi1guqACxc/78Peorcx1e1z/y7RMzFFr1NM4lw2xtOVgV9fV+ykx87SL0yq
	PhZnmKG3AaLXycmyFaS5aE498oRMbTaDQtyMXLdsCCQ9BiOIbJA+ZzEzm1PSB/QMahdz6UI6p4U
	R9/4vwjKBHLx+TI30f9mQKVnsvu4g2AT/L3W+b0cDi8HzJgnvjvS3LFgMcqUifSybkFy2n/aO2E
	AqCJh3thWT6RuoxrSDR2iyIZ369o7kzHCqbXrFowltrxAtzexIvwOkrEcQ==
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr24143648f8f.8.1798762788142;
        Thu, 31 Dec 2026 16:19:48 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:47 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:39 +0300
Subject: [PATCH 2/2] drm/imagination: Require the free list address to be
 the start of its mapping
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-pvr-free-list-grow-v1-2-847827ac9784@gmail.com>
References: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
In-Reply-To: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=3569;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=mLc/GZh1hN18LllLm3axLwdF07FdVs+I6bAj5jp9tEs=;
 b=5fWwclgv1J4VtMaR90x2C7wQ4jRThhkqq1rpxJRa51cjOp0ksxSVL9gbbOtXl0g0xBuwYZ30C
 iUZwcFRFo53BmsxEkp109xG85ODXot8SGWRdyvlu87G2xSqB6RncABy
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

pvr_vm_find_gem_object() is documented to take the device address at the
start of the object's mapping, but it returns whichever mapping contains
the address, together with the size of the whole mapping.
free_list_create_kernel_structure() then checks max_pages against that
size, while the firmware is given free_list_gpu_addr itself as the base
of the free list. With an address in the middle of a mapping, the
firmware's view of the free list extends past the end of the mapping,
into whatever userspace has mapped next to it, possibly a buffer it can
write from the CPU. The physical page addresses the PM hardware works
with would then come from userspace, which is what requiring
DRM_PVR_BO_PM_FW_PROTECT is meant to prevent.

The kernel also writes the page addresses from the start of the object
(pvr_gem_object_vmap()), so a mapping that starts at a non-zero offset in
the object leaves the firmware reading entries the kernel never wrote.

Make pvr_vm_find_gem_object() match its documentation and only return
the object when the address is the start of a mapping, and require the
free list mapping to start at offset 0 in the object.

Mesa allocates the free list as its own buffer object, mapped from offset
0 at the start of its VMA (pvr_free_list_create() and pvr_bo_alloc()), so
it isn't affected.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 9 ++++++++-
 drivers/gpu/drm/imagination/pvr_vm.c        | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 286b91cd14..535f75a96e 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -53,6 +53,7 @@ free_list_create_kernel_structure(struct pvr_file *pvr_file,
 {
 	struct pvr_gem_object *free_list_obj;
 	struct pvr_vm_context *vm_ctx;
+	u64 free_list_offset;
 	u64 free_list_size;
 	int err;
 
@@ -74,14 +75,20 @@ free_list_create_kernel_structure(struct pvr_file *pvr_file,
 		return -EINVAL;
 
 	free_list_obj = pvr_vm_find_gem_object(vm_ctx, args->free_list_gpu_addr,
-					       NULL, &free_list_size);
+					       &free_list_offset, &free_list_size);
 	if (!free_list_obj) {
 		err = -EINVAL;
 		goto err_put_vm_context;
 	}
 
+	/*
+	 * The pages are written from the start of the object, and the
+	 * firmware reads them from free_list_gpu_addr, so the mapping has to
+	 * start at the beginning of the object.
+	 */
 	if ((free_list_obj->flags & DRM_PVR_BO_ALLOW_CPU_USERSPACE_ACCESS) ||
 	    !(free_list_obj->flags & DRM_PVR_BO_PM_FW_PROTECT) ||
+	    free_list_offset ||
 	    free_list_size < (args->max_num_pages * FREE_LIST_ENTRY_SIZE)) {
 		err = -EINVAL;
 		goto err_put_free_list_obj;
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b9701466c..ae5c6a27ef 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -1166,7 +1166,7 @@ pvr_vm_find_gem_object(struct pvr_vm_context *vm_ctx, u64 device_addr,
 	mutex_lock(&vm_ctx->lock);
 
 	va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr, device_addr, 1);
-	if (!va)
+	if (!va || va->va.addr != device_addr)
 		goto err_unlock;
 
 	pvr_obj = gem_to_pvr_gem(va->gem.obj);

-- 
2.98.0

