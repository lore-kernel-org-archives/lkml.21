Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360910;
	b=cQz93pN/idLtv12TucHe6oJxmuNwMoYS4qC9CBjYvzs7xwezd62O19R7cLIe5dvTV6fG
	 xxQLjDVRS4YWrtnL1ApImRuSLBdpcEmIefMInYAoMMMxGrwHjTArwvZfA5IN/ynOFEe+Q
	 lpBPeX0k6mJBeJLQcGFO+IhoLnc2f3sjzVQSW7MhEVvtaOKSzw/7utnNPCFTt9MpptnXB
	 /j+Ddet2ve468HUG0y61b8ZJXHvZQbzGW+tKUlAC80X/HFQbdUHPB8Cc4YeuvvJeTaRkG
	 BbRaca2crywgml7FrQjPnRdkwFiKSNchnBzoyLQXrq44GW2iZ6wwynu/kTHpl3Bex9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360910;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PaLAHueJf0A31UisRPR7GYL92dF5j8AmzIBKvt/+VJg=;
	b=rpk4erazCK0guBDEHu9V7sySV8epBzJo9qnIGXciv0TgSKsPT+XU6kTkkgiX0aIEbG7u
	 ANpq2LHaKLwbNrQmqt1Fl104GpvJxK4+ZTG8MUlaR3g52yJ9CUhhpt59xDFZSnukeqcL4
	 9liTrTJeR5I7krPkCYqJj+CP4KcgQ6qDyb2oRvb9GxH3+0Bo+3HVivFF2VDRLU/UyoVJB
	 zugu69rPJtSb9po6zI0NAHQHsp1X+bnr5SiOZSwuyZF+DeaX+0+d3OayHe6ChabNDKwnX
	 zJJtIqRudW7MaS1kBLBduhzYyxSPv6stH2U8Hq/fDhS1WvUxY++4prpRiIfKC9EdmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kVVrxpRk;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MzDXL9sb;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AA9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kVVrxpRk;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MzDXL9sb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360907;
	bh=6cyfbFDvX7WCoc2fnde1nAMOKV9imFJZfvgeswQiKIE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=kVVrxpRkhZlAmY/xYyO7yLLFhCjvBd6AN/BAoG+n2nkLrPB5NaCQLgpVa7emuRckZ
	 +ivYWBO++DkA9A979WhohhtY7dww8qPlRksZJGEs1/uTltwSdQo92k562ZWj2KuanT
	 chtbgLCk4hSB/UKN4uAUqvruvd91eiDifMbErUc/ZK69bJoaqWnetX5CCWu/QVKrYJ
	 qU06xeBkgWxFMkW954bTjYrQyLxuAz0Ya4TwjGXbAje3dgs3SxTmGd3F+MG/IQEfqM
	 +lw7Kh+gH9vMVeyU4vspHM4iEir97SlqnFxdjbVZpqHmJ39b7KZgA1xK1m5OEBgEs6
	 bzkQTl4JFdgVw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id hGXcZpnhSuCcJ5kGP6Xjxw
  for <linux-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 05:08:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360907; bh=6cyfbFDvX7WCoc2fnde1nAMOKV9imFJZfvgeswQiKIE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MzDXL9sb6GpzAx52V6MZbBhp9bQ8/CnkIvJ9DIC0JdpwSZSieSTDc4zWoP+3ZWIEW
	 OxRFJBeasnP7fpo1yCsqF8cLefGXPqJ9/0NMAR8Nc3mc/MHay0hi8prmmFqTRdxv9K
	 X8X2u6yGO+IG05lmZHwNBG+zzd5Gf8NPhVrr+rXZPZzV3Z3CFx2VLcmEr9W337/+UW
	 wco77RJjUoAdhPJZtnhpb4BSWmOMRMIpJf17liF6B4cMexWcZ89rEj8hs7wkcpZa2J
	 6TTY0Wx2CWLEo7ifu1bi+S23w68bqOixyJ/Dq04gRGXOG83v+BlXKI1YhcX8MHis+O
	 evpe8VhrPIMgw==
X-Session-ID: LihNKshHRii+SggdpCNBhg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdKZKqMlFqJZ+HmXKAE/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id LihNKshHRii+SggdpCNBhg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:08:27 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Daeho Jeong <daehojeong@google.com>,
	Daeho Jeong <daeho43@gmail.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] f2fs: migrate all curseg types when reserving device alias
Date: Fri,  4 Dec 2026 14:08:26 +0900
Message-ID: <179633219729.4059748.16018104700458170834@skku.edu>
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
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Describe why the reserve ioctl itself triggers the SIT assertion, as
  explained by Daeho Jeong.
- Add Cc: stable@vger.kernel.org and rebase onto f2fs dev-test.

Link to v1: https://lore.kernel.org/all/179621419306.2665116.9781888624264863839@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/f2fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index ddf71ed6e41e..ce5b465f0640 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4137,7 +4137,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *filp)
 	}
 
 	/* Move out cursegs from the target range */
-	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; type++) {
+	for (type = CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
 		err = f2fs_allocate_segment_for_resize(sbi, type, start, end);
 		if (err) {
 			f2fs_unlock_op(sbi, &lc);
-- 
2.43.0

