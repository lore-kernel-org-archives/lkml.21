Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625776;
	b=d7JibR+dKtyVcNmjRuPGmpwSX1LAiNIXqPH37KAcqTl2UdYtb5OmDvoyqbFR9fUs+oih
	 UsgvrMKunQ/BKM+GvSnL8x25y9Uj+OSdtxaf6iU4yVSIPDOWHRYXxmIf1+SgK+pZR7Fmh
	 SpkQpPnaMZJfBcurgNe1l3OwVH5lNbjC0XxM0QhWE1n+80sClx4ZD6W6NuwDTYb8+kji8
	 2JnZKSor1gJbyXyavEw+T5sh35bo9iDcfjGFyBbpPlTzuzCRl2Wpiz25rv9gQZtTJ+M8+
	 DB6ZyCk1fS5/D8rmMW1KRcb9waB+oYJC83hFpCK1p25c8MiSUcTRZ/f1gDuiLJ7bEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625776;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-MAIL:DKIM-Signature;
	bh=/jJDnq4wqRC7CUB0lb5eqY+3sdlda0lwLnxUDWIu84k=;
	b=DQe2XG0GmXJnMs6kzcyBwK4OiMx/RNyHlbFhxyj0JJnSz6FxusSMuwEIhlEkp98///Hm
	 ZUc0pR08xdK+xaopFTNv2EBWzHOkGfQA3xwzygQJNs86zvpWY5ZhQhzXJq39XRWIGEcc0
	 hfzKBLgjdRCrtUqBbV8AdHOdETG6rD12LBbakdvTF5QV9H2w1IIOOY+MzhVZbiVUtGDGN
	 +rxPqOK0M1DpHfCDzj7X82c45OoIM0JESSi1nSJrsSfR/3LznBopU5l/iTHZO+ZvAWvIt
	 agXl3Ux9WlgkawUBEc6gi8fyTfFUt5jHHZ6rBtNdViKNm8tvS/6SolM2ONo2V07G7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b="bQNdu/AN";
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16297606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16297606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=bQNdu/AN
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B76g6tT002761
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 14:42:07 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjXZM3Vcbz1VVX;
	Mon,  7 Dec 2026 14:41:47 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 14:42:06 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH 2/3] f2fs: fix atomic block accounting on write retry
Date: Mon, 7 Dec 2026 14:41:41 +0800
Message-ID: <20261207064142.1590339-2-zhiguo.niu@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B76g6tT002761
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796625748;
	bh=/jJDnq4wqRC7CUB0lb5eqY+3sdlda0lwLnxUDWIu84k=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=bQNdu/ANrM7qEy7qxJct/TYtF0f8duY6eM6JRxr912fwPeA9FmD1djh98iWJaqa7/
	 gVcDeXEOgRQnyRpef+tyWaJuCWJzzg4EKGRMyFNYKYoxjH7kSZJv+nByaNR6ZfsUbW
	 QwjL8LUqVFt61bEJjXERxGOzPRXefrFk/Q5epzk+6IblxWnniZp8o+Kp1dRknhfEuR
	 pfwjLoEBywa9LJBEKDw07KqAQBM37+vluYFqwmC9EVb/2Svt0htc+sQtfUNr76zpE6
	 U1GMhqIAuAhKqfTB0K6d9oXkXsu1Bgxk4AuTX9xEzafOOLLbzHGQ7k8zINn0QLpGud
	 U3NUSk6xLAiSw==

A short copy on a non-uptodate large folio makes f2fs_write_end()
return zero copied bytes. generic_perform_write() then calls
f2fs_write_begin() again for the same append position. Since retried is
a local variable, the new call resets it to false, so the append fast
path skips the COW lookup and accounts the existing reservation again.

The simplified failing flow is:

generic_perform_write()
  f2fs_write_begin()
    prepare_atomic_write_begin(retried=false)
      __reserve_data_block()
      inc_atomic_write_cnt()          /* first reservation */
  copy_folio_from_iter_atomic()       /* short copy */
  f2fs_write_end(copied=0)
  f2fs_write_begin()                  /* retried=false again */
    prepare_atomic_write_begin(retried=false)
      __reserve_data_block()          /* existing NEW_ADDR */
      inc_atomic_write_cnt()          /* counted twice */

The COW block is reserved only once, but atomic_write_cnt and
current_atomic_write are incremented twice, inflating the committed or
revoked atomic block statistics later.

Always look up the COW inode before reserving and accounting an atomic
block. An existing NEW_ADDR now sets cow_has_reserved_block for both
internal retries and retries from generic_perform_write(). Remove the
retried variable, which is no longer needed.

Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Fixes: 8ac2add73d76 ("f2fs: support atomic file large folios buffered write")
Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/data.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..8f3c39a342e0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5341,8 +5341,7 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
 
 static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 			struct inode *inode, pgoff_t index,
-			block_t *blk_addr, bool *node_changed,
-			bool check_reserved)
+			block_t *blk_addr, bool *node_changed)
 {
 	struct inode *cow_inode = F2FS_I(inode)->cow_inode;
 	int err = 0;
@@ -5350,14 +5349,6 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 	bool cow_has_reserved_block = false;
 	bool append = F2FS_BLK_TO_BYTES(sbi, index) >= i_size_read(inode);
 
-	/*
-	 * On the first attempt, an append write can skip the COW lookup and
-	 * reserve directly.  On retry, check the COW block first so the same
-	 * block is not reserved and accounted twice.
-	 */
-	if (append && !check_reserved)
-		goto reserve_block;
-
 	/* Look for the block in COW inode first */
 	err = __find_data_block(cow_inode, index, blk_addr);
 	if (err)
@@ -5545,7 +5536,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
 
 static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		struct address_space *mapping, struct folio *folio, loff_t pos,
-		unsigned int len, bool retried)
+		unsigned int len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	size_t ori_off = offset_in_folio(folio, pos);
@@ -5571,8 +5562,7 @@ static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		size_t off = f2fs_folio_byte_offset(sbi, folio, index);
 
 		err = prepare_atomic_write_begin(sbi, inode, index,
-						&blkaddr, &node_changed,
-						retried);
+						&blkaddr, &node_changed);
 		if (err)
 			return err;
 
@@ -5629,7 +5619,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	struct folio *folio;
 	pgoff_t index = pos >> PAGE_SHIFT;
 	bool need_balance = false;
-	bool retried = false;
 	block_t blkaddr = NULL_ADDR;
 	fgf_t fgp = FGP_LOCK | FGP_WRITE | FGP_CREAT;
 	unsigned int blen;
@@ -5733,13 +5722,13 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 
 	if (f2fs_is_atomic_file(inode) && !f2fs_is_multiblock_folio(sbi, folio)) {
 		err = prepare_atomic_write_begin(sbi, inode, folio->index,
-					&blkaddr, &need_balance, retried);
+					&blkaddr, &need_balance);
 	} else if (!f2fs_is_multiblock_folio(sbi, folio)) {
 		err = prepare_write_begin(sbi, folio, pos, blen,
 					&blkaddr, &need_balance);
 	} else if (f2fs_is_atomic_file(inode)) {
 		err = prepare_large_folio_atomic_write_begin(inode,
-					mapping, folio, pos, len, retried);
+					mapping, folio, pos, len);
 	} else {
 		err = prepare_large_folio_write_begin(inode, folio, pos, blen,
 				false,
@@ -5748,7 +5737,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	}
 	if (err) {
 		if (err == -EAGAIN) {
-			retried = true;
 			f2fs_folio_put(folio, true);
 			goto repeat;
 		}
@@ -5756,7 +5744,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	}
 
 	if (f2fs_balance_fs_folio_locked(folio, mapping, need_balance)) {
-		retried = true;
 		f2fs_folio_put(folio, true);
 		goto repeat;
 	}
-- 
2.43.0

