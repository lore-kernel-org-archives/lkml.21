Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957579;
	b=eQ+I3jR3g/76U25cerF7+hMZcStyFzUclCuNhTqYQb7D4Fu19NxMzqEq6fCp7cMHP5Nm
	 Sf16saRdHRgSYwMTr3zoOutJAbdrHzSZsYbnavQ3sq5CDHJKJL06+qCOudOFi7gD+0wEf
	 LFH/6CCvFz9ytgjeSUGpMGkMRTsWzVrrGerTtGIPpvnI2rIqr/JtwTWHWI1u5v5Gfme0a
	 H8Vou03bkRxWIuBnlCfVpXcJ2494GWsMCnTT9oUmKc1tmIVpNdzeKRmApl3+q7FjbAc9b
	 9UbeIQ+PQK1ISOWGQO9+Vqgjy3X4JVOHUiCuBQo3lhqMztQN6w+EeTnZcSt07J2I5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957579;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-MAIL:
	 DKIM-Signature;
	bh=Tg1RhaVQcZD4DQHDDpITJ9atBHMV+lAS+IoJAFGpauk=;
	b=MMHvccmJM3aGOKY8lgOLqckMQ3zfoboV2qjsApF8YA33wX//cCX9oCaZF/S2VZS12cLh
	 LdYJ9WGutiaNDQELSK/RATUDc+rvhuWtMHErgszG6IkLBWwtSf+A+SBTeIy2TtBUKshFZ
	 9dTj44E/rjnYG6pVE0Vuco3iy6g+p3x1Qg1YJAHwSNAETS2LRfG40RU2PCb7kRlMn2MBc
	 +ppZW5THnNHD2oqUQRjdc2lU1dMU54IMGYxD4sDFoI4XasS6UZbyfaM0sFvSOur89Uwzt
	 XFFpSNqI5KU1xXifqWSWlUsgxFSDBIDuktvwxtDBzwfGK8dPaIky7uB8//y7Ntgn69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=HQQM4VWV;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DD3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=HQQM4VWV
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6BB2qBp0032689
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 11 Dec 2026 10:52:11 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jlvH33Pgbz1VVX;
	Fri, 11 Dec 2026 10:51:43 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 11 Dec 2026 10:52:09 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH v2 1/3] f2fs: remove unused codes left by cache conversion
Date: Fri, 11 Dec 2026 10:51:55 +0800
Message-ID: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL:SHSQR01.spreadtrum.com 6BB2qBp0032689
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796957544;
	bh=Tg1RhaVQcZD4DQHDDpITJ9atBHMV+lAS+IoJAFGpauk=;
	h=From:To:CC:Subject:Date;
	b=HQQM4VWVDgM4hNbVHkCf9YEmRI8NtfjyALuEADG9ROEvzgLQTd3YcRaO3eyY8Rwbq
	 ugzWKU5X73GSPYCd5hf4WgZNX538BdYiqyT0pcsw830xC1oLa9AQ83nc0rGQ3CPWLM
	 m7/JIVlnkG/7rxJ7megv1AkpU1BwEUpye7EwgWDo0sh7Sd8nb4lyiRBaOhR4eaK0wP
	 1DcL+M+I4K5v9KGbNN1UgbMUX8LB/phW4M9IH6b1jegeqcSGBnDYiNPydsUZXgHhqO
	 /iOnuuJMEHvAtkQWSC/iWsZc6/IxQ5uua4Ygx4iNGBIPebolmooem2Ix/7vgFt1Zss
	 cpXLIwRk5F86w==

The cache conversion left three pieces of unused codes:

- The extern declaration of f2fs_compress_aops was added for the
  compress cache, but its only user was removed when the compressed
  inode switched to the cache implementation. No definition exists
  in the tree and nothing references the declaration.

- folio_get_f2fs_data() and folio_set_f2fs_data() are leftovers from
  the old page-private mechanism and are not referenced anywhere.

- iostat_set_post_read_ctx() is never called because the post-read
  context is assigned directly at both call sites.

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

---
v2: no change
---
 fs/f2fs/f2fs.h   | 20 --------------------
 fs/f2fs/inode.c  |  4 ----
 fs/f2fs/iostat.h | 11 -----------
 3 files changed, 35 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..e15c2e8b04ef 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -2910,26 +2910,6 @@ F2FS_FOLIO_PRIVATE_CLEAR_FUNC(reference, REF_RESOURCE);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(gcing, ONGOING_MIGRATION);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(atomic, ATOMIC_WRITE);
 
-static inline unsigned long folio_get_f2fs_data(struct folio *folio)
-{
-	unsigned long data = f2fs_folio_get_private_flags(folio);
-
-	if (!test_bit(F2FS_FOLIO_PRIVATE_NOT_POINTER, &data))
-		return 0;
-	return data >> F2FS_FOLIO_PRIVATE_MAX;
-}
-
-static inline void folio_set_f2fs_data(struct folio *folio, unsigned long data)
-{
-	data = (1UL << F2FS_FOLIO_PRIVATE_NOT_POINTER) |
-	       (data << F2FS_FOLIO_PRIVATE_MAX);
-
-	if (!folio_test_private(folio))
-		folio_attach_private(folio, (void *)data);
-	else
-		folio->private = (void *)((unsigned long)folio->private | data);
-}
-
 static inline void dec_valid_block_count(struct f2fs_sb_info *sbi,
 						struct inode *inode,
 						block_t count)
diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index 2bc15fa192be..234a29b378e7 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -21,10 +21,6 @@
 
 #include <trace/events/f2fs.h>
 
-#ifdef CONFIG_F2FS_FS_COMPRESSION
-extern const struct address_space_operations f2fs_compress_aops;
-#endif
-
 #define NUM_PREALLOC_EVICT_INODE_WORK 8
 
 static struct kmem_cache *evict_inode_work_cache;
diff --git a/fs/f2fs/iostat.h b/fs/f2fs/iostat.h
index 61c6bc8e3119..2025225b5bed 100644
--- a/fs/f2fs/iostat.h
+++ b/fs/f2fs/iostat.h
@@ -60,13 +60,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 	return iostat_ctx->post_read_ctx;
 }
 
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	struct bio_iostat_ctx *iostat_ctx = bio->bi_private;
-
-	iostat_ctx->post_read_ctx = ctx;
-}
-
 extern void iostat_update_and_unbind_ctx(struct bio *bio);
 extern void iostat_alloc_and_bind_ctx(struct f2fs_sb_info *sbi,
 		struct bio *bio, struct bio_post_read_ctx *ctx);
@@ -88,10 +81,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 {
 	return bio->bi_private;
 }
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	bio->bi_private = ctx;
-}
 static inline int f2fs_init_iostat_processing(void) { return 0; }
 static inline void f2fs_destroy_iostat_processing(void) {}
 static inline int f2fs_init_iostat(struct f2fs_sb_info *sbi) { return 0; }
-- 
2.43.0

