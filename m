Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663725;
	b=nEsUDiWsFpZra2YGw+MuNJTmfuAAY9vspOrAc/9jUa8QLJoZynTyXoh6VLw8gf12E1OP
	 WtjUWlnFUbCaVvq3jIpXmJ86j3Cz4KSXyXF82vlcq8bCHdgDfPo7VT08sYiT3a+lHrUXA
	 Q9lW6W0HbU+8E8VTqqcoKD55Y/JrlYIGZw3Ehpvmdv97zEcnslDmy54DHZ4ERugXqBfjB
	 JEPO9frxJnhohEe+uh9I1MdQ2MtLBGprkc1OSRNoJT3LiMMc4Dxmj7fRhv8dWPMvVGJlp
	 0/k+zHgGXLuaPRZGHMkgS/d8qbnY/1qrqhVzG+R61igAWUehd8Ros5fqowavCdsETbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
	b=wtM6seTiETmBKk1+sZIJxBMqdUYscd7nyxrlHlt9JHH+8FMffjagswMkb0qrL427x2BH
	 ASXKFSU18k31WDjDMJU3PWRuC1GdwwhOGE0jovh1nPTg/1faviOjsd8lIBDPll9yVHhZ5
	 FxyU5J7scNN1NOToN6qa8wkZb2hgV0dW0MrpUmh/3hGOACZKHs2OqqGFkbe3VnQKXDcki
	 qSgDA2rnQNhjZtiVvXa3nZASlv6bWd+bVaEYh80kwAkD6x+9rw8BBEa6kLGTbHa/chgjX
	 fQzpQ0peg1ANN/l1hmrGLRL+pdhcyWdJHZlFU+ZWQ7qQknOeNC8qaJ5+HesOmCfNOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U6qs3m6m;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D47606A689
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D47606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U6qs3m6m
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1204416a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663724; x=1798268524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=U6qs3m6mTQV3ZltHO+a2648ux6moyt8PeayzbQf306JbwZyMBipZLG+h+UJxyi3Sg+
         l1IwBbqGNmanyljmYE9Hgehsqqau9HXYEMCcdmBmvjk4xWoBa8Vusbco1C+gfjOKktpg
         V+PSVsmqQ0SHEIPXZ0hEpTpSLWJSDVbRubeD64Xg1L05REGb/wddcYPq2tektCWQLoru
         z8G9iGo9o6LEHw9VCj+Jn4BVoJcsf0wNOjL8lx6nq9KmdgZFHKzIZvlUjEsVNPczmNXo
         vQHvgC0n7jCqKRTcK4FaGo0eR2yYM+dy3Q+W16Vl8XibatU0HxlRySDdrPNlrOf6IfQR
         18Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663724; x=1798268524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=ug4KR2mpE6YMbbbBRqEn6iDstLYzSQusIn00zSrmqHtfgaFLyj7a6ksSlVlpULv4GW
         /F5jraUtqLGkpc5Qasir3Yg9fKuQu65EyKfRum/c6iiuo1NjI/7YkExY+IUxRVmV5VuN
         AoZNC9F4Ug7SKeXesmVW4recnfIhgNmme+NJKmKimzNLDopGaup35jqjF2ygLiNrnkXC
         suhBEYg3wg35f0tBJlMGxTYtqIEPjeGCHcwcXWaOqcsJJI3aSzQmG5PDE6m9eQxvHl7X
         QnzoSY21VLSJFcRKJDVFKSK3uaHHe0xSJLM+CrcTP3CI0kUkSC0chLlvsAmayBy1QX96
         Yznw==
X-Forwarded-Encrypted: i=1; AL+hErHGuvOf1+wcHmCs98DhfJtU0WNmq7xCOuDlO4CtX5ErgaDzWeSEXNQJCLCQu0cPWwUUFnwvFPEBppOwKV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTAPyOC3oEgdh2zQ1KNyNiBdVfdGJzwvkU6HSTkX6KFtIObP7L
	7CoF6RnPd1HU43oxnX9zhrlhRhOC7gZQQKiUBEca7hXgyMqWUAT21xTijPWMufQSi1Y=
X-Gm-Gg: AZFdTZd/dE7YFN8ubX7M48/2uGe6l8DeRZOwDV27S5Z5zl3uc8sUye8oyJZl2r+U82U
	1fgqb8Ek2kfMYBMVKGZZEAMpN3wIjBmhuP88akreNZol79039m9HMjXLS8l2G2eYBEI3XXvVLTT
	1QqDkWvVK2n2IuBagJNWNNqTtsM0j9EENH0Os4yxPju9B9qGuXcWiO83q1mYyUUXxcET2j+Qb+o
	8o0KrTKqNkycY/rejRpzoa6gutGYYU9JIKHZhBQ9rZuZIWoPX4gJDKx2jL+CD5Wvsy2FqMeV7p8
	sRVcpJspUoNLAdwddiMPNlBBfA1S2kf505KHHTgkLlW93xgCd1oNuIB9DGPJFdxQs+K+GsSXssi
	Vg5IKewSDdFGx4QvxmKxEXlVqI5SoxUYstHWISWOYi+xwJQqgsm7HOD73Tue8IcS06Arq5xNRNn
	MAIXdBrUkzYgCjlLEreMHq62ibrI1GHAqdqux6AlUoI7LJB/oECe3UrbO+N1yj1KDT4oySgjz23
	h21HVgbG80sHgCVFMmRi6IIXxf7zWIqE8oWkKy87gFuF2x6DWe8rlandxAJIl7khtcHVKOELg2+
	lhPAxP7QPG7ElQwx1xQNHJuBJqlL4i0fHqYEA14h9yqJcylc3WShkdNaXc9Btb6l8MbHvWWw6za
	yNYPqSPB0BDE21G4qoy1EM8Ho6262D4Tk6oo=
X-Received: by 2002:a17:90a:1c09:b0:3b9:bf24:88ed with SMTP id 98e67ed59e1d1-3b9bf248be8mr121729a91.40.1797663724464;
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm816216a12.21.2026.12.18.23.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] reset: aspeed: Add dummy read after reset deassert
Date: Sat, 19 Dec 2026 07:02:03 +0000
Message-ID: <20261219070203.2229126-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

aspeed_reset_deassert() clears AST2700 SCU reset bits via a posted
writel() without reading back the SCU reset control register. Under
arm64 Device-nGnRE, posted writes to distinct peripheral slaves are not
ordered against each other without a readback from the first slave, so
immediate MMIO writes to a newly deasserted peripheral (such as
ftgmac100 MAC register writes) can arrive while the peripheral is still
exiting reset and be dropped.

Add a dummy readl(reg_offset) before returning from
aspeed_reset_deassert() so reset deassertion completes before returning.

Fixes: 9c50f99c1353 ("reset: aspeed: register AST2700 reset auxiliary bus device")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/reset/reset-aspeed.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/reset/reset-aspeed.c b/drivers/reset/reset-aspeed.c
index 1cb65f02fde45..b525475ed4aeb 100644
--- a/drivers/reset/reset-aspeed.c
+++ b/drivers/reset/reset-aspeed.c
@@ -182,6 +182,8 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev, unsigned lo
 		guard(spinlock_irqsave)(&rc->lock);
 		writel(readl(reg_offset) | rc->info->signal[id].bit, reg_offset);
 	}
+	/* Dummy read to ensure the reset clear transfer completes */
+	readl(reg_offset);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

