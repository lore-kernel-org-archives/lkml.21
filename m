Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797044873;
	b=nI4MJPP2UpWYJe/Nrx7h/OYKIGZ7WfZrCw2EyZakP7lEXtN8QmidY6heKCg0oG0sumub
	 OGAaAGyaWMAXmRCApbVd+ktjgxG0Of83R0/0VTuJrE2Lc8mgN5u76zKsfGP5IUtoI2Igb
	 atZ7euROkuc3L07MJ9PhKNu7E853dH7F431cd2clwkpbxy5LfftYz2ddAULxcss5Oqdrp
	 pTt3ACW+s3uP28nKFZVWFlv98D4l0kKgHpqUiRAvbEv/oq9P9xfoyhxmcWeDioyN7YJAM
	 E1irWCLzdEDEt6ulfR9uPxKur8Xp9FfmCv1uKoVbegCXvWd3N8tdnTNa4q8mlm3pIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fdlAGa9UtpzxnXIth+pO/XgUEVtBbpqjWSQmNh6ugbU=;
	b=dDePXLHMlvG0U6Vx4rsIsLzM3n76tjb6eLP40Q0X6yn7M6YPW2i91HZg4i70zDy/wpQ2
	 WNEXGPf9g7jl5z2Yb0Xic9/b6rq+XuZaeNO1IWf+dwLWI6zh/zRESg5gT+rcwDVwFBjLH
	 t0iHkCUYY+uu9aC2PjfcBC8hbTo1uPi7rgK2xTJfEpaZsw9SpUN97uDhe/H7t2YKFfHs3
	 m9fFJOB5T1fop7bS9Fp8ddEYL9pj94VmzDOnXtUOQNIqQYRXl66G3l9gj2iACCkmYr7zW
	 lqdE1woTWE+fuu6vFXYp3SLAJcTvL8ZVzivIynIGq6Sg7JPnc0PxBiPFJ6L6Yow/j4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NyjfNNCO;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9AC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NyjfNNCO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fd
	lAGa9UtpzxnXIth+pO/XgUEVtBbpqjWSQmNh6ugbU=; b=NyjfNNCOBlzUE/7Nyu
	JFGzo6P0xTSU/1k0NE6Ej3k1FCHrA38Q/IrFOvHsY9gS8TIbI+6aUMvIZ0hIfkdj
	ntEXKFdj9KrugCyEJeGG2yUGKznxQU3HAiNvJAAOqETH86rXKZnOFPNlSTBtPTvg
	+01/LlPBUwKmysZVu9Xe+8Myc=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA37yVXuhxrd0_bLQ--.9795S2;
	Sat, 12 Dec 2026 11:07:03 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [PATCH] exfat: hash the full i_pos in the inode hash
Date: Sat, 12 Dec 2026 11:06:53 +0800
Message-ID: <20261212030653.176419-1-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PigvCgA37yVXuhxrd0_bLQ--.9795S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7JrWxWF1fXw13tw45ur4DJwb_yoW8Jr4kp3
	yrKw18Gr4kXayDW3Wvg3Wqq345uas7Ww4UJr1xJrWYyFZ8tr4IyF9F934F9ryxJw4ruryj
	qFW5Kw429wnxurUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jn9N3UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC2xelQ2sculel+gAA3v

From: Chi Zhiling <chizhiling@kylinos.cn>

exfat_hash() passes the 64-bit i_pos to hash_32(), which takes a u32
and therefore drops the cluster number.  i_pos is built as
(cluster << 32) | entry, where entry is the in-cluster directory entry
index, so 512-byte clusters only produce 16 distinct hash values and
4 KiB clusters 128, leaving most of the 256 buckets unused.

Use hash_64() so that both the cluster number and the in-cluster
entry index contribute to bucket selection. On a 512-byte-cluster
volume with 16,000 files and a cold inode cache, du -sh drops from
338 ms to 68 ms.

Fixes: 5f2aa075070c ("exfat: add inode operations")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---
 fs/exfat/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/exfat/inode.c b/fs/exfat/inode.c
index a2600be74cdb..d2e9957531d2 100644
--- a/fs/exfat/inode.c
+++ b/fs/exfat/inode.c
@@ -312,7 +312,7 @@ static const struct address_space_operations exfat_aops = {
 
 static inline unsigned long exfat_hash(loff_t i_pos)
 {
-	return hash_32(i_pos, EXFAT_HASH_BITS);
+	return hash_64(i_pos, EXFAT_HASH_BITS);
 }
 
 void exfat_hash_inode(struct inode *inode, loff_t i_pos)
-- 
2.53.0

