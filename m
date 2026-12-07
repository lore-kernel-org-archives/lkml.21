Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625786;
	b=fHHmD2QQbzyzdxFVqGx10j6RnRkuasHJkYc5KzbDQ4QC1jDaVYXxM7dPNhkEy7iyfTbG
	 GL9FARUyMJr3GfhCkYoJOqeQv7/u+4hjTThu3X0PAXea30fKQYA6un7xevXNI56puHCEJ
	 j31wOGYx3hnxpCiq2Lx56wW69EgP+4tM+mmw2FG5+PWeaJEXUNWvc37/VxMlTlTiMh72g
	 vXpQa6iwxMro5taAmAbicQfLLyPl+J7V2oyTveOZ5o5TpXAzFc5mQLDmvX00MYPM2wIcv
	 duX6gfpuGpHArpkIfujm5jKl5ihD78BxGAtp9HjbiUMmygSKkx9kk6okN6nc32+0mfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625786;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-MAIL:DKIM-Signature;
	bh=88HjqV2Q3jFcssJ/UXOzSFOwKyT9RcG60cr6PQnxaKI=;
	b=GLc/3s09gnlCIX1E6WB1M2KyYfe8+PAohkPm25Dx4Ypflpx6+t9bpxSZC3GMdbt5Lb2T
	 QOTvCQoJ06lv6DR0GrRgITjCfGYn99e9AqfzTqbHhx4QPaGPgR5J9y3uauAiVbLUeE538
	 O2kfTt4ulJzIV/4z+mlTAcgJhysGt5ROr9fqG4cMDVuLA+1rPFfzy73GQ+guvct9XuSdQ
	 8XlvuIu9MJq1MQlCmtnE7+zPoJzk6tgSTVB/YwRZIAnyAZh9MU16HcLz8s7/RUJzwtq1x
	 tDi7azV1fznoKE3ixf6jGPgv7NICnfE7Oq+3w0drAX8+bRZztFmKzmhG9nt9HLBXMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=vgKhvHpg;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEACA606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEACA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=vgKhvHpg
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B76gBFU003789
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 14:42:11 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjXZR6wsGz1VVh;
	Mon,  7 Dec 2026 14:41:51 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 14:42:10 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH 3/3] f2fs: simplify f2fs_invalidate_folio()
Date: Mon, 7 Dec 2026 14:41:42 +0800
Message-ID: <20261207064142.1590339-3-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
References: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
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
X-ClientProxiedBy: SHCAS01.spreadtrum.com (10.0.1.201) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL:SHSQR01.spreadtrum.com 6B76gBFU003789
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796625756;
	bh=88HjqV2Q3jFcssJ/UXOzSFOwKyT9RcG60cr6PQnxaKI=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=vgKhvHpgpNouNnlRiY7upUYS5qRjtSX8U77eWlzFfWWWwvAx+HiNxyXGvIzPzfnhQ
	 rTHZDgfLD1eFpncaxcf0eBMrfJLT7TFeS/AALkCxMCrZdOK+mq5IVT3poK0UiwY0ie
	 2rOVu/j8auT0AgMDrLH+N1hmj3HTY1+Xvs/nsG9uPkGweheufR5IZkBkSBcaYJg/BV
	 N32jweZ4LTSGXty2+EHKkOU/o/FnzBz2eEAUCLFdRaIHgUlxZeWgMYG0przWML8kuN
	 lkNkrxEh4J+sE5zg7xIkNGVyeOcB6vT6FH/8RZqsXV7s5YXNfIx8PZGXu86tWtWszy
	 FuvUAWDVbOfXQ==

f2fs_invalidate_folio() used to be shared by the data, meta, node and
compress-cache address spaces. The inode number check at the entry
distinguished data inodes from meta/node inodes, and the
partial-invalidation guard before folio_cancel_dirty()/ffs_detach_free()
kept those address spaces from dropping their folio state when only
parts of a folio were invalidated.

The meta and node page caches have since been replaced by internal
block caches, and the compress cache stopped using this callback when
it switched to the cache implementation. f2fs_dblock_aops is now the
only caller of the callback. Its folios always belong to regular data
inodes, so the inode number check is always true, and a partial
invalidation always returns from the subpage-state branch before
reaching the tail of the function.

Drop both stale checks. No behavior changes for the current callers.

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/data.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 8f3c39a342e0..14822d560424 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5883,8 +5883,7 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 	struct inode *inode = folio->mapping->host;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
-	if (inode->i_ino >= F2FS_ROOT_INO(sbi) &&
-				(offset || length != folio_size(folio))) {
+	if (offset || length != folio_size(folio)) {
 		size_t clear_start = round_up(offset, F2FS_BLKSIZE(sbi));
 		size_t clear_end = round_down(offset + length, F2FS_BLKSIZE(sbi));
 		size_t clear_length;
@@ -5927,9 +5926,6 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 		f2fs_remove_dirty_inode(inode);
 	}
 
-	if (offset || length != folio_size(folio))
-		return;
-
 	folio_cancel_dirty(folio);
 	ffs_detach_free(folio);
 }
-- 
2.43.0

