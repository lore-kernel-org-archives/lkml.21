Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413804;
	b=z/rdlewMKgjg0iTFxpbXu4lnPHqXj3Z/bN88fqIYxB3sfVNtVuBQanWXhGFojC6t0kEg
	 FaQh/zz75Yr7AZ6BWCs5v4plxgBSOuA+ybGP58if5Czw60rKR8/AzA94JUgklQDyYjAv2
	 hcosfROlIki5xXvsbzDDjuunL4dsF5XHTUHWknM2NFz65nNg2FXZ9t9KHPHK9hEgB8Wuf
	 D/HG/j3/8jM8NWrOXJc63qI2Gk3PLDhvHs84ENh2M26UcItO2MPLutnadd27FDpyrksdR
	 XxEYnrhuIuRPFghSzmsOckNS23FeezvZBx/hA4s/Ek/HtZ+PSqXqB+CIF9mGp9tmMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413804;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MiC91vAqKPkEwNDofGi2PVKTBmm3KdnJKQpunikpHgI=;
	b=h+dedQn+WUknWMJwjBgPoVby86jZ+tq20vnPytV148SEtm2bAsuwOu7SZavE8zS9n4U0
	 91rOOba7e8PofOgOprWKuOrbZYuF5piAtjLR9rmKYxHdLiqZVn7dobF8UX7RshAYeJ5mh
	 d1NMwdx231sYJd6q+8ll2UYZG93s3LkU/J/RNJOaIdPc2MBA1XtixEaKPM8y2AJNcRLGE
	 fahK5oR0kp/CP9RdsMZF7R/ccPNB1MndVbkf+XdWKSSByMbZz6xEqmwCfOQM2KbAPs6mD
	 YcdfQ+FJqi+Y7Yh0EJ4bTA5K5Imfe7Al3H2Nx6qofEqikw8xr1AksdjkvAkU83OlYNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="qs/Ks7yo";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IiBTLHvj;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD63606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qs/Ks7yo;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IiBTLHvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796413795;
	bh=wCtId4pIYwh4j73F6d6qfGidyFRfaeuLV6kcP34ThGQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qs/Ks7yoEmo9o3hQ7FMi/VU7qkXaiqwSwk4qa2Ek4LNKfImWoKXIgxYE2qjydVUXp
	 wVEyGRDLZl9Dk0ST7vVt3tZPd1xvf9ktPCcU6TW3oimLnMC8kwpv2tMXZOKD/k8XPX
	 0jMBr4ddqsIXFHhipexYMfRW0VsoEJlfDjVFloxpyIL2ZJqSzF5XOz5n6LyZT9i2g8
	 M9MvSAirTQq52rM7ySVSpxR7MbSdPcCxjqfs7jPrR0B289Jv91bxhSncJZo1p4H2Hz
	 3Qb5Y/duwrTrixSW7eGATAV9d2Qa8jOL1xJH9oBj1zQDup0qJlCjktZnWTZG5heDPO
	 gG4hw/q+9ARpw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id LdJayl7AThyD9vFWW6XaBA
  for <linux-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 19:49:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796413795; bh=wCtId4pIYwh4j73F6d6qfGidyFRfaeuLV6kcP34ThGQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=IiBTLHvj6VGLUE+EB2tLTjzRcaFYEnkBY1Kz9H5kpRxctIIp338Yu8HVvNOYHdSh/
	 GUX5Z7irHgE6EOOu2v2x4l3DvubDobrWPDAPUOLEhsh/s41ERBCH6POaoqYWOe6/92
	 AvTWRpsD42UirNJP497RInNt5CpbHqOc512KDOO4cfoo1OgPKPpoM0lnWJ/0XtioC5
	 swzZtqEpcSqkOM5ryT25exsq72YxPjKaF1eQPRLzxgYDdsd7xWUcusEts8iUeBHsXJ
	 BRW61RtpT9K1FvaLXfnj09QfVuA6b8WdfJwlk8/qFk+YIpVCYjgJjKBv8a24vrUgeI
	 Q+Y4lA19XQtSw==
X-Session-ID: 9o0eL9k+RteK0B1cusmedg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Vqb/KqMlFqJZ+HmdaxKw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 9o0eL9k+RteK0B1cusmedg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 19:49:54 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Daeho Jeong <daehojeong@google.com>,
	Daeho Jeong <daeho43@gmail.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] f2fs: migrate all curseg types when reserving device alias
Date: Sat,  5 Dec 2026 04:49:54 +0900
Message-ID: <179641229992.1685598.5751326774683414900@skku.edu>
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

F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
target range before garbage-collecting and reserving it, but leaves the
ATGC current segment in place.

f2fs_gc_range() skips a section containing a current segment.  Valid
blocks in the ATGC current segment can therefore remain in the alias
range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
and update_sit_entry() sees more valid blocks than the segment can hold.
This triggers f2fs_bug_on() from the reserve ioctl itself.

Move every current segment type out of the target range so range GC can
evacuate it before reservation.

Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
Cc: stable@vger.kernel.org
Reviewed-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Rebase onto f2fs dev-test (029b14ff22f2), as requested by Daeho Jeong.
- Add Daeho Jeong's Reviewed-by.

Changes in v2:
- Describe why the reserve ioctl itself triggers the SIT assertion, as
  explained by Daeho Jeong.
- Add Cc: stable@vger.kernel.org and rebase onto f2fs dev-test.

Link to v2: https://lore.kernel.org/all/179633219729.4059748.16018104700458170834@skku.edu/
Link to v1: https://lore.kernel.org/all/179621419306.2665116.9781888624264863839@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 2f36869a7cdc..c3df3c68c587 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4128,7 +4128,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	f2fs_reset_gc_victim_resource(sbi, start, end);
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err)
 			goto out_gc_unlock;
-- 
2.43.0

