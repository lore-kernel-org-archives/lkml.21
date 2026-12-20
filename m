Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773942;
	b=q1vRPL+V2zEmQ/Idzh5SVFggSh/iToQ1c9L4qa7sfzbHQbDTd9G8vRHLCbqQUDsV2jK1
	 ktxGT/S1qxkfl6ZvjUwdpCaZlykVYEhAofu0XKPSb1Hykz5C5lpSajXXqABHfsfjGs8+m
	 NjJbgFfE+XwIedjbKuzLfaqgi3mfVuEOOHf4fYKpSEIqPFVFiYW4NTh0qYpNodwYlUvZL
	 OfS3loSftt6EcVV3QG7xRf8X0xRwSvS7Nnc363F/U0FHl39TUW+oqaBLME2mXh2F7XShw
	 775OZf5udQ9szxIll2FC97rqg31tuKYiknJdk+Y7kN+Te+cbmyzaKOPsO8UQklabPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
	b=0PdqOS3hp8SAff1vJ9jaTRFm7POGBCXinrNX6vXlj4Jouvk8+KpDmDHC5jxjaVUEm7Iu
	 mB3qjRJ24gdGaZtkFuwugIoBG5Kt+kDW0v7GnIUjA2snAKNz7rV0ZYONDP5sN+OQTK6xW
	 u9THySIL1zVcyPj0RO87xOd0IBNFKj+Xp9/e0AMOFx/eod28Hw3ZEVslA6w7I4K9AAipR
	 bqTiIdszY697+G//LoUHA0qXCctm81T9nc77hFPXwKvNny9SnwrDPwvxOphoorXW83m/V
	 WPo4HcfwQzQ2I0iEQaOOVf4Zk+g03mnWbbxte3nc2Xoc3ydTBhMGH4XTDMchAfL96ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="KhR2/z4G";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DCC606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DCC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KhR2/z4G
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f715e64388so2351975ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797773941; x=1798378741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
        b=KhR2/z4GAk3ZAS8gX29LhEHnk7bqMbbHAyvnK/ddWTpqQkpdI8vTG+8sHOZohspUuJ
         pZUxNR0adj6DpNWsnaUBkJ+q68g+AZ7RiCrCfZcL7YAOFmu2stgYYNMOomUtnhIoAEhx
         zb0sj3IQfJcjHvb6N8Q8BkNHOPYS+FpASDFvmhdol0rN5YHCLIGweCfrnE/Ycb0OpX3E
         h0mv1qf5jvPF7WEKq79v7ZIr+VI8anQbPyd1zbtHAIXTjuSEE7WFnK4pN2cAB33LIfTN
         67JP7KgBclduwZM+BMu4pR8P1uvRCXTlBvX892Nq1p7Rih0rtzoamCVj2vsNzHfcKT2z
         y37g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773941; x=1798378741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
        b=t3cBX2DymRHzw4zlgrtxey1v7Bj7LHgIl8mYO5clehr+eMoPWjeRMMZuBqEHgSvffM
         yPWBSQHVDwdxmiOJlGCTZ0/bI1SSGQcmEcMwsTg7mfSWdedmJZk4ya8FqlxV27jWzmr+
         UebttdxHfl/OqHBBkXTn1d/7udKWZePZPDeEPoFXWEeqUYVVKYdrLsq79Q6Sy/y0tfQU
         BlKDKfj47B7lnke01d1HXUZzay/sMDOp6DmoQPfQH1VMKCKS183U7xBpWwOErqxt5xu3
         KaOl44TSW0VcHh/nraJQQPxFYRdIQ77zcMfmTx3N/C0VkYep8WVOojvU43LcNtaEyJFX
         VbQQ==
X-Forwarded-Encrypted: i=1; AL+hErFfnm1qpYAU42kWkdXGUOZE7z+y4MarFHgMfekfvpMI5Sa+wHVlMyGunx/ZkR6RYRJ2tiRDCzsUCaDkaII=@vger.kernel.org
X-Gm-Message-State: AB4q+uExHnz7ipzjfEwlWYmBmDes/rjQeG/jfIel2jixTzF2N/l4As+h
	3N0Q3U1dm2hUiWEoUA6KbkbmYcJWyz2B47LBIglIKGDZiEjWwfy3hDklob3NSaSuf3w=
X-Gm-Gg: AZFdTZce53fOmzAf0D/nGY1H8XIzEiuYsmccAWpMozrZlNK1D0MWdMKV/G2GmMXVp0r
	umFsifTkHzDe+Hbyg2Y/wfpec09fbkyrHfh/ns9FXdspRBdba6bHRlmC0Zw/ls7gT2xkS3ekDhx
	nVHTtkZjStwTARGLnQa6UcoImNXW2ofwJegxd0f4Q/sb6qkoxaC44erW7snYRQss5771G59Fyyo
	6Eq3DJWo3Gew5FsT3xAlfvZXqSGuD0gdgQZfxeDq5tU2FFO7q28xzQttk805FGhw2SsCM2wzPST
	6Nyo8DL6jJP3IouM/xLHGPSZP34Q+nIB1KKap696svi2iOQdGY7sL+orXqiNk3rnXYg65gXTQlZ
	UVQDhUaDENZG09i3ggywit1ZeKJkc0gW+d7NEkETy1xZAEpEeIoFJ08r3x1tsnDU5m5cjgJ6pFf
	mmxZjwOW/6il7/ZtU04yy6GhSD7tDnlXRNNgmG6IzC2hyHhgNseEpvjyGurMWayQkYiFukhdmZJ
	NfL+SjsNoE44a159JCMHa7jPXsREFsZ6RuQWZTWSWQyOii+SXPqy7yJ+NA+ZT4d8sZjekqJ1YA7
	UZpm60Z+IgJH+p4gAV9bDMIz32C5HD3bj+xahPNPawScKSnQD0nCOxjf/A==
X-Received: by 2002:a17:902:ecca:b0:2f5:96ef:d09 with SMTP id d9443c01a7336-2f596ef0e16mr34718705ad.4.1797773941374;
        Sun, 20 Dec 2026 05:39:01 -0800 (PST)
Received: from localhost ([116.132.239.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm7703565ad.48.2026.12.20.05.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:00 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Matthew Brost <matthew.brost@intel.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: migrate: avoid blocking in buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
Date: Sun, 20 Dec 2026 21:38:56 +0800
Message-Id: <20261220133856.3478257-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
stalling on read I/O.

However, dirty buffers undergoing writeback or journal commit still
have BH_Uptodate set, and buffer_head has no separate writeback flag
(BH_Lock itself is held across write I/O).  As a result,
MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
slow storage.

In production, we have observed over 100 hosts where kcompactd
(proactive compaction and kcompactd_do_work) triggered hung task
warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
(median >600s, with stalls exceeding 24 hours), overwhelmingly
co-occurring with slow writeback or jbd2 commit stalls.

Only fall back to blocking lock_buffer(bh) when mode == MIGRATE_SYNC.
While this also avoids waiting on brief transient BH_Lock holders
because buffer_head has no separate flag for in-flight write I/O, the
caller already holds the folio lock, and transient contention returns
-EAGAIN to be retried in migrate_pages().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 mm/migrate.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..79edc1945533 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -942,9 +942,7 @@ static bool buffer_migrate_lock_buffers(struct buffer_head *head,
 
 	do {
 		if (!trylock_buffer(bh)) {
-			if (mode == MIGRATE_ASYNC)
-				goto unlock;
-			if (mode == MIGRATE_SYNC_LIGHT && !buffer_uptodate(bh))
+			if (mode != MIGRATE_SYNC)
 				goto unlock;
 			lock_buffer(bh);
 		}
-- 
2.39.5

