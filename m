Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517982;
	b=l2rHnrpTpou6jgQ86Auqp/TiCyE36AeeKKuSx9OfvrYei1C+hVUyW2qfaSEj9Oax0Nh8
	 QTdF0wBRnmPVJSa6mn9eZPxKl9O82EuuKVqsTzD4M/z+Ixnaa2Ya61GFpVANcQrpMU+dj
	 yS2N+6Hy6Wh7VDyxLC3JLOCeF92NzAlidvnI9JWl6UuJP36DS50H3DFQQGqX4LpOATie7
	 O507Um+BqLNDMO63UZEVRxvQFg8NoYyxGhggq9x2RI1Vo6Qa+9TN4isuAvOuMJJZ+7GYY
	 n/sF93mXuV812Lbih7why4jOJsNezPSyauaVXIZ1QGCj15AvmfjHVR8l46mTGd7pE6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	b=IezXAZGzqJ9nD+jGq/a6sR4yzh016Y5PhB0Ezi5yniSvwlzL/SX8vhZGhaltelHfpnSN
	 +L9B5eGt1U3igfGeOr79P92O5IIzrEr7cNiWkkM33VHhQwDM4bxMqxKxDSMumBloxWdw3
	 EQUk/Q8Js5V6HBNTVGd1tWKKR7C/+mijBGoxzRgFNNr8i2TOPx3AX49tyBqHeLiZlR6qS
	 af9VvjOR8p35QgSE30eJ5F7MkdvU1UN/FFNuziYueXTtJmmelwF10UYUjpZPtgbtkMMyV
	 TskG9YcJqdY4rOWcuoW3EckKjX54v/hucmW3/6TnDMl9GzseNc8X1GgM6VEyle1X4rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkf07kV9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74859606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkf07kV9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797517982;
	b=qwkGKH3EK61XIP33xNiojJTJ99eVlRNe64wDJNPWQXx3G503Ub6671H+/e/YneGhYcbe
	 xu3cHglF9/+vsFp7XCP4GSOHls9NpenrnZ4MuwF6gvYfqn1XuwL9ASRtSXg9+l4uOe4ML
	 ZoR3xnlEEZZQn3f5q3RRdzBhCCeB5Zt632oZnQAVcqMHytplLYklayf3QrQKCnyyNSSPk
	 WeLevMOky4SLnx6w2K9eoHi8e/D1qgqvQwKU+9AN7B1etu50fid74s5zyWMrwJhsXcazo
	 saeAC6YoYkU7rfHFFgupT9rjHM+7sPkY66MPoTWlYGsqmUhcMY4suVDByGaevDttIRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797517982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	b=hIDbAEfAsR5JGzvmExYfH1k90EiaF2sRvJ+xzPPJHtjBJs8FQQjjZVM1j+Mttj3hGt2u
	 +7qdcdjwYOyzRhaGUO2BYJw9qBxD7BS0JsR5H76AHwdtND7bjkaHQ4ocVbMlgVccoKugs
	 tfZZ4fMWlSfc4KG06B8AsyOYjxWCN8N1+ZSexCVzOOz3ycgbfag9mC+aRZu4W6JHHD0Ke
	 o9y6UhJ5c2KDPUmEkEVc8GUcL6fozuHW2dByRfeongcoqzZeqMnWKnXE9WrM27+jXgcPx
	 +l5pu4bS14wOozSQXKqYw3JbaZqRjn2wAxsps+gS1zA+k2F3ocYTmO0IVouh3DKtfEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79D171F00936;
	Thu, 17 Dec 2026 14:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517982;
	bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xkf07kV9RcL/UOdgVnV+NhnsGHWdFALqui/IFq80Mu/q1SIsYEFzb11EBY4UQpx9u
	 Dj4FquY7casXmOcOEDvqQdpNaR2ZSCt3Qgzqpl/P7c7XY/wuhE+aW+IA8LNfEbW6gE
	 /8y5KcHMh+CENJnybn9dOHT6Q+d7duCi9hORtsOlIrJ00yaHn7PknGS/6PNuczxENu
	 VQzNwoiLAc52qJYoIBcu7nZiesZjF+0a8uQ9rF25f6yEAfyI+4tCVYBtRNFPxtnPTH
	 IB/wZ13zf0s/W+YtZVzAlXHiZ0SdBTZK1k6l/bnOdxPtSd2zE1NYPAdDZhPnLlvVXJ
	 P+IpunKmirHIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDF554D36;
	Thu, 17 Dec 2026 14:33:00 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 22:32:28 +0800
Subject: [PATCH] mm/migrate_device: skip migration when dst is compound and
 src is not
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
Message-Id: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN2wrCMBBEf6XsswsmQlL8FfEhJmu7Qi4kqQil/
 95tfTzDnJkVGlWmBvdhhUpfbpyTgLoM4GeXJkIOwqCv2iitLBbX/Yxv/mGMGHmqrhMGMT2hz7H
 kJQXJWzx71gaj9U0ZM44gm6WSqOff4/nntrw+5PtxAtu2AwUpzKaRAAAA
X-Change-ID: 20261217-patch-fix-mm-migrate-device-compound-mismatch-77d622316688
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517980; l=3066;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=VoM9ScKaVvsFvnKEs2kfuFnK+9H7xt8zOK4AaqeULCc=;
 b=4dXAIraoYFTSfAbv5A/0nlAhh8HbgzC4hBWChlhxFgsyvklVKOty/QBK6mKi7Lmgtmz6BtBTp
 nrmHUWXMKtnDHmMWELj97KyUC5QErfqCAkotpz/mHMxcHzSITxwXDlc
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

When __migrate_device_pages() sees a destination entry with
MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
jump to the next label.

Execution therefore falls through to folio_migrate_mapping() and
folio_migrate_flags() with an order-0 source folio and a compound
destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
mem_cgroup_migrate() triggers
VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).
Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
compound destination without accounting MTHP_STAT_NR_ANON and
mem_cgroup_migrate() moves the single-page charge onto the compound
destination while clearing the source folio's memcg_data. Because
MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
the destination folio (uncharging a full compound folio and decrementing
MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
cleared.

This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
caches order = folio_order(sfolio) before calling migrate_vma_setup().
If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
PMD after do_huge_pmd_device_private() drops the PMD lock,
migrate_vma_setup() splits the source folio and populates an order-0
src entry without MIGRATE_PFN_COMPOUND, while
nouveau_dmem_migrate_to_ram() still allocates a compound destination
folio and sets MIGRATE_PFN_COMPOUND on dst[0].

Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
is skipped (with nr already 1) and __migrate_device_finalize() cleanly
unlocks and puts the untouched destination folio while restoring the
source folio.

Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
This analysis and patch draft were prepared with the assistance of an AI
coding assistant.

Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
with scripts/checkpatch.pl --strict. A full kernel build and
runtime/GPU/HMM testing were not performed.
---
 mm/migrate_device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..8b6396b666ec 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 				(dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
 				!(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
 				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				goto next;
 			}
 		}
 

---
base-commit: 273b0eaade4d9d8e93378f7397f45073de6f30c8
change-id: 20261217-patch-fix-mm-migrate-device-compound-mismatch-77d622316688

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


