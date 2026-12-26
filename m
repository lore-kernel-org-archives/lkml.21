Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312016;
	b=WWsB/es3lIdyFrA7DDrSVz4opc9kvtrC26OcWC5wHtMSLFRpld7UeMwypXmGQHymz6Np
	 30ja0A8UeVyMT6pFnaBLh0TEqMt+oOyeUcVoGmMu9YMa0128Y9musQ1Bu1K3Mxsux1dVC
	 xUuviW8rRMJeMkOtRuuq0hff7f7ASrN8RzElcsgFnwbJlxR56dYGgs6QSH/A0VaGM7MtX
	 VXfH/d/zi9z9a7imlcl1z4oKwoPJxQVQWU+BNlE0KWApr89W/UES0lPAgNBL0Cx2Vov02
	 ZHDspYsDI7QALFWWrbDjsEBwSmXW3N2h4dFtIJFAJLM+S0sbj+zorze39Z3iSIQSnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
	b=septmuBXAlPh5TYMkH5eywfVjp73ZBT5daOw/SMZ+YA4O23j7yOYaxBUp5FhreOu3+29
	 OMBk8iVnpI7dz+6e6WBu19oUKoKkeUoLh+Vwn2xWoteICWtZWUCIfNpJ8Oig/iH/373zp
	 mmFBqF2Qtp4RJ/k7s2fnYN1q4GUCmYQzU8hmkUzAF123iTxN4DxgB1S+d7FzBsOXX4xb6
	 x6Cu2t/YD0lVqwTNOcLO2JOt8eRW958Fa0usWZTWbbl/7QzORX2DTQBD2+PpjcLwr9RgQ
	 MT0ROYWab4kMonWO7yYMrc4Q7jCUmLiF4If23AtvYsiiaglaEoCqjb53+nTDqeCxqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txy9szSz;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC297606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC297606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txy9szSz
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so4023275c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312015; x=1798916815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
        b=txy9szSzHt4tVnopO1n3CIUE15z4cNGacPyWoTqZ+/QXACmA/JqZO3uLER2p4uDgEY
         WdBd1kfQm/3GiVXmDOg2rdqQHI1+AmrVpyLw/BFCdaC0QkFaQfWQtn2l/oRkgOau3Dry
         SCyxh08JToYAHjjxRvEwVXJ2Ts6VDja6TGKgYyCg+ZjglVUouVZcIfs75/jHVuKCC9nR
         9aeH6qQ32EXwFkIYdgIpa68KpXNRF4hAeAhzdXlhwBwvSdG5D+9v2FqR4THJq3blTHjO
         eKVg+TnIE154JQRdTwwUXXq8IJbiy0GG+QqNspuJlj6yl6JW9hajcGDMRpNAGtz0nsJm
         PEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312015; x=1798916815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
        b=EAweoZ/0FlPwI62hO3wUVm7FZgGyTqCDzLKpcw56aKhTCK7NJkjvL0Uqx5HMDlXHUc
         nDnKfWorVLeQS3xGihKpeY1gzZMH0NOUaBHCC1QztehxYrT0x+nxu2MOzsqUAAOs/2BE
         WJQ0gu25A1D1xkTD8/22dstoLELPv96HtUbjmzWnewAm68w2gotNnqIsuiWi5f7i24MM
         UwHbUIC11VHvMifaR73BrkB+UP/7dvrg8rTm9zTQD5UDApbNb1+0LhvVPPzhIHmSprtO
         YsucoNAQ9OriB5Vj+0FtDPi/jk4QsU1j3AdpfpFdccylpkRJWTO8DDNoAm3ge1VCd+1Y
         JeHQ==
X-Forwarded-Encrypted: i=1; AL+hErE1/pzFB4RQT1JG0GN/vMIwzsAJ1AHqQf56Y4Xiwv2wJigptZsoBh8Bf7oxfGvefjg/y2OwA6wExrFZXtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMBeviLQKNa+9kdm6/5/3wB48tKWNeET/tSv8gFTSrZ0CGrzJ+
	Cz1AN9XmdYlAE7P0quVS06p4nU3XXFqAlfY7Aj9LGBlFuUAlFfSpHJDu
X-Gm-Gg: AZFdTZfreMWMBdRpeTHckFtMFDpEJUUD4LUaRJl4cXes5DFpttLHYpooNxYtugdp1SL
	R3U+xfGQ43HLWxkAx8oplogodyS5Eku8E9RcwtpwX750S9xxefo83sHDn5AEu6Qb5LpmC+HW7u+
	Y0Waf3fkMRELUy2WJKxfbT20/kuzLl2KwyAhZ1ba11oRGb3B9n5vKG9kIV0AVfQrfzK3wEeKRZX
	H4zFWFJCerWWHXPOjGEnZVsxuLpN4vcP+wXHYOgLQ4TZ9K2IU4AQ2C8sjBGsD7xvCt6zByA02hx
	adgdeKLc+6qVQBEY+WNL0H3ofmeAmeiUUXvKikaHTKFq0Y0hh+tnO5aFE606y2elOXiQ7xhCTj5
	ZsfMbP0WPRZXEJOhw3Z/wiWh2AtcxrypW4spVyDgXfqYQrCRj6V/ddXF1DPBpBAc/TE94zdgpN5
	MZrYIOhD5rilgKN0uBhnH45uZAYqt4RHYcLqvqZFYOJPCFgvH9qTWmJiLmW3RohzfBUK8pBnklW
	73WEdwp/Fc2iH5KpTMgaqL/Xe7PWzkoUYuIqd8aDCsMXyFHb6soqmvfxwFpkSoIk7koxHzS0vFV
	iHwh1kxDNTvdgSjkS3+m7P9KyGbwZGpBlCor9bFcQNRDUU0=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr22542256eec.8.1798312015030;
        Sat, 26 Dec 2026 11:06:55 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:54 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:41 +0900
Subject: [PATCH v2 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on
 unmap failure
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
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-6-fb534da51a76@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails (e.g. on an allocation failure), the same VA is found
again, and if the failure persists, the loop never terminates and the
task hangs.

Unmap the whole range with a single op instead. No VA is split and no
new page table is needed then, so nothing is allocated and it cannot
fail.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
This supersedes "drm/imagination: Don't retry a failed unmap in
pvr_vm_unmap_all()" [1]. Instead of dropping a failed unmap in
software, which left either a leak or a GPU use-after-free, the unmap
can no longer fail.

[1] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com/
---
 drivers/gpu/drm/imagination/pvr_vm.c | 39 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 9fe8d0f96ce4..58d8f1808a10 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -880,32 +880,33 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
  * pvr_vm_unmap_all() - Unmap all mappings associated with a VM context.
  * @vm_ctx: Target VM context.
  *
- * This function ensures that no mappings are left dangling by unmapping them
- * all in order of ascending device-virtual address.
+ * Unmaps the whole device-virtual address space at once.
  */
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
-	mutex_lock(&vm_ctx->lock);
-
-	for (;;) {
-		struct pvr_gem_object *pvr_obj;
-		struct drm_gpuva *va;
-
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
-		if (!va)
-			break;
-
-		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
-	}
+	struct pvr_mmu_op_context mmu_op_ctx;
+	struct pvr_vm_bind_op bind_op = {
+		.type = PVR_VM_BIND_TYPE_UNMAP,
+		.vm_ctx = vm_ctx,
+		.mmu_op_ctx = &mmu_op_ctx,
+		.device_addr = vm_ctx->gpuvm_mgr.mm_start,
+		.size = vm_ctx->gpuvm_mgr.mm_range,
+		.unlink_vas = LIST_HEAD_INIT(bind_op.unlink_vas),
+	};
+
+	/* The full VM range cannot split a VA or require new page tables. */
+	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
 
+	mutex_lock(&vm_ctx->lock);
+	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
+	pvr_vm_bind_op_sync(&bind_op);
 	mutex_unlock(&vm_ctx->lock);
 
+	pvr_mmu_op_context_fini(&mmu_op_ctx);
+	/* On the stack: fini() must not free it. */
+	bind_op.mmu_op_ctx = NULL;
+	pvr_vm_bind_op_fini(&bind_op);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 

-- 
2.43.0

