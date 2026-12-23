Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009606;
	b=KzN6ubC6wpZ488KOVUoFmwjagNLJM7jLjFR0PuQGbsC9yciYIGYH/fYaaYoQhLTn/Q3c
	 6jVoWD0yrqolRXjrOZGta8KBxiysRyM+tb3xor2mpQtsEPyK9oh0tOMwMQDSFBrmLj078
	 FKAXBUxksmifrh2YuDItIDY/I53yzz6WZV/KPchpPbnsZ2fLc4COu3azq719STkIl/W0a
	 c5qgmciWJQXvQP93nBZbKsdwxliwwe1My6T0Pf6Xt+hMjZSLIyVH6ZIJYZZlUjUW98sSj
	 qjQgg02TG5V2bU79isnDXr6+FmwnRL37GbuLpHPO2lkIXMYaCa4+JyGr5Y5D20FYmoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009606;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=;
	b=nwmPb7aR0QlBpVArbIX1zoSvWIbfo6AeWfh58CBKHVmExSqqbbdMEqgKmrCAtTQA5vkl
	 JmQO6bAweneMjHuqROZJaZNG9OkLbkLcuossEDeBw4lXLAkWp0C7hNAvvUYTbu8rYLDvg
	 pd4ciJ58P20GBmSvelsTwHaM03aNxx/OjvYF4Za+z+QO9KBI8psZMXyF+t4ytXM0K++Pb
	 qyyvaRYetn1ZWvMAL560kPpv12Ca13axkEIXJ98TA9o5rSEmvl3VafLfs/GDB79sKkcvC
	 6Cx80XGK8rlgrm1fIYdI6rTmBElbrASacZd32yw0l1teHwNcIUKT79Qr91FVlXZclUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA6YJbV1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F8B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA6YJbV1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798009605;
	b=y9WxThQHEHdOZjbLHvCJx62I8gPWUwTHi8UZNRaW1Ha86AiPXPy04Tlz00pRG2wWlrUD
	 ZOgXYLfiJAI8BJ/fcTj3lW6KWR4RQ8+A4BZXVNKfA6xcyDMMpe4NYSBZs2UrmBsfjdgBe
	 Oy+FbEyvMc3QsooCCQA6MJAz0hhZJP/+o90uajGiSOLJBk/ySpTTrPd4Q/E6FEHgN4mEc
	 zlU8VCJ8FYTGH2qWLhW++CWWpnba4NF4lmy+IKzYcZrJEpZf6833gIbFAaNVO6fpo3Oce
	 32Q8D38CSFtmu28vGH7Bhh7QAFmjubcFGDT5hCh82z3alA/QVsmmJhaqhT/yJD+lmwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798009605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=;
	b=v95rFWzecwBzvgd3Xq0xKmntd4GtBdxh6N1XiYl0UZ3sh2kvTC+WQFrUdzPOk3x6IEQN
	 rJww9j/+AJEs6GkiHPLMuOpAkJPAEYydqf/DGZTggYR7RPW79oN69hHYuThp03lucqpmH
	 CNIyw6Ll0XAQXTWejgjfj7nDHwRCCY4LyZJIorXwmdGTFfPvRfvgzpaw/vatQn4fz5P28
	 jxpCepKVWbjB/dXJp8T8vioNGVG/Tmhkt84w/ei6LsEve4Jy/rdAVmdNqSZXE3nTrKj7C
	 UPKY27tEc2kGOxJUmpfAmPWf7UMBfMD+/Hdh6wELCMA+a9il814pNQg+YpUgTBJwUfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58FE91F000D9;
	Wed, 23 Dec 2026 07:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009605;
	bh=raOeBq5KlEfzk+HShXgTvEYEMdtP1nyzJE07NrN+Nhs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fA6YJbV1jqoOp0yo3elHEXRd8KuCP89EeU3uGMYT84IB9xZtTl225YaJN8zey5FZW
	 S8dArpYvvzsTdX4r3B/e8BE2ej2xHds12ge/vfa6tx5KtYwY/k83cjaQHXgl7uJ/CN
	 o7fEWE+fUA+HmtQp8pY9jkOeBeOJL/jxGDyPTvkhLGYc4WIG97XFEsO+qi+Q78+LW1
	 qSvaikd/en5MF72Na4MutMC54/8nY5IyEO08rykLMXL2wDIlfncwobp9MW7eYzhfHI
	 JS/5jhc/7Q5qJO7VZKa2Jt8qGE3dAeN+tGeNb9Fg4t8rZuwuRAWFNraChIWlX3NAjF
	 5jNWwUd9oZAgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E263156E3F;
	Wed, 23 Dec 2026 07:06:44 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 16:06:45 +0900
Subject: [PATCH] f2fs: fix the maximum iostat period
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
Message-Id: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
X-B4-Tracking: v=1; b=H4sIAARzK2sC/x3MMQqAMAxA0atIZgNt1CJeRRykJprFSiMiiHe3O
 P7h/QeMs7LBUD2Q+VLTtJfwdQVxm/eVUZfSQI6CJ2pQSAw12TmfeBSbFvS9tE4ih66LUOCRWfT
 +p+P0vh+Rl/dcZAAAAA==
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798009604; l=1205;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=HRNc/gu0QZiAO69yxxtjusACQDUNIk9UTi2o6rBfc50=;
 b=DN3C++3saJwRloYwM4BlJdOdkT9LOh0+1M2fjr6z+o+WX585ukBuQJx3vbDziDhk29yJUo/yd
 oK5GR8f2JQSCkiAVyJlDGrlEonbuhzGnCvkHy9ODzLYyz0OVzz+wQWF
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The comment above MAX_IOSTAT_PERIOD_MS says that the maximum is 1 day,
but the value is 8640000 ms, which is 2.4 hours. Writing a longer period
to iostat_period_ms fails with -EINVAL.

Add the missing zero.

Fixes: 2bc4bea33848 ("f2fs: add tracepoint for f2fs iostat")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested in a QEMU guest. Writing 86400000 to iostat_period_ms failed before
and works now. 86400001 is still rejected.
---
 fs/f2fs/iostat.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/iostat.h b/fs/f2fs/iostat.h
index 2025225b5..55c268b5b 100644
--- a/fs/f2fs/iostat.h
+++ b/fs/f2fs/iostat.h
@@ -21,7 +21,7 @@ enum iostat_lat_type {
 #define DEFAULT_IOSTAT_PERIOD_MS	3000
 #define MIN_IOSTAT_PERIOD_MS		100
 /* maximum period of iostat tracing is 1 day */
-#define MAX_IOSTAT_PERIOD_MS		8640000
+#define MAX_IOSTAT_PERIOD_MS		86400000
 
 struct iostat_lat_info {
 	unsigned long sum_lat[MAX_IO_TYPE][NR_PAGE_TYPE];	/* sum of io latencies */

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261223-f2fs-iostat-period-18f40fce655c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


