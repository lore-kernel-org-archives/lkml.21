Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312002;
	b=K2nHQ+PpQxN4Zv7f179OjI30DaXqewlCGoX2nRjfXliXowXgOOTKSCOEoIFt0Br2G06+
	 dBU17mNsHID2Zqnk6HfDWszVjuhRMQLW46rbBi8tOJb7eBNFummu0Ks3rsBMfVFp1vF3h
	 V5qBYb/t2K4Ci/I3FfYikaXruNDuGcgqlidVNXx/IhsrbU/r4/CqK/TsKHbhWsjF/1TMm
	 ltt+4wOViK1pRfeplP9AABZrN1kg6Egd8Kj8Aa2BMZxrtd5Y3Uk45QVzDZQQN/+Js9NRn
	 VE18CWuP0a5FF95FDY+2LsFDk+yxg5Lrb5ZtxvMrLfx2e7TYIPYCdW/wCT8+DIgFqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
	b=Xwnw7WtsCMqJJgUPuBQ5InMaJJPwfhhb5yhrCvMJ5Ogv9IlHiIDGEn1SPQtdFYQURtIs
	 4OkGZt6cBPB8JnE+tf+2c0aQaIdStIfuW1aCR1m0usDF9v8KEbvRMk0HioG9c+vIvYdwG
	 mW7iDzm9OI/ovh+2azZrUCNN4Ea1p6RDeai/31HI8LjxqgZfx+P5lWqwrTi6TcAUC6thC
	 Y2q192hj1unFYYfSISvbhpxMHRs3jgeThU/cOJhPOlvZP16C9LaRN/LD8OASbYPvXbt0j
	 I+v0ZEuYdp//UxdUZhRS5jkViEQkYMG3WRiLHejiHI2azvjAOBJ+7J6AmUYFTj8yl3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP1ItAFC;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819BF606A323
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819BF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP1ItAFC
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso3277943eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312002; x=1798916802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
        b=FP1ItAFCuGLIKbeLmScIsW6X0F8gcuzAI4rtE0O+U8mkZ1OTVASlZ+xVu5QS3cAGK6
         46qWzmfaTlQWjqzBlRNjvchbxJvFv16wVic2UtvT4t8CxAZbXJLtuw/FPDi3P3/e9jEi
         bZuZPJz/+KyEJ8ROVDp8fADFYBU2ktON/j/aod++vv7WaBBbwxRctIk6yvE3qqRMKpYk
         17pSVBRbvJUf8noxzQ0+shXrq/fASLBoQVkNMzbIKCC4gJVfmUMMlRE/fiwfVBbzaJYA
         lYpikNDj28QlZIvsYrvjKXAaVX02tQG0EOxIXjCkUDwBVaKPKyeo8dcJEVluUdCfePSx
         XH+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312002; x=1798916802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
        b=A/rOvz/QRgf1OJmsNusy0QsBIHCdvsQJZgn/4aeah3Dek3Xjoy/TFOe/naBpa8stzK
         TL+Dg9V/De8twd5maYVjZC4Jpgk7hca2ZYrM9mQOZUipJf0xxbfu+aeujfkAnzxJVF67
         U19gB+khTSaa6+5kyM0kduOjkw5x0uvQSsRv116MLoG3mDlfUFfLGal1TkQiJ1MZcYO1
         l+Qn1tUAsD7DBeB/siFphXTqtyX9/KQdWyQDvuydb2yKfuyaLMpfkcnrQO8Ld5bc7EUv
         fx9aHlwIJa8RecEYmTf13nP2p0boIJGIHVzqeNckEy1ianz0sLBXEsKsZaV9EqllWt/r
         A5iw==
X-Forwarded-Encrypted: i=1; AL+hErEPOOEX7yOeYGRaRNbIuzy02jW2ugVQvIH1IlLne4wpBvPqhd9Fx57D6R78Kkil5FP5LRM67DjZb4HfvDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Z0i/aQjA28EkFwR6dpOndujjtgSfePjL3MxZy+nE+DajoyG7
	2fd7EN4Xkgw5O+RYYZU4umjsnYj/2IgT8KayChViMceCEFmdbPVyyMes
X-Gm-Gg: AZFdTZdFjoMCsdpfaQwzpHBe8M4gbvLF5UYH88R1s2hOQukVSaQQnvgNlosO7QPc7Lj
	3vIOcprf68JIjROnceD2PWrEqIu0ITL5LhJhBBAKlLVsnfjTkE/TohE1YTsPsINbyaqAWeSDssc
	zFx+HaFYQtqtRzWepoj5BYPwdkSEftQ4gXEq7Q9OFzWAMCM35A2vzarNfbFDHQL2kle4Tdj1w6y
	0cChNdDa3a/mhg2w4Ntvo22IfXvJLkxuhhft0HFaFn4SlpJN9bLr/78OhwAwa4Y3WUIsnDQ26Qd
	jwtOPGDIsE0XDoUScdOvD+jpm1q1WGt93qbsrqlvida2C94A/rVlu2PRy3RUu7d5SEqccQ3X/0j
	oW81vprOtg5DRA9EIzSpcdhHC6vrE+dJRjHsr/4f283biDBSorLDudc4XRwPL8YoS9q2BVZXfWZ
	NDkZ0EsrQIvZS0QDKSdnwYchkw0aHspQw3f7jN4thlfY7GIHon1+vzR24NtUe2Dj2RrPYlA5m+7
	IMlM5+BAxiiDDH+3ANurDcn+xqmTO2RhY8NFYUmmv3BFo5G5bjQupBRPv2QAbThGFLxZC6htfFJ
	bapdABPvIjrCAiDXETwBCWcl1zvmqEp8Vx5LXcTqz/LaLn5HMnuD3KNv6j+QeE+NjE3u
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr22585165eec.8.1798312001615;
        Sat, 26 Dec 2026 11:06:41 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:41 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:38 +0900
Subject: [PATCH v2 3/7] drm/imagination: Stop locking reservations around
 map and unmap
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-3-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

The GPUVA lists are now protected by gpuva.lock instead of the
reservations, so map and unmap no longer need to lock the reservations.
Nothing else on that path relies on them.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 ------------------------------------
 1 file changed, 46 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 276f39e2681a..9cac9a99a895 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -692,16 +691,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 	}
 }
 
-static int
-pvr_vm_lock_extra(struct drm_gpuvm_exec *vm_exec)
-{
-	struct pvr_vm_bind_op *bind_op = vm_exec->extra.priv;
-	struct pvr_gem_object *pvr_obj = bind_op->pvr_obj;
-
-	/* Acquire lock on the GEM object being mapped/unmapped. */
-	return drm_exec_lock_obj(&vm_exec->exec, gem_from_pvr_gem(pvr_obj));
-}
-
 /**
  * pvr_vm_map() - Map a section of physical memory into a section of
  * device-virtual memory.
@@ -729,15 +718,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
 					  pvr_obj_offset, device_addr,
@@ -749,17 +729,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +763,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 			u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
 					    device_addr, size);
@@ -809,17 +771,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
 
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

