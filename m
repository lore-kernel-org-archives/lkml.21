Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182023;
	b=qY7rZMm2m7xhtF2okyNU6Qq+HwjxwmQ1MYkLk6854Vl0YTQfadqesiAFhS6DH2PYUcxk
	 g2PwrD3d91arzBAUQAhtjygIswweIvRzbj1tT554r05QdeKrfzLR6CRX6UlR2MuLCPK+l
	 QlsYKIhiT0lngRF2qBi6/XuxTVLxfglNEyw9E1qFVv/G5Fta8CftEjvq0hirqY3Sautnw
	 h9uD134Pu0KAVGKk8Cdq0PKCHy0f8QZJKILdHF9jDM2hjSF8Vm2IOJ2VP7lyY2bZEB9xj
	 nQKKHyRatDrISZQBo7h0sSUvUnOhWInD4acDjCPK2OYabDzE9Rsa+UIAwsRbCEcE7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
	b=ZUzarH/oGyHyEm9S3YYLgSxZHRHLckVuibg6RQie0vF14JSG+K4p9J8MmU2EKsXWbIUm
	 UYAuRr+nTczya8z7aB/qsYwQwlm/1Od1FKNSYrb+EUKWKt470UxbNqqx7xzhDwRy8zY/g
	 reDQdIN5s1FAS6S1ltxeJuvCNpRdJ9XSQ0SkT44oJcEhfKuBzYomBeR5x/ascBpaeGhHD
	 9/yNYJ0ztrqwvVUTzZKfm6gAo2AE3reF1X8w2H3WpBc6xC4fDY1PBnsB9UKV978Fx2fax
	 qQMTTN7ZxIqUPQ3CtgUeE6X0JRXEKZqLD8pCS3y0NnWGeJhf0GPTi3OQ5WVPy1nPCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obrhgYsj;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D29606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obrhgYsj
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so5381260eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182022; x=1798786822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
        b=obrhgYsjWvXHdHZrZsDcJtGBnOVehuT6jh8BETSI7aaYPb0KWhoprHAbEToQY58Ps8
         hCDqkAwGFqytRBiDVrCEj8Mx9dCbXfdHGIkOp2gpCbzr4qYDdU8H6csoAxGC02k6dk3J
         iK/XcugZ3lRvb+sOTaIIoheGEgFxvpUtgO3J10zHTn4QkMWwBPx/lkBNPbI1DKSF/kqI
         hUeQs2G2X8VnHG9QnQTO2yA8ng+OxEPShS9nStW/l2Ci0DPHQdd8owT61lJT+C2rCBRJ
         CQx8ZhhsrYdtrDs9PNh++Qbug7Rt6RTcLsQVX5BX+NG8xd2vgUIEItdcK3FXaR/EXZw6
         38Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182022; x=1798786822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGG7fNigF1aJvyo6tMYz1NO9xfmZBxUVlZlnfTKkvwE=;
        b=VnEcrGvNAdWJCkRka+mQpR/L+YrjPPVKUksNLgBpZUo1l/5LYk0m2d7WyOkYLl8Ra4
         DMig3Xfb9BS93wIxRlhEyqFB/5nmneWa8t+4CLYz8mKRPxUDP4XnE57tbBqytXK1O7q4
         sHnwfqWdWXtHOoD8/0d1zeK0PNhd2afT6hGSVlPfQPQGY0gi1Iz5OPgIeUfwDdMNaea5
         gTE00jS859WtV4ZQ6OrFUXz7CRQJk6sKMe5wpylY214TlWYp1ZiBdl8LDPZpqJ++Xei3
         jNsv3KakD0UYlYqrbTKZOOKsSi+/zeLsR9i6oNrV/G1BWWzv5bnUHRdEQLLoubJp2r39
         x6/A==
X-Forwarded-Encrypted: i=1; AL+hErGk+Jj+BthCHKdOjFWbza04qc7Pqs1pzjvVVFH17nPzfKRxo4Wv1+8qCvoBUg9ffPUqJOT8hrVoH99CGro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOO/90Yn1Dt4W/SvwQsWmMJ5teEPVQ6Wey1jwu8haJLVP4Op54
	QYBQgdHdVpFksK1+I9B3Q3ENJzTlFGBLYqeG0g+jazRV8kiVEbfetz50
X-Gm-Gg: AZFdTZdNFTQELcv1MDT/fQCgPAMeyDzdUapwiHiWJXBhtCAr9OLlGU22cDA+yKXf8q/
	kzCFHy/GKlyMU0vTdl94tFQ2YPPQq5Ma/VtuXFGTooU/0aGuzfifl6pDBPs6e/4ggEAndcKEdef
	gJ4Br1ePF+3UTzNRYcZBjhMhyaBNKf0nrUJqgQgCikDLKdtAhWsYDvDDK1Nc0lK8Kz67oMRwUB5
	Fm/FwcNQzpcDNZ0I0UyMVbC41gMEaAu7ciYWJBmyuJKDMYcUNaLr0CynNh041Nqq6xjdhQBNSaS
	P9mZq2bVoH5nl6qZklHSFjP+68MyOwnYD/FEn251MLZ75R73Oha2PArOhJPvQxsdJ3dQ70mq2CC
	Qr0C5dpO4xARUpRctlyJGbkOEGoevbNDGcHjIsHfrPTr/UroxYVd7LOmhdpMlmfq6SAC0WusFeX
	W5w7IDPcC9ZsIG7jqDQwdKUZTH4MEeSrLb/Ho6Ig966lr4qlflG9/0lrLcIGfl/YJOgFaz1RNBG
	ZsEc8QjWAFZVWOtt4UR7X221eAIcNJiJai+xHz6tTr3Hk9rnXLE6aemI+7HywfEyxR8+jW0e7Sn
	Ub/CsqLP0yvZHC8bHB25wTwN8zdrK9MyL7ymmGXRR+AmEQ==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr16439246eec.15.1798182022301;
        Thu, 24 Dec 2026 23:00:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm21158074eec.28.2026.12.24.23.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:00:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: at91: fix clock disable underflow in remove()
Date: Fri, 25 Dec 2026 14:00:16 +0700
Message-Id: <20261225070016.191141-1-congnt264@gmail.com>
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

at91_twi_probe() enables dev->clk with devm_clk_get_enabled(), while
at91_twi_runtime_suspend() disables and unprepares the same clock.
at91_twi_remove() does not hold a runtime PM reference across adapter
removal and pm_runtime_disable(). If the device runtime-suspends before
pm_runtime_disable() (for example with a zero autosuspend delay), the
devm cleanup disables an already-disabled clock.

Resume the device in remove(), disable autosuspend, delete the adapter,
then disable runtime PM and drop the usage count with
pm_runtime_put_noidle() so the devm cleanup runs with the clock enabled.

Fixes: d64a818859af ("i2c: at91: add support for runtime PM")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/i2c/busses/i2c-at91-core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-at91-core.c b/drivers/i2c/busses/i2c-at91-core.c
index b64adef778d4..2961967ec15e 100644
--- a/drivers/i2c/busses/i2c-at91-core.c
+++ b/drivers/i2c/busses/i2c-at91-core.c
@@ -267,10 +267,18 @@ static int at91_twi_probe(struct platform_device *pdev)
 static void at91_twi_remove(struct platform_device *pdev)
 {
 	struct at91_twi_dev *dev = platform_get_drvdata(pdev);
+	int ret;
+
+	ret = pm_runtime_get_sync(dev->dev);
+	if (ret < 0)
+		dev_err(dev->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_dont_use_autosuspend(dev->dev);
 
 	i2c_del_adapter(&dev->adapter);
 
 	pm_runtime_disable(dev->dev);
+	pm_runtime_put_noidle(dev->dev);
 	pm_runtime_set_suspended(dev->dev);
 }
 
-- 
2.25.1

