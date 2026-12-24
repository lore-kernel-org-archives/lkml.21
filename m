Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126010;
	b=eJvMnLjsKJipdyWQqESJATTTki7K3P9LYwEbkbkokMhhQ8bJwdfhC/D4r0W3hLJDQg1Y
	 b8zcE7xysAuPfSkxlZ2BWxlLhktIKK5wd+XmKXVcxjc2VVm/DQikygdVwjiedRbxbSD6s
	 u8bPoNb2Lhgxopt0Ml+y84uPInz5wVXXV8EjsodAhOB6BumTz3vSvrhWDH8hoW0C0KorJ
	 tevq+EwbTYgCJ2eSyGbn0GXvye7bW8Tq6kI8T+7R27gndm4UcmnQDDWu7ggRRGBIfTz1S
	 lANGC0715HjcaDHC1ciHT7OOO7JZWOpkO9LcSypQ8AR2koqXgPos6bwCNge+/JrkWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
	b=ITAC3BWllqfRutDAOvncsJqvb8zoKgq20onzxnwbSkB177mCf3dPUX58KwywhDT5knPf
	 wIXlyW77BFkZLrb1aOJvsGgt1XgwH857oV0JVpoLoEX05dx38XB+n6oWbtTio+ZwTh9nn
	 gYp8HbbIfHWVXUPmfFeVBR7dH9Ap/UbuliqMQnXjV8WPkcKUMWAxfnHa7tlJ4f0F4KO4B
	 Z0KZBaDKVsv30HVEKU3LTUUOKwClQobNwilEpR8onJbHqo8mCxuyiscasWmu0pOZXxE70
	 6KXbgB3XLtI9MM97g3BM8cq0CTSGNjrbUnZepUEAI2pXKg/6sczpMWEHUq6XBPasM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ab6/H5hv";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A02C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A02C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6/H5hv
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1403467b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126009; x=1798730809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
        b=ab6/H5hv3slJ8OFRKgOLBaFb15BfKw5rvq7Y60vkQ7G6lNMhpwOv2c4s1JDN0yynyu
         hX1IYhTz0czeYfCyJBd/IgDMcHqbDsblmkPEb7hk/sIQVYWK69MgMfPOZ2/WSP15zDaS
         OapRpiAq1kH2GtqQQRuBEZ8AAH7TDrW3pXugUPwsopVMhhy32mnk8s7QVnKtD0LQdx4Z
         iNeziHxnZj6xWkLC6Zqkdb0JUI2XiYaj4ilSj/bjvwsweQMGzpeaSLktZxuJqq6dS01t
         r92cM4qYuQiLC1IcNbiz20DzxBpCVq2iR94AfyZWijDTGCxWGbeR5SDJ+1WEsCntEJbL
         QG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126009; x=1798730809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
        b=uffWKNZ8Gw4JxN1plNCcPBFx3zTVM60gb8IFqXJapXJb/xzF+SWCa+M3CtCnWct40C
         3pAOMQB3Xs22XK/RQUnWUN4qjSHj2qL5zx/xCtg5pdwCjnpUp//6LI7j9VH0s9G8o7wg
         vaHe54fOV7C9fLemwSvZxkfpnzSLRm++nS5Dxd8mH6Mllu7fnINfNexD87Fko8CltQDf
         qlcpbT5jX2j/zjZGp2lqpYQSOlHKkaBSj2lGnK2d1jqh24fKrv5zvKmsmgM9ImzkWfPK
         mIbuDiF2/xt1z75iI5cDIejLk8nGHhzVISwx56AH0bQc/QuavEbSN1KfFL2YyqWRloKP
         3m+w==
X-Forwarded-Encrypted: i=1; AL+hErEm6ssaPkJisYVwNmDLk7Ub089WYIeDOdt5B7rO09tnmQBzdyNBNzRCjPS9oynFc72l5ub8zxknBlHVfAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvpbExScbIGO3vUedUz7ig8fH6vuHc0FHPCY6b0IjHLSJvafyz
	R4mEfAbnPs2RVkNwcZ0gImkAv1KP/ctvdqIsJPrWyldfjqLaEluzY2/1
X-Gm-Gg: AZFdTZdE0A2Gcg6X5IVlIYvMXnxp8Q1EDvo73YyRn1WXDAAmlxNGQPU1iHX5cLZnQmM
	snvUwrONKP0btQGANyQiYQaxtud0cxZhQYdBqxE3SqdvqciuFurE2p6FZ9mw/ZsnMoRr7oTq6Kw
	7cIba7HNfBnnibIvhbS2V3yzaKYemiMrPCYC5dNzn8QwPQXZxF6NX5lqXsY//DpPL+59WPRR9MD
	FNsy7XMBkQShZPt9/YW2WcmFJPeLKSqT5GPFzHAPOyj+GE7ZvLinD7qbQ28ixYmdbNlQAPiVC3u
	YSaEd8+o+6agwdLlf9QN9AatEMIGvUOtShil9Qw0nmaIm2jGiKrhNWktofHYAL3g6tf4u9G+W/T
	WuhSEC1YljZKe+oLBALD7eSRAXry/8McJqY7F4k0hDRei59LLbH0k7chfc3vr/hNoOCSPI+OZcl
	WTFUk1ABw2p9SQATsIKsj+fe3SV1WMiMnpRjSMNZ28MEiJGeTfjNOyuSanELcZ7pyAm8I0I5Cvm
	sPqAabGvXF52bP98pLmbEPQDiu0hWUX5DLbiSGFQ50LtXtB2p6t41GqIhWdOHTFVh/Ifs9y3pI4
	j6bh5mhn1RY2iYeMmZ5MsM+nRtjLrX4C3gdWnMtUr2FNbOJ3gkQwE4HwyNt0AJ3+5lk=
X-Received: by 2002:a05:6a00:18aa:b0:8e2:dd61:31c4 with SMTP id d2e1a72fcca58-8f274dc8b37mr7064712b3a.29.1798126009338;
        Thu, 24 Dec 2026 07:26:49 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm13313970b3a.7.2026.12.24.07.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:26:49 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] leds: lp55xx: Deassert enable GPIO when chip detection fails
Date: Thu, 24 Dec 2026 22:26:43 +0700
Message-Id: <20261224152643.1647430-1-congnt264@gmail.com>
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

lp55xx_init_device() asserts the enable GPIO and then calls
lp55xx_detect_device() and lp55xx_post_init_device(). When
lp55xx_post_init_device() fails, the error path calls
lp55xx_deinit_device() to deassert the GPIO. When
lp55xx_detect_device() fails, the code jumps over that call and probe
fails with the enable GPIO still asserted.

Use the same err_post_init label for the detection failure.

Fixes: e3a700d8aae1 ("leds-lp55xx: use lp55xx common init function - detect")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/leds/leds-lp55xx-common.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx-common.c
index 31a97b2d5206..502018c5f8b1 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -1029,7 +1029,7 @@ static int lp55xx_init_device(struct lp55xx_chip *chip)
 	ret = lp55xx_detect_device(chip);
 	if (ret) {
 		dev_err(dev, "device detection err: %d\n", ret);
-		goto err;
+		goto err_post_init;
 	}
 
 	/* chip specific initialization */
@@ -1043,7 +1043,6 @@ static int lp55xx_init_device(struct lp55xx_chip *chip)
 
 err_post_init:
 	lp55xx_deinit_device(chip);
-err:
 	return ret;
 }
 
-- 
2.25.1

