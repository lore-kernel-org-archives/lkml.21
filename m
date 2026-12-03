Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270781;
	b=FOaCeytV2R4Qq+lXpFbPalRUill0TgDQvk33z0edbZceK+DM500Al2YbTRutslkIOvIU
	 RYnnj6UDcETJI69knEy/g9AVowzie6QnWMOXVRkN9+tq4dxnI4DS6HQpv4muP0h/PZ7r+
	 ZvIYqOI1LZni4QkD+7LKAx9YBJ0KJS1G6Y9XZRGTKSbaLfJk1jKaQaLNDE9B2wElCbq3h
	 1yOVvrlSu1kfsfyH8eZL6RUYufAe51/nTikWvqaV1gjELTL1UCKvL7JbUz08ggCHiBfch
	 f8uT/Ruxm1Kv4O2e0uOkftsWmXSDDpvR/HlWefwbtWf6zsXQJMinyXl0yQ738GL3uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270781;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=TCrCoxYY83JCFS/k2H2GlWxIK+V2uU5mXMkJmdRM16M=;
	b=0gvly1+ltiIk0+v4RvC7+134G45jWyRRbjx4AK/MxussrjGu3cI+7+gV/jaiHMIr/Whg
	 X+GdAGJJ7W0yhIspXlbb93mIIivFpavdftf88sZeVyrqH2UDLFzCoqdAeQSADDLtmF8yh
	 9JmpOtdd92u47+JradTQpIMY1FZ0WstE+FnVIstt3tYfBPlVEP2PdmRrC5Bm7755HaJ/5
	 jmXJzA/eWN6+qG53xXTg5Ez8++yyNAiguC7R7aZxS+1+4KzkP1OcCCDITnkLjpsS4JuVX
	 s6QI0tVIJJQa0Rzq+m+dwxats/ndtzECJHkOi8gMmmN0LxUUntmaobCTDASXUHPb/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SDGFAl44;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07DF606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07DF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SDGFAl44
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=TC
	rCoxYY83JCFS/k2H2GlWxIK+V2uU5mXMkJmdRM16M=; b=SDGFAl44ps6x2Uay2/
	7K2Jhk5UhxgvE01FrXO8m+DffpXIHMeVH+0/o12igxuzJqKdWK8WzXzGZkZVNE2n
	pWntjx9REQf15dpmMLvWzkZO+DUeFYLiM7fGC/J13jRALMgkV6SxXZn4J8I18Y7C
	6njQQeGw+AAyNbG3JBLYUV9+E=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S7;
	Thu, 03 Dec 2026 12:06:07 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 05/13] ntfs: preserve delalloc reservations when allocating holes
Date: Thu,  3 Dec 2026 12:03:44 +0800
Message-ID: <20261203040352.1161120-6-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7GFyfGFWUGFW8tF1kXry8Grg_yoW8JrWkpF
	WIkryftanrWr47JwsFk3Z5ZayfWaykKa15KF4DXr12vwnxJ3WaqF1Utr40qryrtFyfJr4U
	Xr4j93y7ua43ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q-Ej2sQ6q9BLAAA3+

From: Baolin Liu <liubaolin@kylinos.cn>

ntfs_attr_map_cluster() always tells the cluster allocator to consume a
delayed-allocation reservation, including when allocating holes for direct
writes or page_mkwrite. This bypasses the space reserved for buffered
writes and releases reservations that belong to those writes.

On an order-0 kernel, buffering 1 MiB to one file and filling the volume
through direct writes to another makes the buffered file's fsync fail
with ENOSPC and loses data.

Consume a reservation only for LCN_DELALLOC runs. Hole allocations must
respect outstanding reservations.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 17854043b716..ea3a477c0061 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5488,7 +5488,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	}
 
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+			false, true, lcn == LCN_DELALLOC);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

