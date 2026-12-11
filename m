Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969297;
	b=mkW7tS9vZtOqASv9gVwfmZZvMwjMXhka4Z7hpNNs+aplZ59+KXy14xQzSpDJ/54TI1ph
	 M3SKsSnkv62CKKiMLjv/SoA2Ji7iOFhppKeyArDr/Jkh/yQCSlvHpOTbif4YOmEy8DdMF
	 C6SLsy2YMPUmYtO7YGELJbzwWDqYTViCOOBSazhX5IowD5jdwnx3T4jfsVDGN3Cp10mYU
	 9aJ6owEGfo3OQKUmyVpUhjAjqOgv9C7JNQHY+BkKDTORVcenPNxvEq36q3dpXsuRAE3y8
	 BQYXhvZXntBNYeLwbu3anKTZVB7q+cp9FbxR6Qwklg5EdVr1EztnD8v5ypU4jpwazLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
	b=J51Civmx75Z5cgliLi7U+0bncfUvAHB6v95owuSVNB2XQ3d0laKcCzOSnXhShVh9H8+o
	 NnMK6/VipPZsy2dBKT1KunoygxgSdEfpFMLdo9RTbQYhFCfoWBt7MOGxodBl0+KwFG5hz
	 KcxPLN6MdkUVTbRCrxzQTDBuCLPO+hpMeTARUome6LJEwbRq0Isid7oqyVPc5VPvuEOJB
	 Mh6zEKQk5ootqCsu2EDoK5yRvf0DYJF1tVn0xjHtNPuen7P9lLdrCPoQgVDu5+NH95gdP
	 +npyddf8ke36CbALL8SQsdMJFWgH/f3bSOFWBYdLm6qgc7l6dD6vdQOIzzhtdNNUdng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM15tG9n;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF71606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM15tG9n
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04fab527eso5301495ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969296; x=1797574096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
        b=TM15tG9nw0M8qY/5hqb9RovlWhzTuNexgpFQ1Z4K99agf/XWO99cx3LO4SAIj+q6QQ
         /L7kc3w6oowTQrYzEZRsbtTRL74RnU1FMl/B08NgZixIdpIjko/V+FvTaL5z6ykns55G
         VlYsD+OKASzBSQgeq8eC0hmk9818F7ZmqBCmFFJmmtK6SQgJVqbfnfdpjX7q189D5Sjo
         NAcNa7oYf9cmoMyDvu1MrNzTDK77O+s1gCko8or8E2lhPwLNunYunvIOiyPuhxePdJmG
         lThaJEq5COcXs2uMNtf+nIlzakMGDBUtz4nf5mFacDoV/3heOJDlHhN69eHiZ3DBcqbz
         +gLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969296; x=1797574096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
        b=ftvCcImiLhLz0HZpBcgRkynEig8QX18CW5nWpkgxsqhY1vEeHcRlI2cmEQJrO3Fmy8
         XLm43aXV50+Kwe8bzxi0lFiPL059SzvnhtGJyDT0V8ZxmuHIX6plLL9rf4JgBG307bhs
         GeQxSHH2CQpAiWF01tTALNlrxBPiQZFsfJSoaT5iB3ygUqOMSbUbsheaPKk8gnGr1TLk
         OMvN/OlKfsM8ztqELjnzdilDiGBfO0c5wB0VpNy0SWZpLNwTFMxspaubJyNroccRRV8S
         bHBr8fJvrYfxA5m1cM8oVK70tmGfEQdjsXL/rt82QntH18pVbsp2B9ss/4A3YBwghCNP
         5Rxw==
X-Forwarded-Encrypted: i=1; AL+hErF5NXKmLnPMWKVEzq/KhKFXM2H4u/NTi10Wtxyc1Ao/ui94fBAH30d/T3nnsqpkdtmceJH2RXMSIm38AYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmVq8E5WPElRCnFhYK/rnV0Q+LzbnRlV8RDj0tlh9KCkwtrjJK
	b/V+LbjgR1oe2QTdWrJWLVtoMpsrrz5M7gDM4kpIoQxC98nhZSZEJkMK
X-Gm-Gg: AZFdTZfFyqGFQlz8ec/gnuFsBo9AKTG3pmUAPinWBPMogBUei4qFzNPZWbS0gLz9IP+
	N0nOhddqH8elnKTL+V8/4BZgFpxYB651BVIQrmUkCfza8gXzlasUnDHq4hARgYS8GmDPA6ouglO
	r7YYAx7BlhluN8g4AH94aqncZ9b+y21GSg6IxRC/doP76NWeit3jJTwCZhZG2pLAMpiFcz9biGD
	PwwsP17lU6EDSXD9kbiqk+adrDVmeIJfVVcF98Pj/Dmyh/tZ/N9ID80SRBqHHshtVaF0Onfdptd
	jfQx4oRpW0glk3aNJL61fDNb1Bl1toO8DP5tfRpr0vGQ0k6tIF2Y4EKzLwYs59uVdkKPF0AjNgp
	BU3lU5rtBJYy8fA/yfkjccaPuGnpTM1RCuH1F/NCyzsN3kNy2w91RigHTdsbaTpywtMz3tc83xm
	JHfULiP2d17FQFTigT2sm/ayPs9h70b2SFcyL8xod04btjB15KDD3WTGQs+jCDMnlpY/wqQzXIT
	a8hbxS7JanPz7Ebzc+QGZ9468l+pukV1VATyviekKHiwPQogyuMjxak7yL+FutZZ5zgeL28NaW7
	mAo4ZvhpuI3+V9uHi4/qDtZPYQcU5irYNiOF/jXBj6Ems2NYUDZxSTWiF72h6zx18BNsrCOfKE0
	kGg==
X-Received: by 2002:a17:903:3806:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f47b8f0340mr16910555ad.28.1796969296035;
        Thu, 10 Dec 2026 22:08:16 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:15 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 09/11] iio: adc: ti-ads1015: use managed runtime PM setup
Date: Fri, 11 Dec 2026 11:37:13 +0530
Message-Id: <20261211060715.22557-10-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Use devm_pm_runtime_set_active_enabled() to combine setting the device
active and enabling runtime PM.

Previously, probe explicitly called pm_runtime_set_active() followed by
devm_pm_runtime_enable(). The managed helper changes the teardown
semantics by associating runtime PM enablement with the device-managed
lifetime.

The runtime suspend and resume callbacks only update the conversion-mode
bits through regmap. They do not manipulate runtime-PM usage counts or
other shared resources such as regulators or clocks, so this change does
not introduce an additional runtime-PM reference or resource-balance
operation in this driver.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 2cc93657f8b01..ba5593887a445 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1061,12 +1061,9 @@ static int ads1015_probe(struct i2c_client *client)
 
 	data->conv_invalid = true;
 
-	ret = pm_runtime_set_active(dev);
-	if (ret)
-		return ret;
 	pm_runtime_set_autosuspend_delay(dev, ADS1015_SLEEP_DELAY_MS);
 	pm_runtime_use_autosuspend(dev);
-	ret = devm_pm_runtime_enable(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
 		return ret;
 
-- 
2.39.5

