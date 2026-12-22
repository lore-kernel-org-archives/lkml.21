Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933242;
	b=4Fb8jcRkVZcgWFBf57SEeBZ+dzLwaVBkHFKUHG7dae+B0HTx5Xwe8gdIjx96MtwHUvOh
	 wxy0cm3z6SMnJshUZCTA6YrY5JeDQUo7R5hQRgBPkk7mw+Y5h090JgS9ED36F91F3qKQu
	 oidGNQ3crkXQxjtxVVJevRVLowc3a18KhYFfxVPHJQ80rf8SBEipD07mnQOJFZd/eZGIu
	 ty+Xd1Hw120Uxb4TcwMYQRtzJbA033IdSA6dbA3qBnaSPbL6mDoUpSKylYrR398nPg9N1
	 nLUoIVPIsBbKdqBKdawHkpN/LEkpfuJnIMWCSUssqea8x5j1jmPSn9GYrNmOKAV2EAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jjd5T/WTDUQu/V3JXUDG50FVd+DmR4zdK9/VPuD/RXg=;
	b=LfZ+PnPELrJPhP2VJSQHd+xJFDwlGvmSuP60X07ikDUp8E71CJJVaLN/OGLvqr/HJqgX
	 fMjp0ywYlmgyIbv3TxOYyUqfvrBSiJhVvJNTVlI5gh3mS3WZCc+4DgMEnVXXarJwUu8MI
	 Hg3oVW0oPkViBpmPxpzZIyr3w+Ag29xBmuM1Z3bHVlWqZ0TVAY9Z9PRpAnw7Zhx4ClLAq
	 6OX4/VSFA+UKd3AApUq+kOD8vLU6iTT8ZtxtNSzkeGZkrI4bFtQtgLas+0tHK1KYIlnE1
	 OI/JQQUpIPZr9CjRwzM8TyPrQ4qicAg63wfgGjlc7wvz8S09+YgDNB17fTH9u2Wjc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knxRweoD;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0792606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knxRweoD
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1aea1b463so7309a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933241; x=1798538041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jjd5T/WTDUQu/V3JXUDG50FVd+DmR4zdK9/VPuD/RXg=;
        b=knxRweoDq8cwxQ9JIUAg4SrSKfikZ6DrowAGM9ZMqxyeM8PS3aDgqEg9Ce1lKN9iQa
         c0BqIY3RVm0Aw3xOHiD3riLJKvrOVYL5BoGFUceupk9vaMPUO9NeIlMh7I5VQAQA7ypv
         9u29vSNYBD+OXvKroxJJkx8eczT9VVUiYLWcgXZ26irAXV7CeB+URT+F/+5q+KYvUJZN
         8tl0u+f9a6+VOnD20Djh9wlQJWQBHdMJmlHUIM2hP7m8eWYUZ6Npph5tYgwlI2xjuZ6+
         SO0EZkxAAqoDsjgjsQgXC1MgoOihhmUFOiaPY1hub+UnSDMnHHlThRNydPObkZGPgQKz
         g6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933241; x=1798538041;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jjd5T/WTDUQu/V3JXUDG50FVd+DmR4zdK9/VPuD/RXg=;
        b=NklnWZ+9i9PRWnmDwPlyo1VPFZJPe2VkHfAp/Q4eLF3eYm5QGULRUNWywiULbepBTT
         CFkFUcb4Yylp1QrvC5z+ccFt8h8GetBiJCp9pHFzxiFz0ZS8qPkwB1yaglCKDXEDamXl
         Q1CDigIjXOYpibxdq0vpTuTqMthNpQKfUZfgdwjEa/VG8r/+QzJFz7NpyeV15MoVMicA
         eQJIBpmuNn8Utd00p2eEhAind8q9rvFtE/Zyd8ZAq8Y8bo28WR2J/T3ANScnqQbWANq8
         wVjCa3W5EK7v/jBE71VgTbPa0n0dhU360kPoKqIHyM7wSyoHwdCrmdJI3mr0rLKbGPNY
         ofVA==
X-Forwarded-Encrypted: i=1; AL+hErG61rx/HATcun2U4+HhJZOJYtCOS/yw0tOW6n/0+SDTyVGfRjmbrVl1BOn6LSG/uoAAqyyuDEYx76K5x9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ2SIRv5s6fqgGA1M4Lw0LHSUyuZygf8wAsHUkFPwvC2ntKVic
	MwRtR8JbH+E6BH/djkqMrhWHEGzNk/abpx7YnkCv13AdpCPVnnNtJW6fKEHSKPtjMflsuA==
X-Gm-Gg: AZFdTZfCeia/4SWQlZ5hlqJJVMzznUwwW70LAgbaJP1ndLrAiDTVCLDTiRzpqBxFMUS
	rVi3ynnFVqZXJwG8GjvQszV4rVA/izz7Rp4qGNWhpRY2tkDL7rR994oWdhfmeeLw0wL2YLajWod
	79pbJYnxurqIGNdrdO6hU+sZZaQglClLo3aBuLF87H86/WW1UzC3mZPNfHXTulh6c8zSu1Xzs2A
	Fjq4W8ZZrYHPyaSqXH+PU/mdmQp7qC0etIZyAjByq3J3EE0hhyNW/6gZsjL7fwisDMn2cDIivPV
	1WJHlMw9Sr7WJyG/Jt+DHokyR07UH04/GzQr38yvUTJyg6OOC+ztBfk99OIeT7bt8ImW4uT9J/G
	pKXS0ow55/CMY7+qEP7mY8thzajulGKH6VRJ15bxx35e5EO6YYWAapH8hEa7ZJseHHoLCdFRTre
	RPDIxVx4B5+BzgrH4gzB1I7dGyobsdffUTwRRrh9+bX2z2GqgSyEohrQUSepZaevt+jKwNc8MUu
	yK4PJA5gnu0cMI2WBiNTgKdVNC/0H+9v1tJ/Kt4rwYMbRTotwcH18ThSS+kULPDv06PU1+25CYA
	TOhexucByGQfhaPxIp7IePx4Cj9KUys611gS33W4URGlIw==
X-Received: by 2002:a05:6a00:c085:b0:8f2:3db0:29f4 with SMTP id d2e1a72fcca58-8f274db1063mr1419067b3a.2.1797933240900;
        Tue, 22 Dec 2026 01:54:00 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm7909043b3a.31.2026.12.22.01.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:54:00 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/xe/svm: Wait for unbind fence before unmapping pages
Date: Tue, 22 Dec 2026 17:53:49 +0800
Message-ID: <20261222095349.2614445-1-wirsbf@gmail.com>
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
Content-Transfer-Encoding: 7bit

__xe_svm_garbage_collector() calls xe_vm_range_unbind() and immediately
drops the returned dma_fence without waiting for it to signal before
calling drm_gpusvm_unmap_pages().

When __xe_svm_garbage_collector() was only invoked after
MMU_NOTIFY_UNMAP, xe_svm_invalidate() had already invalidated the GPU
TLBs and unmapped the pages. However, xe_svm_unmap_address_range() now
invokes __xe_svm_garbage_collector() directly from the madvise path on
ranges that still have valid GPU mappings. In that case
xe_vm_range_unbind() queues asynchronous page table unbind and TLB
invalidation fences, so dropping the fence allows
drm_gpusvm_unmap_pages() to tear down and free the IOMMU DMA mappings
while in-flight GPU accesses may still use them.

Wait for the unbind fence before calling drm_gpusvm_unmap_pages() when
the range still has active DMA mappings. On the MMU_NOTIFY_UNMAP path,
xe_svm_invalidate() has already cleared has_dma_mapping, so skipping
the wait avoids serializing pipelined garbage collection unbinds.
Because range->lock is held, has_dma_mapping cannot transition from
false to true here; a concurrent invalidation can only clear it via
WRITE_ONCE() after completing TLB invalidation.

Fixes: 6ad887f378c8 ("drm/xe: Allow CPU address mirror VMA unbind with gpu bindings for madvise")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v1 -> v2:
- Only wait on the unbind fence when range->pages.flags.has_dma_mapping
  is set so MMU_NOTIFY_UNMAP garbage collection stays pipelined
  (Sashiko AI review).

v1: https://lore.kernel.org/dri-devel/20261222092808.2602344-1-wirsbf@gmail.com/

Compile-tested drivers/gpu/drm/xe/xe_svm.o (x86_64 gcc, W=1); not
tested on Intel Xe hardware.

 drivers/gpu/drm/xe/xe_svm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847..cd73ca603 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -310,6 +310,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 				      struct xe_svm_range *range)
 {
 	struct drm_gpusvm_ctx ctx = { .in_notifier = false, };
+	struct drm_gpusvm_pages_flags flags;
 	struct dma_fence *fence;
 
 	range_debug(range, "GARBAGE COLLECTOR");
@@ -327,6 +328,10 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 			drm_gpusvm_range_put(&range->base);
 			return PTR_ERR(fence);
 		}
+		/* Pairs with WRITE_ONCE in drm_gpusvm.c */
+		flags.__flags = READ_ONCE(range->pages.flags.__flags);
+		if (flags.has_dma_mapping)
+			dma_fence_wait(fence, false);
 		dma_fence_put(fence);
 
 		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,

base-commit: 4c07419defdb41806bfb8d0d94264ac6e7ac76b9
-- 
2.56.1
