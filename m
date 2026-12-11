Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971855;
	b=2Q5YwjzYsqoSsZN9CVKA47hskHFJ+3YfHgXOled6TgBqJL7rVAU2WxzJk43actmVtRhB
	 ABnQ0swokM4Aa21tTm7xcSwNgWrhPw2Aeyv5TcVHxZuenE+G1IFz5GgoG5VQPQPibldvt
	 aixBK59H14AA0BiajdG9JGRJwQEV9ePTQxaWqwQpapHzVuuSAPRtaY+I4U0OE2burjwV9
	 Wygldi0jg4Ep/m9c2BaCbs/T5b0LYYILwe1CDujIQ3uZ/V75CazcqmGFe5WE/0y9Q74hy
	 VVp7mN61TwA2HGEEzVS6OVZ0bf5U4Bc3WOPpz4TZYY5200f8kMGVztchjjGXHe6UgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=f4AbkHpc9OBBZWv27jU9NalPw57uZ50f3M4Cg3ej4sE=;
	b=1o/gKQxWmnIYEHkTDI0NeW9pV7eu48sOLUYwm61WOohnP/zDph4RqRMCT+uSgzmeYkqH
	 0l7t2WhjOL9IPJo1X5K4i6UwOJKwd1nnSStpeYFbhUYIkkMBQ8vkjQ3Ds5rcB4iY6ywru
	 MOuZstjnAhyIA+CzQNv9SaBLXMLoYs5HFrOY32BcrBivs5FK9fMhopt1yspvOoF6+k5um
	 O9xvp4h4dFLPEU6RtULGhuoguxXUl1tdyFq0iYMSTS0f+US0nIC1443Yl7V0PViKAf6dT
	 HFqKMccamCBDtBlgg9o91+Bl1sJiLpWIqEh7l66FKHIeUTdvHOfArPvGFjoAAUoohNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ElwEFkQ1;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58A1606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58A1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ElwEFkQ1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971855; x=1828507855;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f4AbkHpc9OBBZWv27jU9NalPw57uZ50f3M4Cg3ej4sE=;
  b=ElwEFkQ1VrYqOGks69JcRWEpmZ5/EVWxNz03uV+1WQDHwvAgk979Vktt
   3Rf686iF8c9YeVBfCuKqX6ozYwSth31r1FwkO8qH1ii4j45lETv8JG0e4
   itxUwoAi3mRoC7eNX8v50zxLZ/2hP0RELGC7lrjAq5MZAAal6mo8sM7r6
   BFKsp+JvvU2/+nkof/YJdB1g9rVqr+k/0PZGfJReEaCRl8ZlkWlku4er0
   +nI3voAan1tuz/rHQ1VfGvvkYYhfBiYtd8iCM6t36xmfFbf2gdoLe218n
   gZmdKas5pz15RG5cHO97zc4ROMB4Dk6w6zW5Kzo+dn+K5fV/XSPseq4hf
   w==;
X-CSE-ConnectionGUID: fNZa93RnTgiB0ihQWJolsw==
X-CSE-MsgGUID: /jPte4J4TMOtZOBxIND/TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912718"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912718"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:52 -0800
X-CSE-ConnectionGUID: stlJlcYeSlKjQ7UVN7FS3A==
X-CSE-MsgGUID: NbZYZjAlSdijTM1//lFyrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347222"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:52 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>,
	Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v8 06/29] drm/ttm/pool: Keep chunks self-aligned when resuming an interrupted restore
Date: Thu, 10 Dec 2026 22:50:19 -0800
Message-Id: <20261211065042.961733-7-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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

__ttm_pool_alloc() fills a tt with a non-increasing order walk starting
at MAX_PAGE_ORDER, so every order-k chunk lands at a 2^k-aligned offset
in the tt. ttm_pool_restore_and_alloc() however may be interrupted
(e.g. -EINTR from ttm_pool_restore_commit()) and later resume
__ttm_pool_alloc() at a non-zero offset. The walk then restarts at
MAX_PAGE_ORDER, bounded only by the number of remaining pages, and can
place a large chunk at an unaligned offset (e.g. an order-9 chunk at
offset 256 after an order-8 fallback).

That is harmless today, but upcoming defragmentation support relies on
chunks being self-aligned to borrow whole chunks from an old tt at the
same offset. Cap the starting order by the alignment of the offset being
resumed at, which keeps the invariant at negligible cost: at worst an
interrupted restore misses a single larger order.

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 1b5bea248bc6..e12ec266c289 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -964,6 +964,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		.page_caching = tt->caching,
 		.allow_pools = true,
 	};
+	pgoff_t off = tt->num_pages - alloc->remaining_pages;
+	unsigned int start_order = MAX_PAGE_ORDER;
 	gfp_t gfp_flags = GFP_USER;
 	pgoff_t caching_divide;
 	struct page *p;
@@ -985,7 +987,17 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 
 	it.gfp_flags = gfp_flags;
 
-	for (it.order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
+	/*
+	 * Keep chunks self-aligned (an order-k chunk at a 2^k-aligned offset):
+	 * the order walk below is non-increasing, so that holds as long as it
+	 * starts at an order @off is aligned to. @off is only non-zero when
+	 * resuming an interrupted restore, which would otherwise restart at
+	 * MAX_PAGE_ORDER and could place a large chunk at an unaligned offset.
+	 */
+	if (off)
+		start_order = min_t(unsigned int, start_order, __ffs(off));
+
+	for (it.order = ttm_pool_alloc_find_order(start_order, alloc);
 	     alloc->remaining_pages;
 	     it.order = ttm_pool_alloc_find_order(it.order, alloc)) {
 		/* Acquire a page (pool / system) for this order. */
-- 
2.34.1

