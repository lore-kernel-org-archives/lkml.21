Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848233;
	b=W53+ukgxVJd0tpGL1y3Kimmy1eiDPxVE3DZfCxcZz5GTfRZugNo3LAyPB8AuOTOhBVL5
	 rIrTAZV4/fjC2nEC+DrRh+kqi+dIClMoQckmTSV8Nag2oHlmWTZ9A9cbleXxW4Un4QnT6
	 ZEYxHXYYTA68PN27oXWSHLdkQ0n3ctqrAVSNqfyYksBWWw0XgI69aW1t/aUI6F69Eojiw
	 yroYsXxjMkLQ57aizQ0euEHgaiVsAxBxHAx7lW9nJTNmS2dC/gw2Dd3BEhfy8tE4txwvW
	 qFVZ5qoudWNGuQ3lo5oVbBQ8Jyyb3II1INKh9aHIHejc16ggvwrsWp13KXo1nYBZc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MzZmZxmwYn8otTDcvscb5i1gWWMIM2tXZmgAL2o7IFk=;
	b=M/JOJncP5NQhsxj5N3qmILStHdI/Lo39BwmkFLNYadQOwKsueSZq4tUPvy3/jkee5Jeo
	 V1F4l0kv//7zxFWHNgjc2TdG2yxkyFqacmQs11L7vvH1M+fsAoSwqsTNniJd16kfUZuTK
	 OmOwhwG8Za0LQ7n7PFAkWN9eXQhMxo4pDqox1UDlPkRPOmyJcYpUaSn/M7uA3oo616usy
	 vX3jA+OAqdj3jZ4rejWqxFYLFlCjxNUG1I/GNxmC/P11c1J8VJrLqSo7gbEY2+TgYX2u6
	 /Ztpl+3qHgVEq4Si9kCTdL+d7+GMU+tGRzm/9eW0YsBSrhuYMa900gk5oEoTHzF6Rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfNbonWP;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868A5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfNbonWP
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f09190e85fso2986905ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848233; x=1798453033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzZmZxmwYn8otTDcvscb5i1gWWMIM2tXZmgAL2o7IFk=;
        b=vfNbonWPE7d0hMwkFPjwHUD6XXMtsSQ9UEEismDgrO2asW9fUMPY72rCtAtCNJJ4Co
         dkCd00cweE0l+e9S3ZJWjHPw7NTYWnwmz6q6TK95Zko2AuuU+l54fiasfpvLo/6P0kWY
         lpmBE5wPtlgUpcS7UGLRjLPF3Y/Ag5TJzsO2CkYpVWPlLdTBmmDgJhVGM0Hb6F2t+0ti
         goljYJEtq7Zx04EmNTgAMQeShxHxLB4wspj7FqQXCluhKX80Y8BfH0OI05t+Mo9mUPRp
         Mjf9aAS7yBZeNIsGyqzR2CXPmJu8seZlhFBhEG92wYxRln9Y6/T9wv1IpgAVKSMR9yRQ
         giWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848233; x=1798453033;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzZmZxmwYn8otTDcvscb5i1gWWMIM2tXZmgAL2o7IFk=;
        b=Esa9hXg/y8sDOR6iCsR3BoFOoSMRimbFKFpT1dNfqKrqrHUJW9ouXit9pYIDc1UmTZ
         NOdy/iy7o3F/tBxxe+lr3VJjEd974GvRDoMGnmL//g52vgnbA6zSkzdPhF+yR5x33n/g
         H+I5GLDMwNdiKylY2NgiVHFrSBzJT0+zpLKZJnFvdcFyvKsbsmTdlV0RPmMGCezTDRyf
         XdXhEL7FNxl/7el+15Guevv5Ksf0Wyvvjt1m4NoYo7ERbX7TWYkjyWpUdZHrK4PHksTN
         bp1rwz/L4u+w0GdQrIZwA2/qSrkTSP7VjiPCL8qN5ihAPLZYNMykzKMqaTpjekYmDyFr
         pmBA==
X-Forwarded-Encrypted: i=1; AL+hErHyXxM/d3NA3uBHLtU648VX8gKwzhp6CLxkojMV+W3TMMfrfQ8B7CEcjyH3oN+sAnahOXaup843CyZUbVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk/vEoGcVVDqevaGKFs99RVYiHLk5gTK6HUyu/g4WtaKyoaiWA
	LoKHmdfd4gYuzUMAjDN1IefgQ158LkFFKyljP7nsUy8nI5beI3jXCNcF
X-Gm-Gg: AZFdTZelxB9Cxop5QSAIIPQ5re+04BQyeMiLH85Q3Iy6Yuwd+WamEJU+2apeZnGi8o2
	gUvhKXJbe/6pd5rTJYc5smxEFdWVYH9DOdQ6lKnBWop4zMXdEoOZN4KuRkZHDpZTyyR3QvPpAXa
	lL/DjrQoQeH4vNbIzkJhIk8uva2lDvyyEMO4rzI1r3HDxqMAT7VFUwECldbkCtWL5Mb5TKq6KIP
	RgCuoN1WdeR0k+nt40kUO4DxbY7GGLtVJBOarIwXAmp3qzlQTMrLoymdLc58fchipO7HG5fvwMx
	RFd2QCJ0cRML6tioA7jpYFCvfX6A78JW6OBOz2xuIgn+xjSXORxlhVvavdZxp+5JUoa0o0vVkbb
	AxA2e3ybvdvg+qAscdja/evGqxHeDadNxhX+KKaskHDEwx5gHu0LQwWKqYBOJP6L5hGrA53vtbz
	0kTeCkjsXSIRYS47Q+aRjsxIlpXGZLJGLSYFeKFDEiP3xgRz7zBHgp/JTNcwprvYhvWIWRNgt7r
	YPit8fStkEDCY2GGlS9psNmk/fsieRe2SrQYTElAeyqXcWcyIoKEOHQDM6J1T+leKGx9b+Zbqaq
	cPtlpa+JUsImfdSPWpna0A/JIwNw2c5XlSb3OzM2806aHg==
X-Received: by 2002:a17:903:2b0f:b0:2f5:342:c5f6 with SMTP id d9443c01a7336-2f58cb4608emr93883945ad.1.1797848232756;
        Mon, 21 Dec 2026 02:17:12 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm42049715ad.25.2026.12.21.02.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:12 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/lima: disallow sharing heap buffers across VMs
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101642.2175315-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heap buffers are intended to be used by a single VM and task stream,
and lima already rejects pinning, vmapping and mmapping them. However,
they can still be shared with another VM through PRIME export (including
importing it back into lima on the same device, which bypasses .pin())
or legacy GEM flink/open. When a shared heap buffer grows, another VM
can hit a scatterlist use-after-free in bo->base.sgt or a NULL pointer
dereference on vm->bts[pbe].cpu.

Reject exporting heap buffers in .export and reject adding a heap buffer
to a second VM in lima_vm_bo_add() while keeping same-VM refcount
increments working.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3:
- Instead of serializing cross-VM heap expansion with bo->lock, disallow
  sharing heap buffers across VMs via PRIME export or GEM flink/open, as
  heap buffers are only intended for a single VM/task stream (Qiang Yu).
  This also closes the cross-VM vm->bts[pbe].cpu NULL dereference noted
  in v2.
- Link to v2: https://lore.kernel.org/dri-devel/20261220105010.1509884-1-wirsbf@gmail.com/

v2:
- Resend after v1 was not received by the maintainer.
- Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked(),
  since it has a single caller and asserts bo->lock via lockdep.

 drivers/gpu/drm/lima/lima_gem.c | 13 +++++++++++++
 drivers/gpu/drm/lima/lima_vm.c  |  5 +++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..2a245adb4 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -9,6 +9,7 @@
 #include <linux/dma-mapping.h>
 
 #include <drm/drm_file.h>
+#include <drm/drm_prime.h>
 #include <drm/drm_syncobj.h>
 #include <drm/drm_timeout.h>
 
@@ -178,6 +179,17 @@ static void lima_gem_object_close(struct drm_gem_object *obj, struct drm_file *f
 	lima_vm_bo_del(vm, bo);
 }
 
+static struct dma_buf *lima_gem_prime_export(struct drm_gem_object *obj,
+					     int flags)
+{
+	struct lima_bo *bo = to_lima_bo(obj);
+
+	if (bo->heap_size)
+		return ERR_PTR(-EINVAL);
+
+	return drm_gem_prime_export(obj, flags);
+}
+
 static int lima_gem_pin(struct drm_gem_object *obj)
 {
 	struct lima_bo *bo = to_lima_bo(obj);
@@ -213,6 +225,7 @@ static const struct drm_gem_object_funcs lima_gem_funcs = {
 	.open = lima_gem_object_open,
 	.close = lima_gem_object_close,
 	.print_info = drm_gem_shmem_object_print_info,
+	.export = lima_gem_prime_export,
 	.pin = lima_gem_pin,
 	.unpin = drm_gem_shmem_object_unpin,
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..3ec9135ba 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create)
 		return -ENOENT;
 	}
 
+	if (bo->heap_size && !list_empty(&bo->va)) {
+		err = -EINVAL;
+		goto err_out0;
+	}
+
 	bo_va = kzalloc_obj(*bo_va);
 	if (!bo_va) {
 		err = -ENOMEM;

base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
