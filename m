Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642510;
	b=g/PuaNboAuqGJFgKoTqoPEhPyBLX91u3DkEytntmOP4GxF4C0dwpDRj65QLaYJPrWKc8
	 3ma5r/Ayp0bTJNLL+pk1Fcq7I6/cfnGOy5kUXe8bk6P4a8BRnLbp7jdr6zpN05ZTuDPaR
	 coP8XkzwZ0/QNQ/UrATNSHN0H8zQ0BS0bQQv/TeoKHE1OMxUPyUeZvoQKic3vEJEfuFi7
	 TvEaAnAQJEt8dspUMFcE5lSW+9svmf0QUBYiDed3d00CMGU80BU88sRxoitu8AqDyfSEU
	 cNIi8ApJDY4uL5OXcNrayAKCb2gHlyS0D4CIOGDfiUfXVtdH3tWCP0sqGZ5lU2qXmhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
	b=U0m4Eg4SmMF3NbvcqB++4Etd6WNE708eDpm5QLL/Hsyin67FsfBM6lzXTAIqEdHinLfj
	 dSDApxebMw1nBPYhoXEJRjVSYQ//MFus1VDLot8VjA3ZBh27sNgwb6HcOBmKlzR8IRzid
	 XEvsV5hoVIHTi7tCx6n1iBzZC0RpusXmN+NaCewERhB97biG7ZdSchOomOV2Rqw9k+hxu
	 fqN9qb/c39qfSReNLLWRoSyX0qzhZdbQYdbJnbuNeN5Sp5WrtV5vSpJsKxQl6KulpLcWD
	 YeJSSQ1yW+dVanx6LRiP/m9Quznph5827bpGm/pzI/Eb6Nnjdba9+vgpPVjo64ME/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4191606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4191606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1325307b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796642509; x=1797247309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=gKmhZLGVbvLiMXkPG70kEyDbh6t1wutp41roxINFR+xiCeCQZgrJRCLWFCeqWyd1SL
         jX6vpeOEJsS7dPIHfbFbvC72Htq5kqwlVBOfzoTUEeXv4Y4eP3r4PvTH1jcvvZt3iobi
         pyFamWdsjiGpeUKBWvelyTW+ci0ACpRgbFmFMOK81fKkcd+xyF+NELPjNKguPEusBMdJ
         ODiuZ1rCrZQyfgbmrvX2McixJfRCI1jeqoHL9F7bIW9Veqsz46sN3cFn25zV/AVqQmr0
         y608XWQ35Ydg4c4qmEt9UIuRbo/dWip6SGXxAbXH/+3ew7RZpe+sYqyQXu9E7lFtmm0Y
         +uDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642509; x=1797247309;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=VVRC1/LHj08FMZFsXBXXAFWXtjMNmQSg+iM/keYa/duzf+WaHzOisnf+GwP+kPuLdZ
         Un5BLMRA0tyP9AIxvCdtysPJEk7ycCZ2FML8dey7N5B/ry5tOL2o/tc5C+xCYVyehSB5
         JELkuH1xgrBoADTLkYOFrKkD99ESXp576EE435B2SI9mCJkSFlO9g+CpnIb3ibqH50vS
         0lN6ccHpoHiP8PZy9DM2ZDZ7aNnbTUViHBg66LCwjp+YwcS37vIDqXXhq6brI6GxcAgQ
         Pr+WVIQWgJCa3xKJ2aVyaWRjK8lWxCwfZIcb5pN2aXBPTr18lWUfvQtygJROVHf4Ek8z
         ag6g==
X-Forwarded-Encrypted: i=1; AL+hErGzNJsU6oeYv/8TDe5kjOvYHuM4BMB95EVllOsI7hPw98DPWLUB+Kgw1EPnyejN5KY8OgXDrNM0MU//sdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9k2d2fuSPlOeHrhs8JDpX/vDKNHvz51omv6ZzQX8EaoT1vuk4A
	Y6YUjL9+fx+G3+hJodOlYRb9miDx6hpnuYTl/t334OpDja8sI3vK/NT8
X-Gm-Gg: AZFdTZdaHU7YGi2dyumr4ZVvfmdQ5INB85FYtLHVSYCONZHhdvo2fcFg/AO32BUvpC4
	sihjtBQ4mH/wMp2NYTB4RC6bQBa2/dCxXmk7/J05R908qppoUp3C5yt0uFOpkFnudE9QKntHC1P
	JUl5o0XFYju7RWxkFwFS0O7ExFVPA3uRUKgSmsRXIepXnKQOKc4VOehfNBx+OChPSjR5zt/Ctj/
	je6UFBCbMTe8NLGh+DN01Rb1uhzdickr0VGj36jEKYJsuWFKEZxEzxJQ7LL01aeGqvyZSdqsKiY
	mp2UVFl80Xmd0aWQQdaEPxskGeA488n3NRzw/1Z2+ZSHTEYUbC2YUCAWID/d0ZiA9am3z3+Cwtp
	2ZJChmY7qW36JGLKhqe2TZX/vTAf4EMoc6YfWTO7qKkHim/hqhUMRkJSwfaNzK+rjtZkeMsNIEj
	se/Hj6vuhmNct9cu7Qajh7clwVmEgrPSnyDTrlnMQWCqbyKOY/0Vw50ghT8LMjfAeCTBReS28Yh
	tUwiIvpJ4TX+TykAzdL99LVZ5qc8nh+s1HpHUVn9WeZLtl5M8NiCvdcr3ToteuEaEdRHSeOpnwb
	WD/c2p80msR2Jd2F7+sgUlv9AWuAaZVYJlTxph2xe3QdDE+iE1SF1UvVikXvqB1Hxwu5Q7UXq7o
	=
X-Received: by 2002:a05:6a00:3e1a:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8de2d4266fdmr9068612b3a.28.1796642509110;
        Mon, 07 Dec 2026 03:21:49 -0800 (PST)
Received: from loongson1_single_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm5643635b3a.52.2026.12.07.03.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:21:48 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests in prep_slave_sg
Date: Mon, 07 Dec 2026 19:21:41 +0800
Message-ID: <179664250136.7144.6299811304789215638@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
never executes) yet still returns success, producing a descriptor with
an empty lli_list that is queued as a valid transfer.

Reject sg_len == 0 requests early. A zero-length transfer is meaningless
anyway.

This issue was found by static analysis.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
  rejecting zero-length requests here already makes the empty lli_list
  unreachable, and that the guard's early return would wedge the channel
  by skipping ls1x_dma_start() without completing the descriptor.

 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
