Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191752;
	b=QbF9ssxxnUGPRF+fi90bVnOqh8GYjXxpndWKKrzcZPE1htd+C4M2pZ7oA+K6xDBA3Ij+
	 /mHiBJC/Bd4rPOH8OlAMSmDQmFZRHTmlj8wF6PHnPeTSBAEDtnwfw2ZUF6mLGQWuXkS6Q
	 ZCttmOD6dJrSQ26Jas/3LZzKeV1Z9FRkcH+DVAr7edmz7/AQeSNQsRgL/AIPNDBm0VYaJ
	 zlHtTs+o/Wam4i+cMAPydcgjH4XBGU90c676C1iB1udEXSXpdogChe3W9bYI3PEkscrBk
	 t1T0hX/j09iU+eQxDVJub3k6JZsUlgntcG9v5kCmtzyMhhM3O5SkCw/sQZMYR+4XvGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191752;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=68ymNJNAGM8fLVBtqYGgnllUWRRO+jLLjznTFweBPPg=;
	b=HTAFzEU1/ZU+kBLLoRaGlQqCDDv3vZySLYjUGoPNDb9BJD3SvGnBKu8OMRE+1z8m62EK
	 +vfJLtYvXxIsZZzrOe14wm4jKU/wCXNBnDY4vVYZHpWBv3Sbg+5m9fuUgbyyFSVTMqj6i
	 ytcEn5QhggrmeFiasOdlCozU1GvyYsUPF7Ob8YZjXPypLQVFT+BN8loTKTH6PZG23lJot
	 7eGmiAt6jnhPcIatMvQJZDiHmrHUH5to6Q76Gh3Mr6AoYcutLCicw/nLDinwCkx9IEc9B
	 4i6aeFHoQzTHzOWshEpiwW0UPbga4vibvMljBNRFVA3beaTzJ7GVDIn4tPUgrvVWKYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mRuZ+tP3;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C97E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C97E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mRuZ+tP3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=68
	ymNJNAGM8fLVBtqYGgnllUWRRO+jLLjznTFweBPPg=; b=mRuZ+tP3kD1Y3H4fq0
	fF32X1q1kPU38GwE2vi1LZjrM8qBAAvkbWx4zAel46eirvhbQgVu0321ha01vCKk
	rR3G5o1KuGPYe92GV3C/XlUciSmU4sgjrCGj5L6zhLOK0l2Nyvf/vSz9QUybRdzD
	5aHwxjgJNxB+SmD/OReFk8dQw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgB386LhtQ9r1eeKJQ--.59150S2;
	Wed, 02 Dec 2026 14:08:35 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: brauner@kernel.org,
	dlemoal@kernel.org,
	jlayton@kernel.org,
	jack@suse.cz,
	chaosman@ontika.net,
	viro@zeniv.linux.org.uk,
	benquike@gmail.com,
	matthias.goergens@gmail.com
Cc: linux-kernel@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] qnx6: Release the MMI superblock buffer on mount failure
Date: Wed,  2 Dec 2026 14:08:32 +0800
Message-Id: <20261202060832.4082777-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgB386LhtQ9r1eeKJQ--.59150S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW8Cr45Gr17ZF48trW7twb_yoW8Xr1rpF
	sIkFWUWr4ktr18tay0gFn5Xa4ft3Z8uaykGF48Jws0vF1rXr40q348KrW7W3y8WrZ2gFyS
	qFWvkF129Fy5CFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piMGQDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gRFs2sPteS69AAA3n

qnx6_mmi_fill_super() stores the active superblock buffer in
qs->sb_buf after releasing the inactive buffer. If subsequent
validation or root setup fails, qnx6_fill_super() leaks the active
buffer because both local buffer pointers remain NULL.

Assign qs->sb_buf to bh1 after qnx6_mmi_fill_super() succeeds,
allowing the existing error path to release the active buffer
without introducing additional cleanup logic.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
I noticed that Hui Peng previously submitted a patch addressing the
same issue, but with a different fix. I think the fix can be done
in a simpler way with reusing the existing cleanup logic, so I submit
it separately.

Previous patch:
https://lore.kernel.org/all/20260930081947.511613-4-benquike@gmail.com/
---
 fs/qnx6/inode.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/inode.c b/fs/qnx6/inode.c
index 6de49333acad..81d74d32bac9 100644
--- a/fs/qnx6/inode.c
+++ b/fs/qnx6/inode.c
@@ -316,10 +316,11 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 
 	if (qs->s_mount_opt == QNX6_MOUNT_MMI_FS) {
 		sb1 = qnx6_mmi_fill_super(s, silent);
-		if (sb1)
-			goto mmi_success;
-		else
+		if (!sb1)
 			goto outnobh;
+
+		bh1 = qs->sb_buf;
+		goto mmi_success;
 	}
 	sbi = QNX6_SB(s);
 	sbi->s_bytesex = BYTESEX_LE;
-- 
2.25.1

