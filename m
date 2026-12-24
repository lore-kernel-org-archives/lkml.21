Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078983;
	b=UQdndamzgl7uoIathcPvBu1yrptItQWzMDT7PBMfSPXkJR3AaS0PKAWZZxSvTJGyUGgg
	 oTLnUH14aRoJ9208I9/kVVcZ50lNtt9LEcuKOJcBAaNs0b+aHRFizk/Rm4JGxX25ZCium
	 KKEH0lDbf6QMdH/1Yn7Tl87+yc1tSePAiEPoahu1iU9WVVHijFqIb2oek1YMPSWh/pDrT
	 hYn59zp48rk76A8DFExTjxFNwxRKkDYWai7L3O/G8llwlZ1XwJYuQdQqQKehHIMeNnM9e
	 gdTLhuZlsZ6Xzg0AIHoKyb60GF0l1fRWo/UQYE/O7thH75+raAftzyOv4BuHidRsp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ypn0I9j5Dsb7+1LddNimy1plVHomWxe4Q+Mo2E8T1RI=;
	b=d0XhoJilozazbpIYw0Apt19lLsXWKYjlgp/6NUNHK0Y6vjx7YebyLyU7pUT8ddqJlu59
	 VJ2AMkMbUDm4l/M56CdIOJ6NQOcY25x07GekckcWTP17s1nTV0e9+Se/cI20tfTb4RhFg
	 n87PQ+2PCwTB4MHLn/1tjBLmwF/5n3kwuFPHAqV2pNxRhurNSAiQdUmtBTHdQld8Xf7hf
	 JC3t6LzFftL6PbwAEH/iK6DZogW2EbU3UZyFcz/TpATbPnXsebKNvs7mdRk22SQaTsecD
	 0J+01KNP2ub/BXD74zOp5aFCSZGfxSgqyoj9/Tbnt7uOko8rpsWnkvLYpVpsssE4apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2+5e9j2;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C301B606A689
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C301B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2+5e9j2
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1434680a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078982; x=1798683782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ypn0I9j5Dsb7+1LddNimy1plVHomWxe4Q+Mo2E8T1RI=;
        b=D2+5e9j2Qdd+PPFMyCn3p3U8BhSay9cvuq4HRZlR5UzL2g4hDvJtXwQI3sKyoqHHCC
         ddl3x42y6hl5ZF5QvzUBH6XsiLWJdrKLW0LJDDd5YMvlKlGXw/n9vWftlYv7a++vHEwn
         PSCWOifvuupXmBc4RtoN53iRXfthegBuLWagJOZCa7iWkr4JIQMN0pO36L6l2ZgKiSGu
         6YpGNR7IDANrOY3RXDmVMYbW+8TWhdKCw2hj7Sv2cOnlLdg8vaE0GZJMa5DMLP01HXS7
         V37kZItw3p9wa1VQgt2fGveTpbxkYImbUqdgAXO78vFOZq8/QAjvjVmS31Ghxw6DVZXV
         eMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078982; x=1798683782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ypn0I9j5Dsb7+1LddNimy1plVHomWxe4Q+Mo2E8T1RI=;
        b=Av79AQerMaLtYLQ1wbtuu1/rXWB10m8jbTmobr8IujYV+uwopPABVcwCFCyU3FNHVf
         wwCmMQRo+PIG7iqp8LQXNCmnGz5Mx+KiiGWFpEbGBxMi36lWPckCAMEduzayye+TKZMU
         WRTsCwYj5hDKetAuDOGx0GALbvws2/mei8oM6gN65P+aHioGWVINLfyp3Vf/D+YAiOeZ
         oOpIAyZW1E97/iDzsa3oge0NGakjyfOIMOF7bHArdJz/UCwcXVJ62Mz7rLY3yGvHcYZU
         GiEF3OVBo96nU4iGBx6ZH74LYuE63Jm0GLpLQ3BEhBPe/92f2gHFhOJmUwi8huoSgEIT
         tKuw==
X-Forwarded-Encrypted: i=1; AL+hErFVLP8+mknssIu/NgVLwx4XZI21Ojh4ta6d1apMHETRoNtUPDG2dZ2dv+dFXUofoGx13rFYCE/L48f9N20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd+NDvmuSXtAUDK0gXQG5RTEWBsCnKVjVWC2hGSYhq7pV2w2ZX
	yU4bVesnJoMqANDDDEaGWXDSVCbsL6eut49W8Z5z3rS8L3bKoNU6WXq/
X-Gm-Gg: AZFdTZelooUssfMF7W75Q9g8+OeX3SPNOQ61GakU5YFzveiimfV5oS2C8mjhfpLx3fu
	GNgOCvj3jZtF3XX7kG6XIaATB1budmnUD0IEcTTuM6f76Crw2QeapkTAT+ouGySoE2AHAnIwrRR
	dfHQWevf7JP81j6cpe2KEw7oMjg6tU5ye0pnom1yXYeJEh2ka5k2TDnXBiTbIJPsBI1A58onMFu
	FbXN5KJ/OQwuXoeo5sdx19Mp1bEItIrzOhoITT52MtZLN8uIXp1Znh0gPOzsCdON+AnqE+oknXb
	fLoPY42OJWjLzu3IPbvAZbrqUqrCoMzWD9Y4OLi04dlxCcyyarXLIpknqDT+IFD8pnFvs37+yBh
	wi4TRKXWt2TAkyfoSdkQHUq7o4V+g49l7qW/rwIVyb0WTCFxTXO9dt7xgnvhd1vGrq0QITOl3Kz
	0UPwydrtNX3QpuTw/u2IM4i0Vsdj3frWLtCCGgNeh8p0yPmuVQE1vJKESZMxZC2dVmK0mcXw+Wu
	IqwrpPPaIbuMA78kqi1TDT/0+FLSwqBssk1jcJP0MLrxE15YvuBiPPrHLfxKC2e4O47UdghNqGh
	v+rjCdeesW/azU2+cryJAfmgdv2RE2Vpjk9AD5AsPwLIWCiuUl/bhNLak3bQXQoN25moJqZNMrV
	BZmAQbeh3TefgGgpAX9l3OApgZNXn/g==
X-Received: by 2002:a17:90a:e70e:b0:3bb:c3a0:bdf9 with SMTP id 98e67ed59e1d1-3bbc3a0bf54mr5623910a91.18.1798078982018;
        Wed, 23 Dec 2026 18:23:02 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:01 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 2/4] fs/ntfs3: avoid recursive MFT run_lock acquisition
Date: Thu, 24 Dec 2026 10:22:40 +0800
Message-ID: <4634a37d331639e6c6dd0a97d73e3974d0194750.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

ntfs_extend_mft() holds sbi->mft.ni->file.run_lock for write across both
Step 1 (resizing $MFT::$DATA) and Step 2 (resizing $MFT::$BITMAP).
Nested calls to ntfs_look_free_mft(..., mft=true, ...) during
ntfs_extend_mft() -- such as ni_create_attr_list(), ni_ins_attr_ext()
for $MFT::$DATA, and ni_expand_mft_list() -- normally take a record from
the MFT reservation zone (zlen).  However, deleting a low-numbered
record shrinks the zone to 1 record via ntfs_mark_rec_free() ->
wnd_zone_set(wnd, rno, 1), and a single MFT extension can consume
multiple subrecords.

When the reservation zone is exhausted (zlen == 0), a nested
ntfs_look_free_mft(..., mft=true, ...) can recursively acquire
sbi->mft.ni->file.run_lock:

1. If wnd_find() finds no free record, ntfs_look_free_mft() recursively
   calls ntfs_extend_mft(), which tries to acquire run_lock for write
   again.  Simply skipping recursive MFT expansion is insufficient,
   because the reserved_bitmap fallback below it also acquires run_lock
   for read through ntfs_iget5() -> mi_read(..., false).
2. Even when wnd_find() succeeds and jumps to reserve_mft:, if the
   selected reservation range extends beyond sbi->mft.used
   (max(sbi->mft.used, zbit) < zbit + zlen), ntfs_clear_mft_tail()
   unconditionally acquires run_lock for read.

Note that calling wnd_extend() earlier before Step 2 is not viable
because wnd_extend() maps the new $MFT::$BITMAP blocks via
ntfs_vbo_to_lbo(sbi, &wnd->run, ...), which requires Step 2's
attr_set_size(ATTR_BITMAP) to finish first.

Relying on the preceding patch to ensure userspace cannot mutate $MFT
without holding sbi->mft.bitmap.rw_lock and sbi->mft.ni->file.run_lock:

- Assert via lockdep that callers passing mft=true already hold
  sbi->mft.bitmap.rw_lock for write before accessing the MFT bitmap zone.
- Return -ENOSPC immediately when mft=true and wnd_find() finds no free
  record instead of recursing into ntfs_extend_mft() or falling into the
  reserved_bitmap scan, turning an unrecoverable mount-wide self-deadlock
  into a clean allocation error.
- Split ntfs_clear_mft_tail() into __ntfs_clear_mft_tail(..., bool
  take_lock) so the reserve_mft: call site passes take_lock = !mft
  (asserting run_lock is held for write when !take_lock) and checks its
  error return instead of unconditionally advancing sbi->mft.used (the
  existing ntfs_clear_mft_tail() call in ntfs_extend_mft() is left
  unchanged).

Link: https://lore.kernel.org/ntfs3/20261216155352.896326-1-sashal@kernel.org/
Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Note: This addresses the nested run_lock recursion noted as unfixed in
Sasha Levin's pending "[PATCH] fs/ntfs3: do not retake the MFT bitmap
lock while extending $MFT"
(https://lore.kernel.org/ntfs3/20261216155352.896326-1-sashal@kernel.org/).
Both patches touch the entry of ntfs_look_free_mft() and require a small
conflict resolution when applied together.

 fs/ntfs3/fsntfs.c | 45 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 90cb7332d899..827f0ad517bd 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -9,6 +9,7 @@
 #include <linux/buffer_head.h>
 #include <linux/fs.h>
 #include <linux/kernel.h>
+#include <linux/lockdep.h>
 #include <linux/nls.h>
 
 #include "debug.h"
@@ -506,6 +507,9 @@ bool ntfs_check_free_space(struct ntfs_sb_info *sbi, CLST clen, CLST mlen,
 	return true;
 }
 
+static int __ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from,
+				 size_t to, bool take_lock);
+
 /*
  * ntfs_extend_mft - Allocate additional MFT records.
  *
@@ -598,6 +602,8 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 
 	if (!mft)
 		down_write_nested(&wnd->rw_lock, BITMAP_MUTEX_MFT);
+	else
+		lockdep_assert_held_write(&wnd->rw_lock);
 
 	zlen = wnd_zone_len(wnd);
 
@@ -613,6 +619,17 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 
 	/* No MFT zone. Find the nearest to '0' free MFT. */
 	if (!wnd_find(wnd, 1, MFT_REC_FREE, 0, &zbit)) {
+		if (mft) {
+			/*
+			 * Already inside ntfs_extend_mft() with
+			 * sbi->mft.ni->file.run_lock held for write;
+			 * cannot recursively extend $MFT or scan reserved
+			 * records via ntfs_iget5().
+			 */
+			err = -ENOSPC;
+			goto out;
+		}
+
 		/* Resize MFT */
 		mft_total = wnd->nbits;
 
@@ -706,8 +723,9 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			from = zbit;
 		to = zbit + zlen;
 		if (from < to) {
-			ntfs_clear_mft_tail(sbi, from, to);
-			sbi->mft.used = to;
+			err = __ntfs_clear_mft_tail(sbi, from, to, !mft);
+			if (err)
+				goto out;
 		}
 	}
 
@@ -801,13 +819,17 @@ void ntfs_mark_rec_free(struct ntfs_sb_info *sbi, CLST rno, bool is_mft)
 }
 
 /*
- * ntfs_clear_mft_tail - Format empty records [from, to).
+ * __ntfs_clear_mft_tail - Format empty records [from, to).
  *
  * sbi->mft.bitmap is locked for write.
+ * If @take_lock is true, acquire sbi->mft.ni->file.run_lock for read;
+ * otherwise the caller must already hold it for write (nested inside
+ * ntfs_extend_mft()).
  */
-int ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from, size_t to)
+static int __ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from,
+				 size_t to, bool take_lock)
 {
-	int err;
+	int err = 0;
 	u32 rs;
 	u64 vbo;
 	struct runs_tree *run;
@@ -820,7 +842,10 @@ int ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from, size_t to)
 	ni = sbi->mft.ni;
 	run = &ni->file.run;
 
-	down_read(&ni->file.run_lock);
+	if (take_lock)
+		down_read(&ni->file.run_lock);
+	else
+		lockdep_assert_held_write(&ni->file.run_lock);
 	vbo = (u64)from * rs;
 	for (; from < to; from++, vbo += rs) {
 		struct ntfs_buffers nb;
@@ -837,10 +862,16 @@ int ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from, size_t to)
 
 out:
 	sbi->mft.used = from;
-	up_read(&ni->file.run_lock);
+	if (take_lock)
+		up_read(&ni->file.run_lock);
 	return err;
 }
 
+int ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from, size_t to)
+{
+	return __ntfs_clear_mft_tail(sbi, from, to, true);
+}
+
 /*
  * ntfs_refresh_zone - Refresh MFT zone.
  *
-- 
2.43.7

