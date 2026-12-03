Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270784;
	b=h18pw8CMCetC6jiGq6RYFEJTcinHLW5rnfz7pcwnyzNNF85xg/QpdcMn1Snmt8uEBVUx
	 NZBZQRGz0Twr7NwZez8R32cquVdfhk2ADiryqIFpTase37zDTQ5n3UVWrAcbx4xcLBcnX
	 OjJGspB0cnR71TLW7nmH0HdzorSirZ0jJM9ckvZ1r4CgP8G6qDUz6fGU3/ohVtD4vk6yP
	 kA6ksWyKXdXXhRG6hkf/9cwwnUXDFs9Ufi1PI8fIJLPGkm4/TnhRrLps58EW6v6sTF6eM
	 bDfFqz2ZmyTreTogtpBjEzevXEQEG2NvtvHoVB59QAOyrHYoZoQjrFJ+gi4oCJIplFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270784;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=W+EO0LuZPGNkyWDZope6s24/b67xXfUbusE4GKJZ1os=;
	b=xCcRWg9olHEmno0VR3qIays0JlduqZ1mp+Bx94JvRSc/KwxOxj8E0MTkF/6N31nR0Lr5
	 VzaccNIAPrGS7lAtpeGaNx4JyEP4JDiI3efil1pX8B2SgAEs/OFdEXAqp/lDOvaFKri4t
	 L0ZW9tmCkF24ynbDXyrlUF+NmKWV0dwNBKc90tZWgytHTe+Oi6hpX7xB2vRAxqeUGcB+n
	 v4fOIba69RiO8gyZPjjXMsZmTukto5HViWY4Z3YxUYChlQYClu7bZ7QIybzYHDpHWAgfO
	 MejAaSU3ASK5uRWat3KVzldK1Uf2Cvz2i9bcRXijt23ByA4n1bZtwa5v2xsz9eR8bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FxuYd34J;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB933606A69F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB933606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FxuYd34J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W+
	EO0LuZPGNkyWDZope6s24/b67xXfUbusE4GKJZ1os=; b=FxuYd34J2hAe+ilsaO
	rYy55LnKHCQssYeHIWManfJ4S0QIkKimLW9NnSpRPeT2L4kwiwJuNTvjdCMhbMaA
	VVaGWyA0FalVt0i5G2acN0DAzlN/9iJlpG0xii/jHjo8rSBRGSHYEKc4y3ypKZ63
	859qh3Jc0wLubefFIhxabM/FE=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S9;
	Thu, 03 Dec 2026 12:06:08 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 07/13] ntfs: respect space reservations when writing compressed data
Date: Thu,  3 Dec 2026 12:03:46 +0800
Message-ID: <20261203040352.1161120-8-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S9
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF4kAry7tF4rAw15CF17ZFb_yoW8GF4Upr
	Z2k34kJan7Xr1UJw4qka1q9ayfuayfWrWUGw4vqw17ZFnxXFn2gF1Dtr1vqrW8AFWxJa1q
	vw4DCa47ua45ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jceOLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RDFkGsQ6rBBiwAA3H

From: Baolin Liu <liubaolin@kylinos.cn>

Compressed writes allocate clusters synchronously without reserving
delayed-allocation space. Passing is_dealloc=true nevertheless bypasses
the reservation check and releases dirty_clusters for space the writer
never reserved. This can consume space promised to buffered writes.

Use a normal data allocation for compressed writes. This preserves
outstanding reservations and will also respect the metadata reserve
added next, without changing compression-unit placement or the
contiguous-allocation requirement.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 8a60f5e13202..01582f64d4c2 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1403,8 +1403,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
+	/* Compressed writes allocate synchronously, without delalloc reservations. */
 	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
-			false, true, true);
+				 false, true, false);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

