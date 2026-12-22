Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938212;
	b=r1fMkcvCFK2O/0hr3yji48FmqwTXHzhDTg3gTpOYWRJzHPMFFmySo0r3czqL1sCj1z91
	 YQNhNK7v+QbJwSftT7FhzjOMtbiU5N9pwnJaoBD+cvspQ1TGlMgaY9tyz0OhHIfkXtN/z
	 8mIYOCo16dAhjuDyeEQYepglmcbQ4+DjYC2kG9k3+gjRxWO+M7/sL42vjZdlv/hEDf9RI
	 ZnoubrESWI64pZodd0NRkxJTAJiIZPc5EHP1+1kYI+/LCCHxYEBcexXTiScjBO5WEe6Ip
	 Xx6QilN2RJ4ofq0BjWM48BIi2z3aBFrCR2+wi6bDMP8nRKUlPJ1SRRLuaAM3RCyLwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vOYA2dregQDR5TtEcPWK476roiOttZ7NwDQoyVfpV4E=;
	b=GvWxJSEQq3keFWsrRRfOfU5ZWOztUiyqEotF/myoSd4bKE16h5qeX0I17pEMnkEq8IVw
	 weComjL6NuU6nu2uXWhuYKofbtxqWxTAq7mHM0thbj8/68ufGwOy1xMIB1oVgETWeHIWd
	 WnbDxiTHJihGuJyWr7ywCXiI4v95/hSHQXvncpNoN8XQwi0oump+nykBsZfCjBVvJ8v8G
	 QVH2GGcQ/hCbq7DB/ISXjZJ5AH5/W3sfh2bsjH04VSTdCyp0u5kP/loEWih6f+9tnimdd
	 cC8QonDKpufHJVK28yAmOVPxcyMbk7xxNPwLNL27ULPKocvbr0Mar6zjKR+dl9z2WDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="ena/pxAh";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025C4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ena/pxAh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vO
	YA2dregQDR5TtEcPWK476roiOttZ7NwDQoyVfpV4E=; b=ena/pxAh96aGcneSuz
	r35efAkiAeF8eRAbkn7XM9w58DbqORlArlWj3gpANE2nVn18GoX/oTUcWDLKepy6
	jraL/8veHfdgw0wb2TDbXgLRYCG9Yq3EJIg5aGaip6onUuKchYUX+yBjq5VzNr6x
	G+CcyUsOJRFxb+Gb/4ebNmZTo=
Received: from shaos.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3f40LXCprj5KjLw--.5520S2;
	Tue, 22 Dec 2026 19:16:27 +0800 (CST)
From: shaos <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Shawn Shao <shawnq1@163.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] exfat: skip vendor extensions when freeing clusters
Date: Tue, 22 Dec 2026 11:16:26 +0000
Message-Id: <20261222111626.216745-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PCgvCgD3f40LXCprj5KjLw--.5520S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr18Aw1Dtw4UZrW3trWrXwb_yoW8ury3pF
	s5K3WrGr1rWa45Aw4kZ3WUG34Yka1fWF4YkFyUK3409FZxtF10kr92kas8ZFykurs5K3ZY
	qrWYqa1rZrsxA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pigTmsUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0At+jGsqXAvL-QAA3J

From: Shawn Shao <shawnq1@163.com>

exfat_free_benign_secondary_clusters() interprets fields in a benign
secondary entry as a cluster number and size when AllocationPossible is
set. A malformed Vendor Extension with AllocationPossible set is also
classified as a benign secondary. The AllocationPossible check alone
cannot establish that the entry contains allocation fields: a Vendor
Extension payload does not describe a cluster allocation, but its fields
can be interpreted as a cluster and size and clear unrelated bitmap bits
when the entry set is removed.

Return early for Vendor Extension entries in the cluster-freeing helper.
This keeps the protection at the point that interprets the allocation
fields and preserves the existing handling of other benign secondary
entries.

Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Move the Vendor Extension type check into
  exfat_free_benign_secondary_clusters(), as requested.
- Keep the existing AllocationPossible, start-cluster, and size checks.

Tested: Full x86_64 KUnit-enabled bzImage build. The crafted-image QEMU
trigger preserved the original file contents after entry removal,
replacement allocation, and remount. The control mode reported CONTROL
PASS. Both guests halted after completion; QEMU returned 124 because ACPI
was disabled.

 fs/exfat/dir.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebda..f9cce89970eb8 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -467,7 +467,8 @@ static void exfat_free_benign_secondary_clusters(struct inode *inode,
 	u64 size = le64_to_cpu(ep->dentry.generic_secondary.size);
 	unsigned char flags = ep->dentry.generic_secondary.flags;
 
-	if (!(flags & ALLOC_POSSIBLE) || !start_clu || !size)
+	if (ep->type == EXFAT_VENDOR_EXT ||
+	    !(flags & ALLOC_POSSIBLE) || !start_clu || !size)
 		return;
 
 	exfat_chain_set(&dir, start_clu,

