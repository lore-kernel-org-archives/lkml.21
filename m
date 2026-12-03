Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270787;
	b=u/l9vmsXBBiA00ogsXsV7jsB07ku+Pr1ytSa/jMyp1UyizEZSKsiELehzB3K77g/0kah
	 zgICFh7qQzvo6Imd326jKRqYBCCWhbnL1Y7MSUbsWxHzZTY6Zv3Iuhc8lMReR4ujBZV8o
	 lj1Tq0bDhT15QZNKFL8+O6JK74bWeh4b1U8tE0691lKBKdO2kGpx2PRWja9J3PYdF3n4D
	 yHUtxGuN2QLtZj+A/tbQksl9+QPPyodMYtS+jhY1ZgUysEDhz4xHtrz370IhFCsO6Fw7M
	 m5/Du3HTQ2n4Caarh442M9YcYfL6f+QazOMCg612Ukc/7nyH8XmyMwVVYGo7uOZxf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270787;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=+ZOt0yfs8N8OJBrxayZCebaNAA5SKHJ2nCL3DUzFEQs=;
	b=tjebyl1XAYtlJk2cjbDevcM0F/fLYhLG+7BRYPm07pQZIHEyxuUxdUWA+afDVvW5aL9c
	 CRLl65bLjq2j/dHZkcNv2EZku5on8uVYRz4cF2kXYnsz7x7sADsyRoQijSvUI/P0HiCNV
	 YN8rU0u3piW9codRrFmFJn5yyNezQQ+QNMUuELCHVuueZVdmQcJLZmNuKYpaozKB+gt60
	 stq36xDUe8NzEJlmjYNwXriGWlxaUYr5uhNinz3Sny1wme6osvAhJAU87mURHdS2e5D2H
	 E1DgfSPV0pvg6kafBQcBdPqr4/mXXXivNtryWtP8cb78qyzlncPZ/xFoQDCSX++M+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fs7pPvQ+;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD8860A260B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD8860A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fs7pPvQ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+Z
	Ot0yfs8N8OJBrxayZCebaNAA5SKHJ2nCL3DUzFEQs=; b=fs7pPvQ+PzPuSbf9Wx
	jC7MZRiYA0ThsoKG79WuGumW8nATf041/8p43gUqYO4dyj/sDpMevvrXqSVGP82r
	3UTPpr70GXXmPVdggKoB7754f5iuT7tEI4vhn4Ah62PCqF1xirvWBqVhA1D75V49
	LVLBpV7qQDK9iYAMrWLOOPmCA=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S8;
	Thu, 03 Dec 2026 12:06:07 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 06/13] ntfs: serialize delalloc reservations with cluster allocation
Date: Thu,  3 Dec 2026 12:03:45 +0800
Message-ID: <20261203040352.1161120-7-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF13XrWkKF47JF4ktrykuFg_yoW5ZrWrpr
	9akryaqw18XwnrXrsrGanYqryFkw18K34UG3Z7XF1fXFnxuF4ak3ZFkas5ZFyxKF48Jr1D
	Xr4jg3y3u3WjvwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g-Ej2sQ6q8JjgAA3X

From: Baolin Liu <liubaolin@kylinos.cn>

The cluster allocator reads free_clusters before taking lcnbmp_lock, so
competing allocators can both pass the space check using the same free
space. The buffered iomap path also checks space and records its
reservation separately. Both races can let direct writes consume space
promised to buffered writes, causing ENOSPC and data loss at writeback.

Read free_clusters under lcnbmp_lock and hold that lock while checking
and taking a delayed-allocation reservation. Wait for the initial
free-space scan before locking, and release the reservation if runlist
allocation or merging fails.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c    | 13 ++++++++++---
 fs/ntfs/lcnalloc.c |  3 +--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8d4dc339b436..b4c9e854676e 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -466,8 +466,16 @@ remap_rl:
 
 	if (lcn <= LCN_DELALLOC) {
 		if (lcn < LCN_DELALLOC) {
+			if (!NVolFreeClusterKnown(vol))
+				wait_event(vol->free_waitq,
+					   NVolFreeClusterKnown(vol));
+			/* Reserve space before a competing allocator can take it. */
+			down_write(&vol->lcnbmp_lock);
 			max_clu_count =
 				ntfs_available_clusters_count(vol, max_clu_count);
+			if (max_clu_count > 0)
+				ntfs_hold_dirty_clusters(vol, max_clu_count);
+			up_write(&vol->lcnbmp_lock);
 			if (max_clu_count < 0) {
 				err = max_clu_count;
 				up_write(&ni->runlist.lock);
@@ -485,6 +493,7 @@ remap_rl:
 			rlc = kmalloc(sizeof(struct runlist_element) * 2,
 					GFP_NOFS);
 			if (!rlc) {
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				return -ENOMEM;
@@ -502,6 +511,7 @@ remap_rl:
 					&new_rl_count);
 			if (IS_ERR(rl)) {
 				ntfs_error(vol->sb, "Failed to merge runlists");
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				kfree(rlc);
@@ -515,9 +525,6 @@ remap_rl:
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
-			ntfs_hold_dirty_clusters(vol, max_clu_count);
-
 		rl_length = ntfs_cluster_to_bytes(vol, max_clu_count);
 		if (length > rl_length - vcn_ofs)
 			iomap->length = rl_length - vcn_ofs;
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..a4fe5077dd7f 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -219,10 +219,9 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
-	free_clusters = atomic64_read(&vol->free_clusters);
-
 	/* Take the lcnbmp lock for writing. */
 	down_write(&vol->lcnbmp_lock);
+	free_clusters = atomic64_read(&vol->free_clusters);
 	if (is_dealloc == false)
 		free_clusters -= atomic64_read(&vol->dirty_clusters);
 

