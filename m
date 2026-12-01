Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104768;
	b=lehXov228FT1xOvtZ3ZgQzGMfsPI8SofgfmMXvZXIpMhRRjRSVqXJr8d1nf1ojQob/T6
	 x2Ofi3k1P0DCDhuQxRv0RP0GtfzDmgkTTbUqf35z5v8g4D2MlHwstF/ZpegADdR4/oBij
	 8DI4WB3P0RiZjPbsRL2GBy33alnA5DAgduB3DcWSnTYs6NaY7esc7g02I8pWendnNSgoR
	 gqNOt7K50DEVXEQSEuZeeA2j+zQPn7UkJsIqsWpS48oUkp1CMfvtP0lJ+icpDcUyBF11n
	 PKEpMEcHRcU07X8OPfeJrf/XAXxKwjNwjEcBgFrH4osi4BtvZ9A+RtN5vZWwp+dGRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NxyMrO3v5kEJpBl6bc8SjB9WF2MZlA61r8r2J6YtBK8=;
	b=W2i6oSgoed/CNmxoK2Vm4OygQHRJ9Eku0Ksvn/78w74iYgLQatY48fCs6WFP34hCbq2q
	 sLzcN6FEP/wVyCLJwJk63N0ALIgCTy+rx/thyGt2cQ/1x2bq4wcmyZQH9UGpow3Wn9+mf
	 4vVAJgQ+97FrXrQXfEHZfSMzkXPXiquUlE6tVRp6kfNxtzPSLIOA0ly7kbIi6oTFVSWwt
	 acCDfvhIxpUpGJAtIkj4/7Q3UELQpa2W6PnsKZUTK1lRqYCCP4AO9/Dz5dGesZxqPdVlj
	 62U9oKiW6ahWKWTmeux7YobzpeRjefzYhqdJjXuB2C33PcXSo6Yzx5d/TILY123m8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlKxoe5o;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5E7606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlKxoe5o
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so19686089eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104767; x=1796709567; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NxyMrO3v5kEJpBl6bc8SjB9WF2MZlA61r8r2J6YtBK8=;
        b=WlKxoe5oQTehoRABpaxjI1dJdcd9ovy7kost2a0sG0Es9xS+7QMYtdSA8rSLHcDdd9
         /545MzApuwD49laGgHhbVDGd72YQ0qMOymTU06QsW1OTR4AYHmyRHN6O4uWYcY8sH8Xw
         8R+PWSscZeyBzDS6L0grweV/BhgRVIpbAeMgS/S595XzxiYgNNwwRIn4nVobGGKstF0Z
         svg1aWs9JdbzkGXr0Qjbw538EZqM1+dKInyq1eAQjvc4ecnf0vWsbPz+Ls81ibdW//qQ
         mrfYxYyBDFpzSpb41C5lr+OPqB6PPLFEtYB5tNRXQ8JlAV1zF/rQ+rTADsiR6hQN0Hn7
         pv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104767; x=1796709567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxyMrO3v5kEJpBl6bc8SjB9WF2MZlA61r8r2J6YtBK8=;
        b=kepWv80V25XTPUtzlSBmRPLXDzbTRj4hvsu17s6rRF8nTCSGqOpqSdo2oTp9Yoa8Ud
         pCrOzD9Jy9AElHY/Q/Rr5j27rS/D4siDGtVMY4//nKtu9DYxcKaMECqQ50UYYuLSh3AL
         PrpnGXEbanT/VrEGLaA3cfqbaTtuLQ0hcIxQ3Iby3HdWgn4LGTeEzGFRW4b5H4kdkd23
         +hMTC9aZUqRXv9N4O4M2Z6M+4XEskv1bvGLigqiTL1Mr/PneTEHwLnGhfttmDVdvNnuY
         5PzQ5muGoJpXAKHYCfC2058lDdAjVFGrBjQcDZfQAlLV1lHwH+rxysfmSZ2ygAr4quge
         UEnw==
X-Forwarded-Encrypted: i=1; AL+hErHFECqaPicobZvBhmfBYrgY1r5FjAJq/5WFVpMpIQ9FCDSgBdTNCbZG+rKZCy+LuGs9XTnr4dAN0GLnmeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9slKjwD1QhR3p10AMY3zpYAULuYOkr9pCYM1WvlC8bXLyZNnY5
	KZo1pgFIk+VX854sjGVy4OwogQw1J14Hpfsde5EvSPEimpuMgC5raW9f
X-Gm-Gg: AZFdTZdQUgJk7QJEDDgmWlkhN50N0CyOXb9owtDzND8HhVVZiXfk3xMSK7d8S1cR731
	GZ0Q94xYhuo7zEvSR2PwfO0TqSORiuFgNP/F5doG1qG95M7BfuFkTw2t6Bs4fUfvHC/gghB3WQu
	+cA1C/KWS43YP/M14hBfynIJlbpiVWHBckCB3UwPgo+c+FahNnnQJbgeqjDUolWhD9pjcT587mn
	kgwIAY9H83d0C+ak7I4R0Dmo/X157WHvUyLMHsuSKn6PMIDrdju0WgM+EJ+VyTdHxYaUYJqi0LH
	yd2s9IV8smc2M+sT35XhbQNjd1GGQXiCiSzMwZeVRpKiHXbn4f6yj7xAGbkdPIVO0+YOVznVpU7
	aSjKBrw+vvtXQjNiGrWRK3Era14Rq2YP2YC1cCKNUOpCS4JCok/TYpiNYyGLWgj704Y1VH5TuCe
	iJKmXTXi2nPYNC5k6VBkHoWW4BK9F+wNZPjt51l6EEyUqs80ed5lVvyIdTGtUXTCWFqTMXIFwxM
	awwsgC1ROusQUL1ooQRb4P6tneYDx+0i7aKgxY1K2tCFL7ZKdsGKQ0evXEPjIenFMfKey5TXNq+
	wCgQsazLcg3O5PIPRe27nJatCy4m9XVAr0M1dkplOXB4+qXkUpJ4aCVQtG8QpesVb6Gtx6tRvBH
	op2ZIiDrszqOPKfcE
X-Received: by 2002:a05:7300:cf87:b0:386:565b:4f9b with SMTP id 5a478bee46e88-386565b529dmr28186698eec.36.1796104767100;
        Mon, 30 Nov 2026 21:59:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:58:39 -0800
Subject: [PATCH 5/5] regulator: arizona-ldo1: clean up coding style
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
Message-Id: <20261130-arizona-regulator-v1-5-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Use standard unsigned int instead of bare unsigned, align continuation
arguments with opening parentheses, and unwrap a short error log call.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/regulator/arizona-ldo1.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/arizona-ldo1.c b/drivers/regulator/arizona-ldo1.c
index 2c1bf034095c..d284f098a6c9 100644
--- a/drivers/regulator/arizona-ldo1.c
+++ b/drivers/regulator/arizona-ldo1.c
@@ -34,7 +34,7 @@ struct arizona_ldo1 {
 };
 
 static int arizona_ldo1_hc_set_voltage_sel(struct regulator_dev *rdev,
-					   unsigned sel)
+					   unsigned int sel)
 {
 	struct regmap *regmap = rdev_get_regmap(rdev);
 	unsigned int val;
@@ -235,7 +235,7 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 	 * so clean up would happen at the wrong time
 	 */
 	config.ena_gpiod = gpiod_get_optional(parent_dev, "wlf,ldoena",
-				GPIOD_OUT_LOW | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
+					      GPIOD_OUT_LOW | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
 	if (IS_ERR(config.ena_gpiod)) {
 		of_node_put(config.of_node);
 		return PTR_ERR(config.ena_gpiod);
@@ -247,8 +247,7 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 
 	if (IS_ERR(ldo1->regulator)) {
 		ret = PTR_ERR(ldo1->regulator);
-		dev_err(&pdev->dev, "Failed to register LDO1 supply: %d\n",
-			ret);
+		dev_err(&pdev->dev, "Failed to register LDO1 supply: %d\n", ret);
 		return ret;
 	}
 

-- 
2.56.1.911.g883d8bcb20-goog

