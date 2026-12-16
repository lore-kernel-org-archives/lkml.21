Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400088;
	b=Yf8+vUrm1bGLopF/g8lUhOXX7tWViuKYz+ZObPFD7VdbRYvb+W7+h/LOXFDszUz6T1fb
	 ftmZbY9hfpBkduMSsacZfaKIaB1uyMLkZCLcwR0iA59lXK5SMPT4mJ2bs+4DnbOqYB7Dd
	 ix89RTziEZI68ngWlt7eoGy+yNh20+33Up6EfjiU7asiFkk9vzMdVcOkle/3l/uMTSufs
	 Os45XXFKxDmk96VbaPw7LsSn1LSIaPNPDw6OuI3OPUAl4g9DxCJxXGk+IwWjA3hFj7vd+
	 2PLyA1R3lCy2NU5xIFhvPHgzF0YSBVYHxCfSfvo7EVMdb072LNRAmsbVFIKOZ2XPYJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400088;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-MAIL:
	 DKIM-Signature;
	bh=2h9zsKfvQc4EMjrhS+CYmOADdn9+r4/5yaslej3tYPE=;
	b=TQ37sgqhHhyzEvVeAXp8fBuwZeKFQ65+uVLGz/meIj9i6xJidARlhgirN8WA+q51CK2r
	 INdu9xMw2ZKYWh7JJgGrrufU0yK+/BCpCUchnAVp+6B1b4M1hD2im2HYzxvK1OzItmPWO
	 qHhJJ9XbhhzX/3Qn2m+mqLimw/IJRtlesezgGKLDrpz9DSB+/XjZYnkQZ6nAIntSCP6Wa
	 8uYMZ5REciKVy8ct3fcXO/FsPOIQqrug3oBlySiMWdTcAapHPFOYGrINHQ2QKtvCYy9bb
	 56hJxNyqd0u86c3JZs7srKI53Jyo7LFyomV/86ftTT+VhCpMk36jN67HxS87bv5Hevw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=bpu2NySK;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0D4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=bpu2NySK
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6BG5l2Xa016412
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 16 Dec 2026 13:47:02 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jq2wJ1pdPz1VVX;
	Wed, 16 Dec 2026 13:46:24 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Wed, 16 Dec 2026 13:47:01 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH] f2fs: fix LFS remount failure with ipu_policy=NOCACHE
Date: Wed, 16 Dec 2026 13:46:27 +0800
Message-ID: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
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
X-MAIL:SHSQR01.spreadtrum.com 6BG5l2Xa016412
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1797400037;
	bh=2h9zsKfvQc4EMjrhS+CYmOADdn9+r4/5yaslej3tYPE=;
	h=From:To:CC:Subject:Date;
	b=bpu2NySKjD3peW/VpZgbnkI2H+iFiyD+0r01KR8oRm0WV29rNKN14kINJsaZV9V8t
	 uqXS1Jy1lGlhGB+pEjKo7gD1YiPq/zJo3b3DhJaAXJkuQlAtYba5e/J4VGMSMNJEYW
	 qUc0axR1GNPkgxmg3Eh6zvuHa4UsLOo7+Z49eHQXsB48vmV0D0vSYPlLhzMQFIREhP
	 3216V7qbH8roW6DFXFpgdVs4G2HpRPa767dkw+wJ9ij6vhs2rp2xGx1uQX59xuL2s9
	 sZEtD80AI7bblQBGV991f/gW7vrE2HHIrh2kzPmnC9cxLFp4amNK9Kof1EcWjkRUd3
	 d2fIcxocsZ+bg==

commit ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
allowed ipu_policy = BIT(F2FS_IPU_NOCACHE) to be set via sysfs in LFS
mode, as NOCACHE is only a modifier that disables the IPU bio cache:
in-place updates of a pinned file are done regardless of ipu_policy,
and the NOCACHE bit itself triggers no IPU.

However, the remount check still assumes any non-zero ipu_policy means
IPU is enabled in LFS mode. As a result, every remount (e.g. ro <-> rw)
fails with "LFS is not compatible with IPU" after setting the policy:

  mount -o mode=lfs /dev/sdX /mnt
  echo 64 > /sys/fs/f2fs/sdX/ipu_policy
  mount -o remount /mnt

Check the policy bits that can actually trigger IPU instead, so that
a policy consisting of only F2FS_IPU_NOCACHE passes remount, matching
the sysfs rule.

Fixes: ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 830142e1a8ce..c8ed294ed74c 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1839,7 +1839,8 @@ static int f2fs_sanity_check_options(struct f2fs_sb_info *sbi, bool remount)
 		return -EINVAL;
 	}
 #endif
-	if (f2fs_lfs_mode(sbi) && !IS_F2FS_IPU_DISABLE(sbi)) {
+	if (f2fs_lfs_mode(sbi) &&
+	    (SM_I(sbi)->ipu_policy & ~BIT(F2FS_IPU_NOCACHE))) {
 		f2fs_warn(sbi, "LFS is not compatible with IPU");
 		return -EINVAL;
 	}
-- 
2.43.0

