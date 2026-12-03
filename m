Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315939;
	b=yo/QX2s35o3lgC7fDXtuyEfEz8njzULTL5lshBNVvyJzPEs+SarIpCL1f+mfQoO/N61X
	 W728Vxzu8rYZQGnXnWJM7S6/wTOrCLq0X0aYgcKTR1TQNIBtcYGGXbiwiwTfbQF15DwO1
	 Tvy527G8mdzjOK7f/cyeVV/P0y2mfs8qMoCzjOX+qeOyyEIMDkDZqssA2IhY60ihRXXKp
	 /jyTiFy4oHmMk3zoOSIf2ewK50Qi6a+Ee0zQ6FQqF+vdFGssJYMbp/BEylqcx7KdNQuOS
	 Of3X+alAtl2Ou/djI4R7EgxRe15NCHywmPBoVomO54BCtDueqoaPp1n5401cuAiM7og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315939;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=arPHUrS/dP4Z7g1Pylv8fKq7c4RTsgRv8tgLBDT9aA0=;
	b=tlt46Ah1EhFZ/lMlixfbfyAmmq2Vel5rbh87Z2wU8pqHe4n9a/e/j+u4GQdofTOaKDWS
	 tgMTdJ3V3vJNOvYeJoNNUoj2wnvx1yhhu1y2hn3RQZ+xW78fnWq4ElSbmVAW1EWew+OFG
	 qiiI5dFYVKVFm7MAnEIDeSa7w/Ll8n+3SctxdxJ09LWXXj6DQSJekHhhJEMdNU+I2W1lN
	 S06lnoR3my3nEeEA9EAGdv4+NffdxYtn+Ng2a9oMEQtjVKrj9OpyW5z5ruZOS9s7sDpVR
	 gIuOflQAOVb0Iw0V/xGw0F0BpW0g5fVtZx3l9uGpAcI6/XQqmOsBVEj0Kwug1uAu8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=XUuacdo8;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=GnWI6NKe;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E4C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=XUuacdo8;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=GnWI6NKe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796315936;
	bh=dyocWP3c0f1rzbbP81R2RTniQUKrq00L2AgEQKTIuI4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=XUuacdo87GMM6s6y/MWw9E6DW4S3T748M/1PTFLQrGE/IKav6A/hWpX/BwxwZvDee
	 8bjWs6qt2Y/aNjCpkvAxuJlFBb1zfgK87hlS+zY+bMePWYlCyHKergVFnzS2fyTM5k
	 GzHJKK5EGRIw4xW8ax6lfAXtvPLPINUKzfqWkWAX3Q+beSq1kCwFsOW8pb0pJxwMc5
	 N1YDO5+l2N4ydHvCjRASfB1kUBM99VM4ydP4SAhrEZQaG2xQO8PBWJBIVvxGrY4bUz
	 SRPXQ5762UoJi2RvRyN3Hi5SGkVN5r37DJ3miryLuC7QjkY8HP2mpjWqotuDme1LsX
	 xhIL5UmNg0ALQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id ivVQ0A-6S8yroaw-ny0QwA
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:38:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796315936; bh=dyocWP3c0f1rzbbP81R2RTniQUKrq00L2AgEQKTIuI4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GnWI6NKeBIX7aXhgLIwbm7B4N0Rojcr722J/uc1dHIt+4EEFqMksmh8P/vFdm+C9Z
	 +GNZt3H9XBbbXvw49hdriNcBBPhCJdfrERnKIxCLuStJaMJicCER8gFx+KdqZKRk/6
	 pAKzUlVoPPUAZfhqUS+dj51kpl6g3ViOHNpk8uUq/7srIWr30ph8RS0KedV0YDY88m
	 FukxZAYnqZF++e2ISl+5Hoy3gNondpdxiVkm6Y5dE76/QpFZ9b67aZpAbiOoIgz6Kj
	 xVVQCHEf1WzHiLtstAcwqg0s2/Ey1LW12/cUbUSWo2so5ZYQRTTIPgy1QhvTSasDiv
	 m1y8+R3w7HVqQ==
X-Session-ID: 3ek41XvaShKJe8cQ3u7adg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iqb/KoMlFqJZ+HmrKqEq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 3ek41XvaShKJe8cQ3u7adg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:38:56 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Daeho Jeong <daehojeong@google.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: migrate all curseg types when reserving device alias
Date: Fri,  4 Dec 2026 01:38:56 +0900
Message-ID: <179621419306.2665116.9781888624264863839@skku.edu>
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

The device-alias reserve ioctl moves persistent current segments out of
the target range before reserving it, but leaves the in-memory ATGC
current segment in place. A subsequent ATGC allocation can then consume a
block that the ioctl has marked reserved and corrupt the SIT accounting.

Iterate through every current segment type, as free_segment_range() does,
so no active allocation cursor remains in the reserved range.

Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a two-device F2FS filesystem, places the ATGC
current segment on the secondary device, reserves that device as an alias,
and triggers another ATGC allocation. The mount and device-management
ioctls require root in the initial namespace.

The decoded trace is:

  WARNING: fs/f2fs/segment.c:2669 at update_sit_entry
  update_sit_entry (fs/f2fs/segment.c:2669)
  f2fs_reserve_device_alias (fs/f2fs/segment.c:2759)
  f2fs_ioc_reserve_dev_alias (fs/f2fs/file.c:3861)

With this patch, the reproducer completes without the warning on
fe6ff8d5d675. The patch also builds on the current F2FS tree at
b61a029304bb.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index c80dbbe76f8f..ebfe010fec43 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4111,7 +4111,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	f2fs_reset_gc_victim_resource(sbi, start, end);
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err)
 			goto out_gc_unlock;
