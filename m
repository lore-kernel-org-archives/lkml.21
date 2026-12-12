Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092520;
	b=XNl2qID2SDUZIWzbFAoCEqrN1zHY4OoUUmDUoThUzMiFodgTOEOAlYuajnvayPfHZ2Lj
	 K+rZEEx3njtV7jxqGn+WGoXiYacuhTC1L3fekLKL43chqK7XKyQ1hE3R0v88yYVEoqw/A
	 WoQLb5tKVo0hM8E+xOs5jOdW5n6NNhlOVCx8tQYn9DIvgOVPrqsegx7HgdGR0giNM7jhe
	 CMJw4WMjT5Mx9t5JB4r8NGk/RC5x+Rg4W3MKqbNehGq+xGA61XFclf9MfVG51K8nYnRUy
	 GlZMoFW3wMAk3T0sERY0lTG4yJXBooV2BFQLTbIDIyeUkF7jTM0u0iseZx7jAU9TRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awYqWjVoC6ilNpkn4/njxcZYumHqD8dbr8ZOx9fNEeQ=;
	b=aqc2c8FuyYJlN7/6Jeg4UxebesNkQdcJyjxMd8PEGkjpYeoxV9QbVmXj//7PDdoir7Yp
	 NfEMgqTrtZa3Tvwu6wbrh9DBTely6e0BJIdrmkigRXMJEXrQHzjLfq20ta9cCjqMPej/u
	 fACZl4692bDNPhFZ2gswUKTOYxCWJ/XnkkOZ9Uctj6Hl6Ue9xio679eZpw5+cqr2pwEGx
	 hlwDaphWmd0Z4BbXx5+IE2uzmr2Bsp7Y7bocRC4U1m9Q1shxUjJkKiElvVRM7+mcX6Tb5
	 EByFSyaKGqv1x8mVNv1GTKNJYcRo54R37cLc5kX7V7Ycc0zX2x6pmN2mp7CubAMcccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNZjetzL;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F9B606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F9B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNZjetzL
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so1684653eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092519; x=1797697319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awYqWjVoC6ilNpkn4/njxcZYumHqD8dbr8ZOx9fNEeQ=;
        b=VNZjetzLYDYCGpXsvN4e7ZefsiexXC9Lx1xFD9IX1eLTDlkcc4Q/jjvdlBCv/6He1V
         SeOIt/VYBWa9Mxz89iriPwDATjVpX02N/Z/RSf+s4EuI5hVC2WbKyGBHDMvRk0QZztA6
         vG9utj28PUWXtGtMIrmCBSsKkSO/czuZ3etIIBNmyIqWvThpnDtAcxhghb//aiLw72YL
         xsBp4fLwSMKVDmFT/pRZCJdUNnmwwHRJmIMqXNE/vnNfkpUbpulptIAscCJkmMo0GAKZ
         XHP38WtKIjohs/JNL/9U7uO8w1C5lgqB20XkmQL2sl/0lMrxvwnq4Mf6pbpIAj45lMq2
         OHDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092519; x=1797697319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awYqWjVoC6ilNpkn4/njxcZYumHqD8dbr8ZOx9fNEeQ=;
        b=fvBtbSPAIp/2b7RO7iJeh9U0d5Fk/wAjqp8TtGc/+WVuWMV2oYcMHH0AOaPhTRuglQ
         qzqy16/DQCg5REL9q3w86yDcfrtsT4kh9KVdNOyuE6WuNtDIqAZxsw7QuMLI4SopwUF7
         IK7PIXj14jErLFcV1+SXbiBlSXh3gsLvsAyy5819XJjbuOf66PNCrpIR6OhYmyzKwFGz
         Ti/lV38xog0sbCquk6wbVGukV1K8WKudipZTj6LkXE3Y7BH7pwAFgEmIoLoQsVsnLwtD
         aT8NGi2h1v5caaClID3W/HIeTYmh4NekTi+znCqK4Pp25kjAz++joYfwxJQUQG/FqIUR
         b7rg==
X-Forwarded-Encrypted: i=1; AL+hErHauB4oeXOb/JYn3UFPvsWOWyGoh809VDQbt4Rl+M0JwGB9w/UC79Z9ZNhqP9qot5Y6wjCQqAfoX4/c5pc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRv+qsxjiGfj496h5tz2yZv9U4NoiN3TEtMVBym0x8Q9Lbe5OP
	4s99fJ84XFR2Kz94mmUcI3Mxcd1DruvIa8B3JzFa06Md1KMwIwNVdbZXDlR5CQRtlFc=
X-Gm-Gg: AZFdTZdkgnajz5oe+L2kaa4K/MtQmEYbmRXcMyoarYShaWUy3UXUzoukSccutgOWRO3
	JmSmKxf0senaVoqT7AnmSN7fJazCvWnAYEGBC2yJ5b/D4IDsHs3hzZvv77aePqQAYsBbK5O0nwz
	WTC8R8tm77OZVYBk3hulllzY1L1VaJtJqF8/3h3NXMnG8ebN95nPcC2lpHuNZ8JWFHu6XkjiU+u
	jmmFENCFR1B9y7c5ubMHeGNqsnHCVI04uCZ9VYu3+1BeeiKI8tfwg5Xpq0QjWrpaaM+jv72hUyi
	R+5KnKbrbHQlimogiS/IA5vcxOQ6IFiClUWy6XXl5RSHBHAEBJ0WVK/up3SHLpFKWxTVoypLggw
	rSbouVMVshW04ZUWCOP9kZg/lQTVR3yPSVleCEXjN5xy2IVv/EBs63EAgQ+Km0/1AyFuVHr99t+
	BQFuMZvAnW8aWYfYjp3DghbDv3wdt8RNF5MDAUuk5HBKvj24u7202BEl2/uOGPtpzSU/2F0paKA
	Ehkx0T86M5Noncv6YC5BORQa90EgMK8GYlUJiCD4+zLOB9X4urMSvfkQHaP9hNUYoU9blC+H114
	3Ra1IIHQo570tw==
X-Received: by 2002:a05:7301:2a02:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389f4ad3087mr2674787eec.2.1797092518524;
        Sat, 12 Dec 2026 08:21:58 -0800 (PST)
Received: from c ([216.23.126.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm8355472eec.8.2026.12.12.08.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:58 -0800 (PST)
From: Jiahou Chu <jiahouchu@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Jiahou Chu <jiahouchu@gmail.com>
Subject: [RFC PATCH] drm/ttm: defer evicting BOs with active bookkeeping fences
Date: Sun, 13 Dec 2026 00:21:51 +0800
Message-ID: <20261212162151.68233-1-jiahouchu@gmail.com>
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

During blocking VRAM allocations, TTM walks the LRU list and evicts the
first non-pinned candidate whose reservation lock can be acquired, even if
that buffer object carries an unsignaled DMA_RESV_USAGE_BOOKKEEP fence.

For compute and user-mode queue workloads (such as AMDKFD processes on
non-XNACK hardware), every mapped BO carries an active eviction fence
while compute queues are running. Evicting even a single such BO triggers
process-wide queue preemption and 100ms+ stalls, even when idle BOs with
signaled fences remain further down the LRU list at the same cgroup
protection tier.

Track active bookkeeping fences with orthogonal try_busy/hit_busy flags in
struct ttm_bo_evict_walk so both ttm_bo_evict_alloc() and
ttm_bo_evict_cgroup() prefer evicting idle BOs before falling back to busy
BOs, while strictly preserving dmem.low protection boundaries:

  1. Unprotected idle BOs       (try_low=false, try_busy=false)
  2. Unprotected busy BOs       (try_low=false, try_busy=true)
  3. dmem.low-protected idle    (try_low=true,  try_busy=false)
  4. dmem.low-protected busy    (try_low=true,  try_busy=true)

Signed-off-by: Jiahou Chu <jiahouchu@gmail.com>
---
 drivers/gpu/drm/ttm/ttm_bo.c | 82 ++++++++++++++++++++++++++++++++++--
 1 file changed, 78 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
index 53c68e29e..e5387b2d5 100644
--- a/drivers/gpu/drm/ttm/ttm_bo.c
+++ b/drivers/gpu/drm/ttm/ttm_bo.c
@@ -618,6 +618,10 @@ struct ttm_bo_evict_walk {
 	bool try_low;
 	/** @hit_low: If we cannot evict a bo when @try_low is false (first pass) */
 	bool hit_low;
+	/** @try_busy: Whether we should attempt to evict BOs with active bookkeeping fences */
+	bool try_busy;
+	/** @hit_busy: If we skipped a busy BO when @try_busy is false */
+	bool hit_busy;
 
 	/** @alloc_state: State associated with the allocation attempt. */
 	struct ttm_bo_alloc_state *alloc_state;
@@ -681,6 +685,17 @@ static s64 ttm_bo_evict_cb(struct ttm_lru_walk *walk, struct ttm_buffer_object *
 	if (bo->pin_count || !bo->bdev->funcs->eviction_valuable(bo, evict_walk->place))
 		return 0;
 
+	/*
+	 * Defer evicting BOs carrying active GPU/compute bookkeeping fences
+	 * (e.g. AMDKFD eviction fences or active user queues) until idle BOs
+	 * within the same cgroup protection tier have been exhausted.
+	 */
+	if (!bo->deleted && !evict_walk->try_busy &&
+	    !dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_BOOKKEEP)) {
+		evict_walk->hit_busy = true;
+		return 0;
+	}
+
 	if (bo->deleted) {
 		lret = ttm_bo_wait_ctx(bo, walk->arg.ctx);
 		if (!lret)
@@ -745,6 +760,15 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 	evict_walk.walk.arg.trylock_only = true;
 	lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
 
+	/*
+	 * If unprotected idle BOs were insufficient, fall back to unprotected
+	 * BOs with active bookkeeping fences before crossing dmem.low.
+	 */
+	if (!lret && evict_walk.hit_busy) {
+		evict_walk.try_busy = true;
+		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+	}
+
 	/* If we failed to find enough BOs to evict, but we skipped over
 	 * some BOs because they were covered by dmem low protection, retry
 	 * evicting these protected BOs too, except if we're told not to
@@ -752,13 +776,22 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 	 */
 	if (!lret && evict_walk.hit_low && state->may_try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+		if (!lret && evict_walk.hit_busy) {
+			evict_walk.try_busy = true;
+			lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+		}
 	}
 	if (lret || !ticket)
 		goto out;
 
-	/* Reset low limit */
-	evict_walk.try_low = evict_walk.hit_low = false;
+	/* Reset low and busy-fence pass state */
+	evict_walk.try_low = false;
+	evict_walk.hit_low = false;
+	evict_walk.try_busy = false;
+	evict_walk.hit_busy = false;
 	/* If ticket-locking, repeat while making progress. */
 	evict_walk.walk.arg.trylock_only = false;
 
@@ -770,10 +803,17 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
 	} while (!lret && evict_walk.evicted);
 
+	if (!lret && evict_walk.hit_busy && !evict_walk.try_busy) {
+		evict_walk.try_busy = true;
+		goto retry;
+	}
+
 	/* We hit the low limit? Try once more */
 	if (!lret && evict_walk.hit_low && !evict_walk.try_low &&
-			state->may_try_low) {
+	    state->may_try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		goto retry;
 	}
 out:
@@ -825,9 +865,22 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 	if (lret < 0 || lret >= target_bytes)
 		return lret;
 
+	if (evict_walk.hit_busy) {
+		evict_walk.try_busy = true;
+		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
+					      target_bytes - lret);
+		if (pass < 0)
+			return pass;
+		lret += pass;
+		if (lret >= target_bytes)
+			return lret;
+	}
+
 	/* Second pass: also evict BOs at the low watermark. */
 	if (evict_walk.hit_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
 					      target_bytes - lret);
 		if (pass < 0)
@@ -835,10 +888,24 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 		lret += pass;
 		if (lret >= target_bytes)
 			return lret;
+
+		if (evict_walk.hit_busy) {
+			evict_walk.try_busy = true;
+			pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
+						      target_bytes - lret);
+			if (pass < 0)
+				return pass;
+			lret += pass;
+			if (lret >= target_bytes)
+				return lret;
+		}
 	}
 
 	/* Full sleeping-lock pass for remaining target. */
-	evict_walk.try_low = evict_walk.hit_low = false;
+	evict_walk.try_low = false;
+	evict_walk.hit_low = false;
+	evict_walk.try_busy = false;
+	evict_walk.hit_busy = false;
 	evict_walk.walk.arg.trylock_only = false;
 
 retry:
@@ -854,9 +921,16 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 		lret += pass;
 	} while (lret < target_bytes && evict_walk.evicted);
 
+	if (lret < target_bytes && evict_walk.hit_busy && !evict_walk.try_busy) {
+		evict_walk.try_busy = true;
+		goto retry;
+	}
+
 	/* One more attempt if we hit the low limit during sleeping-lock pass. */
 	if (lret < target_bytes && evict_walk.hit_low && !evict_walk.try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		goto retry;
 	}
 

base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
-- 
2.56.1

