Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009596;
	b=Xc1Wb3R0gMx1nhmmDd/ij7yvRccuqQh/it1iwRtAZ5QP4Pu658ulRv7xwUssa3ZBPJ0m
	 8lGSvCfGA4h+NeJvQYkvDvitPktI5asQLNIjv2G793Ur/oCRZ6w9BbyyZ2mR3LOIDLlb8
	 KGQwifFk3Bf8DDdDL+V5XOrtrNo9wZUwOV66QNUE4uGE5kxRDnWGW+B2YIVS1UzNLRrK5
	 tLw8MWYt8JJnf3UDFT2l7syyabHV0VjHisAFOZcicLhUvhbSQiCIox4j0seraMxnMUhMu
	 f2GL2gfoihR28xOgwpp5IDldIila55oLgozC9Kg/7qFEPZfnOKTXGPAbHHVNb/W1mJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009596;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=;
	b=hHNykmxLmEEdV88wjyK+6dKLt1JgSkBtyb7dV7vSjmuQWmgN9snAKsiK7Kfv06UdNG5Q
	 ikQ/nI3fpVeHN2oYGaxxpKlWcCGZp8dkbrk0mr66IdBcMZ6kIPCdlzMRrRTAAj+N0fW9x
	 feRSsZ0YYHCdN42asxuCUOTWq6v03G9B2o3inSi9z6HH2DIICwWig4kZ7xdUBshEE5ukT
	 cSPpn2Z0ALK3W6YXdSHmXgvK4FpTllQfsQk11MXQftbvvt/yMxMdOkF+tBn5+cGaeFFaw
	 60IUkxsDjsmiLkvbzjK5sX+05Crhyx44jsNJ+Rbs415eS4HiKjsJt2hb6du27pCbC0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah30eXIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F562606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah30eXIj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798009595;
	b=SD+GyjpT+JIfzjjMdLn+SMjZu1KRxUGrJK2GZUywcsW24U+JB4xPJ1/YKnZWWf7tZL6H
	 GseWSjRjhXVMG3u9zrjWlDMdCMRFrwdfQwTni5MSnXVRhQ67kFpRriBC1VTkjZhLcXS/M
	 ip+fqKCbR+AQDetSEf3lUdFsELOTpNwpcWS4HkQ/idOSi7oWwaBZxYL17iVn6oYz7kAu5
	 kBgEke3BxV/jiVWBHCRtW+rsgqTtGmIeZ+g1zDOqXbyWHbXpvCZvukg8oi0KGAnsBJ/Eg
	 1O1IWYYTFAWN0ahqSWSxUODZk3OvzQ8AvWcU8I5u+j9qPQSj6ps6Fg9HDh1Brwav6BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798009595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=;
	b=d1oWrhJxBiz7qqPRUohtVdJok7umbuyOgUoZfkzJ3m1RveV3BlmO3n6PF2YYOE3YCSEY
	 qlX5FOrQ50vJlDQIlaNoAm6aM+P43lj1RqRjorF/yMs30C4UTYovtICSTHi1wcaO7zRr+
	 7oL7jcEnAUZ6DOnZJmgHbhCdEvrCih5RzZPgyniycRECeGLXhjRlnDmyHP1AkNl7RIeAn
	 nQypcRl1Ep2ZzY+8Ed1m83ZyTeWQkxn+fd1EN4wwrxCP76smS9BN8ziHhcgWcwY9Zr4gp
	 aYPKgFO64DG+vSybiFgBvypKDfK4Odr7J98mssAkd1l5LDNBEC7qLwMk2bnEvUGZE4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CCA01F000D9;
	Wed, 23 Dec 2026 07:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009595;
	bh=36BYXxmazQkBPVd+fXdB4DEXqtClqg+EOxF+aT9+nqA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ah30eXIjbQSE1KVnS/WpxsvW3UVKLeOByajgRkjTI63lYsRleSUX0zcrfAAmjVUEg
	 gPnxIIZOIK5YoXspY3ftAMLo5hOWZr/U5V+zlZjy+I7rxQDyW0ftoe7fdSz+tOvqTO
	 6DQKu2OPC7bus3EI4TLgbEGkE/xokckHyximu75AarCDqEvVk/SqOfG4RUt84upCeJ
	 crBavU2oaGvuHEakN2GDzfBN0fbPbULMl1PyPmaW3UhVKcMhriyCSsZ41k+a4INf5Z
	 JNOHIz7tlMjyNnTuKaIvj6RKgR+LvWecYzOJvLEHK1QbmSmeSwwmwU6ye/E4XaqFbV
	 BgYoQJaKGqbGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81DD356E40;
	Wed, 23 Dec 2026 07:06:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 16:06:33 +0900
Subject: [PATCH] f2fs: fix overflow in the background GC limits
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
X-B4-Tracking: v=1; b=H4sIAPhyK2sC/x3MQQqAIBBA0avErBvIkVx0lWhROtpAWWhEIN09a
 fkW/xfInIQzDE2BxLdkOWKFahuw6xwDo7hqoI6MItLoyWcMFjfZ5UJH2iw0L9xrgtqcib08/2+
 c3vcDRjNbh18AAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798009592; l=1882;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=dd3vMgmn/xnntZ2je4khoN9rI13TV3oHhywEciYzLGo=;
 b=5few2OZ0N5fMiM4ZWu10b8i8zQfJaWEuVV8HVZej+HsKQsl5ppgG9mFiiTECrw5Q1IJ/doJKR
 Yz2s6wPcE7RBKpauZ0kRb46djp05z4q8UTeCK+ehD7y94WUaHg0//Wb
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

limit_invalid_user_blocks() and limit_free_user_blocks() take 40% of a
block count. The product is computed in block_t, which is u32, and only
the result is cast to long. With 4 KiB blocks it wraps above about
410 GiB.

On a 1 TiB volume the first limit drops from 40% to about 8%, and the GC
thread can wake up too often. When the second limit wraps, the thread
can sleep too long even though there is a lot to reclaim.

Do the multiplication in 64 bits.

Fixes: a9841c4dbbdd ("f2fs: align data types between on-disk and in-memory block addresses")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
wait_ms chosen by the first background GC pass on a 1 TiB volume:

  34% of user blocks not valid: 30000 before, 60000 after
  44% of user blocks not valid: 60000 before, 30000 after

Tested in a QEMU guest on a memory-backed null_blk with the default GC
sleep times.
---
 fs/f2fs/gc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.h b/fs/f2fs/gc.h
index b015742fb..fdb4eda79 100644
--- a/fs/f2fs/gc.h
+++ b/fs/f2fs/gc.h
@@ -109,12 +109,12 @@ static inline block_t free_user_blocks(struct f2fs_sb_info *sbi)
 
 static inline block_t limit_invalid_user_blocks(block_t user_block_count)
 {
-	return (long)(user_block_count * LIMIT_INVALID_BLOCK) / 100;
+	return div_u64((u64)user_block_count * LIMIT_INVALID_BLOCK, 100);
 }
 
 static inline block_t limit_free_user_blocks(block_t reclaimable_user_blocks)
 {
-	return (long)(reclaimable_user_blocks * LIMIT_FREE_BLOCK) / 100;
+	return div_u64((u64)reclaimable_user_blocks * LIMIT_FREE_BLOCK, 100);
 }
 
 static inline void increase_sleep_time(struct f2fs_gc_kthread *gc_th,

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-gc-limit-d236b2abe532

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


