Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104764;
	b=HU4SmxHy84fs/bGepTm5k2yQUJWcsHxyMfLPCYNx2INj34O2fuAHIUdZy1m2it7vm79o
	 iYJjGNA6NXsp7oQYW/yZeGx77zUAjOqP1VSN+MULSdwBPRZl25/NrzkMcSPgeFLP3ckhe
	 0k8qo/sw7UaBwaQip1b8rHFNcJKYbtynZs0bd8RkgH6mhOg8eWRygdOAJJhmyWUyINpL8
	 iaJtAlPbf3QQnjy5fNKJtk6/AymceaWoFOY5NLwP5suNTHOTO86Fjk5ox4sZAK78OpA3/
	 jLI1F0mdOauTPhzxiFDA01qGaqg/X1IBDi5iWfmvmaiCW67Eh6ryd7RlF1oXrnH9E6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hRZqlXhmGy1iXEQWQH0+5h06EwVDKR4JxzjqyHwOuCM=;
	b=ef5yMM0GEQ7uTDwO4QwOAcfGdiacFJRr6XK/uWt/r/ygeXaGN5AVBXArPUjdhbbX230o
	 64hSeG7Tdd8YWgxK6IKeooHyFKt+Br3GumaUZtgc3XkLYOxF6LFQHWNfRJqYBPO39E/QL
	 oKS8b4NV8EMtiklbLg/rsU78id5yXovypRL3+J/7E6VFQ+r+j90Le+tN9jFx1VnD9+Az8
	 uJdju8GoC80faqeJgYx+lmIhTHlb1co1pp+3Y6gTNsJz88qoU31nXiFEWc/yUL7rU/75S
	 wqb08LPAJM6Z5zENkGSMvQSE7yZcKX27lMo4r+x6t4wN4o/h3W+iNIuubfXbmYTtaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X95D2+bO;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B166F606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B166F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X95D2+bO
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso15651016eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104763; x=1796709563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRZqlXhmGy1iXEQWQH0+5h06EwVDKR4JxzjqyHwOuCM=;
        b=X95D2+bO+TnhJeV+QMBNl4MqVQAG9CLAgE/mpe3lLRssVDbT0KVwZx3ogDB5PqmUWe
         qassbWBVHrwx98Ax1Eo2ZlH+JPQYCQfa5FIZH8kaGSVLAkiq+jT7HaAGdPKPT1oLa0TQ
         nFF0HiqFpkTOy0CDcmpkyq8FxJ/TNLz2cmM3K1d3lU/TqCfm2WN/8lqwNIs0tyY/Xg9r
         Yea8GUinrD/P3vxEGP3QpKB3yupI2z6vh7QvI0JbOSInr0hQIBAZBfFKkRCQWCsXnr+P
         fwE6gC5lJapV6Q06UdiyXVclStHo73qayvxLFP73GBzkwECVsLikrVWG+sVdTr1a4K6p
         vjeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104763; x=1796709563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRZqlXhmGy1iXEQWQH0+5h06EwVDKR4JxzjqyHwOuCM=;
        b=AZsB+gmAuJq5rJRU0vmvF+a67y+/aV0pEueJfchdfWLELEbC5ANdSksbHqkYmesdRb
         NQ97O7O3AaYFlbW4lwvHwvyIitZXEwTYpOkT7tZ4rO4nNC98VdYxRAzK+BUCj2u+4bLn
         Cr3ih0JSNE5xYkRRpC7ET8+SL1VWwV9NbzdSNZBGwuXRr2uz9VkltN80K5nn/v/WBiyg
         terBG7ha8cPXfZ8TBO2NRJSXIsLmEDL9qNmQQW0i47aWdmKQcOtMtkZAk+LIoSD3obR8
         J6/eQ8LgDKzzBoSxmXfPAIv5p48Uydaqs21ukQvzSPnBVbS3Spyk2Yx/c1MctsFsQg+a
         D2Rg==
X-Forwarded-Encrypted: i=1; AL+hErEjqUEdCJ2um6W+8eooQ90Do5UWfpechbeXIXi9l17TPGwMt7BRqwagHQ+0AX5LlgvUK4lxPXWonHVtj+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LZaiwnbWJybddyfHbU6KKmbP5Fo8UXJo8rZq3J/FjjthkRQyK
	xjdptArSRV1eLtUQEx/upyw0ia4w6yCQlD6416/eKEOo1+f0JPWRs092ARLMfw==
X-Gm-Gg: AZFdTZctkCFZrdAeNoTzfmN8sW2ymY/sg/4PUTsJrLBcaIB0MIiUQ9dih21ThKpy1Sd
	yvUGsHwfA8MExy2OYOK47HfCkQLttakl+9BqQDeu81nZ4Fx3BIPxSbVFPChq2cPT5OmQGJw9AMH
	XJKSOJL29WqWrZhsxgaN1S15D0KXLGbOX2jWuFT67eJJ5RrUbaXofZnU/NuVudNnb9PbtgYv1gB
	FOEJflnlVFH1rmTyjrwEgyumQI5kzogz+DQMOSKjR/dPELz8exx2O+JONGPA71p+Qkl3M+wXlS8
	9oyLhaE/rRKScnkNOcFsvOH3DpKNsdaYbs/4r2SOEeXNPH+NNNQMI2u6JX77ngOQk4rVFnRnk61
	AIAkmoXugFuD27JDwDmFo7/nJmIydxCH/2IE8oDavJ74K25NKNrqRmDilOHOtXPidvdnA3SAqxf
	ftG3S9IfP3tYm5ajy+0AXtFQLskuT7lJNPJvCdqLma6ZKsCgfybg0A2Dwf/ntBxcEv8gBXfh9L2
	75V/PZDI1biXZIY9OluZ6HpDSippBwH4yKca8pb37BL3rJ58P50dfoswvhxmUm55SbAUUykWDFt
	J05GK2uM7wZJudxP/fjgFvj/ZXzX+bJrfQZkc5MpsRVy7XsrKgkeOFaMi6kZXBWrAzlIlchBmfR
	/Jr3BVbOUA+HCbedv
X-Received: by 2002:a05:7301:6187:10b0:386:a193:7eeb with SMTP id 5a478bee46e88-386a1938b8dmr30857492eec.30.1796104762747;
        Mon, 30 Nov 2026 21:59:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:58:35 -0800
Subject: [PATCH 1/5] regulator: arizona-ldo1: fix OF node leak on enable
 GPIO error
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arizona-regulator-v1-1-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

arizona_ldo1_common_init() acquires a reference to the child ldo1
Device Tree node via arizona_ldo1_of_get_pdata() and stores it in the
regulator configuration, releasing it after devm_regulator_register(). If
gpiod_get_optional() fails (for example, with -EPROBE_DEFER), the
function returns early without dropping that reference.

Call of_node_put() on the regulator configuration node before returning
when acquiring the enable GPIO fails.

Fixes: e1739e86f0cb ("regulator: arizona-ldo1: Look up a descriptor and pass to the core")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/regulator/arizona-ldo1.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/arizona-ldo1.c b/drivers/regulator/arizona-ldo1.c
index 0e28546a75fc..f8e1d9eb82c7 100644
--- a/drivers/regulator/arizona-ldo1.c
+++ b/drivers/regulator/arizona-ldo1.c
@@ -257,8 +257,10 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 	 */
 	config.ena_gpiod = gpiod_get_optional(parent_dev, "wlf,ldoena",
 				GPIOD_OUT_LOW | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
-	if (IS_ERR(config.ena_gpiod))
+	if (IS_ERR(config.ena_gpiod)) {
+		of_node_put(config.of_node);
 		return PTR_ERR(config.ena_gpiod);
+	}
 
 	if (pdata->init_data)
 		config.init_data = pdata->init_data;

-- 
2.56.1.911.g883d8bcb20-goog

