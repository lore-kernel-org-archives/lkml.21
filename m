Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957582;
	b=BZOvT3o2I4WrRUAUPYqCzDv3hMwMGPGCHEfU5nynAxkFs628/CQsmtGLZQxMFtc8CFXO
	 jd+Q55wah2GBwfl3q9b8940dg9e5YM2TzlROgnxH3CIq48f/XRo2EvNf7MV8rEbmaeRC4
	 NyxuQitmW4iwfjGS4LAljeyyg40wzKFMBi42oPFn1LS39Y0FB0CbBlpZf+Y6u0jaNAX7b
	 9aHvhRuwlP8hsVKSOOBHBm51rLvzs6QRthDoaoPmyq7+RUYUVr7PniUziYT9TMyWEn9Y1
	 n4/5F7gojRxVV5KVzyY+SCTDy2DPR4hpuMMmTBr8vEe0OwahFA7LuYFSjteULVTaAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957582;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-MAIL:DKIM-Signature;
	bh=e5KkBbNkjqehypfNCoZnb2fqPmuKEbdiJk3uJUbtgng=;
	b=GQopHkSEwhZTqrUq4jtVliLmdOfbmsDW+Cc9yiJt1UK8zrHLZE2BXgUw8YFbNUqiBZYK
	 yY/xMAHvkRV3PkNeOvp1DeqDEjm1zPQz5Ljb6FKxEoIn1lGPyNH/KXmt8jququPhAW4i9
	 QQ8U6r9XBVn/Ctm3f49CVaj4p7Zv8sw3Ufc8eyetQxd/odq0vjArm65la3tZrgkwb3Cpn
	 dQjdjSEqP4kBvK6Gu9s6XBt5krWWE7NrThOwG2hUWfs/Pe88IhcMcoZjw0jW3QAPAccKw
	 wQA5SefX12Zv0zZD2DS44k3ZJ1mOOoCKIxU2n4/4CpqCdnScOyUSAZoRDByX15V6VYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=gdo9Kbhf;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E791606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E791606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=gdo9Kbhf
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6BB2qJUj034242
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 11 Dec 2026 10:52:19 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jlvHC69mKz1VVX;
	Fri, 11 Dec 2026 10:51:51 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 11 Dec 2026 10:52:18 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH v2 3/3] f2fs: simplify f2fs_invalidate_folio()
Date: Fri, 11 Dec 2026 10:51:57 +0800
Message-ID: <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6BB2qJUj034242
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796957556;
	bh=e5KkBbNkjqehypfNCoZnb2fqPmuKEbdiJk3uJUbtgng=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=gdo9KbhfNolCNaOPDBdoA/aLzDpnfF1cS9W8KNByKAq50BCtWnCJd/p9Q0yd0MsBr
	 ESNcooSz9cRTyPMagZ7g4zBxaiyUgCSe/63PujusHY7kWkSzb5lLYjyQGlYrjTABD1
	 Tx3jRwEcUJPqNr/E+xtZS97AAyRkCpojWeZ0RNOxvS97XpxkZQycOF9T7bOceI3ucK
	 269N2KbDyRrzpElYfu/rDzELacNDK+dLa/9izLSomnIz9PQulV77MYhr/WeptH6DUx
	 e3sA0KZgfFIrODPAPYli4ZJV3czHSsLt71oxwU7od4k8u6qo6W5utfXl2bNBc6gwx3
	 0y3NUjR4qWbJw==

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
v2: no change
---
 fs/f2fs/data.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index d52702efc0eb..bc42e9e1015d 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5903,8 +5903,7 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 	struct inode *inode = folio->mapping->host;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
-	if (inode->i_ino >= F2FS_ROOT_INO(sbi) &&
-				(offset || length != folio_size(folio))) {
+	if (offset || length != folio_size(folio)) {
 		size_t clear_start = round_up(offset, F2FS_BLKSIZE(sbi));
 		size_t clear_end = round_down(offset + length, F2FS_BLKSIZE(sbi));
 		size_t clear_length;
@@ -5947,9 +5946,6 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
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

