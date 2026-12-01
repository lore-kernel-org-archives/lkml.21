Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104765;
	b=Av3qAF/IJhd1jxXEK7G3qoAhOdfYWDqpYF0NAEtiE1gczX7h/2Qnj/bKL6bO0OU5Ov3i
	 eL44cuR9yrZodpUUOV2oSxMDH2qEiYVsP48YaFyEKOhiEFqp2NUNcxvrF28d04x4DdTCx
	 6sQOz/fzVO16elr590XBnhCLXkRixtok9HEy5iMSmnqPnk2q85xfpvSkB9iAulFXR8nOT
	 uCbkwtH0EPJDfbfstapqr3aXNhtYxsN+ZuDLGTJb4ATZNlxbK3ZaL5pFjFVM1RxQGjLfb
	 TkN8SGmBmHKSnBJr/GvpyMhhHcl2X1ZaqoELJAOmK99bk0QwqEcIG1yXiNNpCokpVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UIjJ8JYNvJz+31RbEsw8XmU6H7B2waiOGGUyf31nYq0=;
	b=ie3fWrtRCC/T+avPU8QPRdCGZxrvoXQL5XhutoM8cxa3vnlzIEUt+w8zhldIv9YOGSeF
	 1SWeEFNHMPKJCq685tNrdnadpLLb5h+P4EoQhh6eS51643RecW4C60LoNi2UjoH4ouXGM
	 dc3RBMwWpa9V7kMYmPmXF+zS/FzFsodCUK2waydAaL4JPu/Y2TaX+mJzFQZLpZ8woEmCi
	 NC0ybIGLW6jqu01JHn5tfQocjzT+zTMvN3fttY8TNG7jUW55COSwJTzWYSsOZdFPoKdVM
	 e/PV/d+3ccloUCBJINEBcJzT3vWvvvh9kTegu1H8bS4WQci8aXmKH6s4qVPCE9bHr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lw0nYx6L;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8894606A337
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8894606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lw0nYx6L
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so4905524eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104764; x=1796709564; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIjJ8JYNvJz+31RbEsw8XmU6H7B2waiOGGUyf31nYq0=;
        b=Lw0nYx6LQCWnaU96HsV0Tshk97tqj2krk5OMpmaViH+SsKaf88tcKf1SZB5l76x0+2
         f6bEsN8TBA5n5qzIjL0atjt0KK+UmL2wJB0hS1yETZRKjEum28mzbEubDui+8B76vtWp
         iDPm4fO5qN0QOS3TwFQZmE9RpGIFKI0InU4l/AagEjxUTXHvH3RDOPl70amQxKUCnTEe
         WwfDioq8+PIKbvRvo5A1WjosknviE61IIQWXaMmJPBCxj4S0Nfxgy9Sg4YwiE6VnnQ4v
         EYDCmG30T3YV5I+qfQAEQvMzZAC9vZgmYjqHSDoVRJlrJNv7Y0iK+LCyloG4QJC1FoGd
         c2Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104764; x=1796709564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIjJ8JYNvJz+31RbEsw8XmU6H7B2waiOGGUyf31nYq0=;
        b=cqDXyQ5Z3q47hShXs4QZyO3ZNdO0HlLYAUSv3t+GgIoQsDaejF5HaIG8phICQpBu7g
         YoutMTN3CZKNeyW4+6iDQ4goXxxWxJiWMWxlJnwn0xHdLMgqHBXQ9pIncZntqeYYt0S3
         zcueaFtoXzm12BezOB+6J2DkfKvZ91CWcBUNQmHGuAuFBwdhCgPhS6/v66DY0ueWySxn
         wLr8TDDKAtsltlWkdaQyYIgHdKv6U3t/ArUBdlWgXZeLNpdAmhOc5G/el7zLWwheDzyv
         +TsdG9KcGFFXPpLh5dIeUj0HEanG1XrMgtXlztezZVxwgaLc6cKuwQDvWbrpoVUmspsb
         vHtA==
X-Forwarded-Encrypted: i=1; AL+hErE68Jd3Bs+H/ydOMPnR5Pi4a4PT5or80WnbBOGp8OLF5m/MgxiEKuJrdcarLVyvz9tWwMqZUjHDLGkKslI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5CqXfZSQne3ABIsNp8idxVy3onD8e2lkd1OwoI+PFHUDMFACi
	N1USTLSzT5XZgSjSJSeLqFRhvX05HqnYkKPd8jIf6VePJvafEVrUczxs
X-Gm-Gg: AZFdTZeRT9vXpNnuclCuoCgsXukpuGQyKvJTHfYIPK1bOjBU5FkT46NVWourPHOIZwX
	laxDq0CYa9wgqJFM7OFIj/iGHWW+/BiwTcvat8lXXqKJ0sbZqq6ccwrT4vEvkfBNFTrqEjksGSx
	oA0vIKHiJs/S5PRpPHzRi9THwsnjdHJdO6zpQ5o5aqnyE5yZgiPvwj4F6NSF9YgrN9VQOx/4/BR
	JZOi4gKaeliSoNWt6neFQtkJwIW9cj3u6Cx8KoYxEaAruvt/86cDjFeFeKhc4UBJBpbwIl+4GcP
	kVxbOKfGVY7o6WWRQpjZeW5qsHHctNm84P2bAI82p6gF+g+GmMG/I950NtvHVeRLU/JUo9m6sfl
	a+lh4T9V1wxkeng5MBQUsqx0IvrEwWTWV1+kVvT+q51KJ+4xG+kzOhD24pPHsYA+vMZXeT8aj7b
	NXoEyc7fpiJaToaa9EnyTjZLJLo93jzJ/am/JLFm6tSULokLdyrrQ2ZUqp5ew6IRYs6RVP9WQN2
	cVDxKjWt+XpWfanAp0996JsV07fHS/Jp30SHxmBfqk1zsv59CwAQZQVdC0Kqs6Sia8ac8zPwuaD
	yZYk1ULFAQUzB4KNcCHnlIXVtpo5N+n9ePSHASHikPxXyT7N1xlGbUbMBst29K60NLo92aTlo/m
	VtwURr6sNdS4rpR8k/Q==
X-Received: by 2002:a05:7300:c00f:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-3856c9a61c1mr42022784eec.4.1796104763812;
        Mon, 30 Nov 2026 21:59:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:58:36 -0800
Subject: [PATCH 2/5] regulator: arizona: always parse device tree
 properties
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
Message-Id: <20261130-arizona-regulator-v1-2-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Always invoke Device Tree parsing for Arizona LDO1 and MICVDD
regulators even when parent platform data is present, allowing DT
properties to configure regulators without requiring platform data to be
absent.

Short-circuit early inside the OF parsing helpers when the parent
device has no OF node so non-DT platforms skip OF lookups while still
registering the regulators with default init_data, and CONFIG_OF=n
builds fold the helpers away cleanly without an explicit CONFIG_OF guard
at the call sites.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/regulator/arizona-ldo1.c    | 18 ++++++++----------
 drivers/regulator/arizona-micsupp.c | 19 +++++++++----------
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/regulator/arizona-ldo1.c b/drivers/regulator/arizona-ldo1.c
index f8e1d9eb82c7..73abdf344a95 100644
--- a/drivers/regulator/arizona-ldo1.c
+++ b/drivers/regulator/arizona-ldo1.c
@@ -191,10 +191,14 @@ static int arizona_ldo1_of_get_pdata(struct arizona_ldo1_pdata *pdata,
 				     bool *external_dcvdd)
 {
 	struct arizona_ldo1 *ldo1 = config->driver_data;
-	struct device_node *np = config->dev->of_node;
+	struct device_node *np;
 	struct device_node *init_node, *dcvdd_node;
 	struct regulator_init_data *init_data;
 
+	np = dev_of_node(config->dev);
+	if (!np)
+		return 0;
+
 	init_node = of_get_child_by_name(np, "ldo1");
 	dcvdd_node = of_parse_phandle(np, "DCVDD-supply", 0);
 
@@ -241,15 +245,9 @@ static int arizona_ldo1_common_init(struct platform_device *pdev,
 	config.driver_data = ldo1;
 	config.regmap = ldo1->regmap;
 
-	if (IS_ENABLED(CONFIG_OF)) {
-		if (!dev_get_platdata(parent_dev)) {
-			ret = arizona_ldo1_of_get_pdata(pdata,
-							&config, desc,
-							external_dcvdd);
-			if (ret < 0)
-				return ret;
-		}
-	}
+	ret = arizona_ldo1_of_get_pdata(pdata, &config, desc, external_dcvdd);
+	if (ret < 0)
+		return ret;
 
 	/* We assume that high output = regulator off
 	 * Don't use devm, since we need to get against the parent device
diff --git a/drivers/regulator/arizona-micsupp.c b/drivers/regulator/arizona-micsupp.c
index 09a3cdd8aaea..c8ff49e44427 100644
--- a/drivers/regulator/arizona-micsupp.c
+++ b/drivers/regulator/arizona-micsupp.c
@@ -227,10 +227,14 @@ static int arizona_micsupp_of_get_pdata(struct arizona_micsupp_pdata *pdata,
 					const struct regulator_desc *desc)
 {
 	struct arizona_micsupp *micsupp = config->driver_data;
-	struct device_node *np;
+	struct device_node *parent_np, *np;
 	struct regulator_init_data *init_data;
 
-	np = of_get_child_by_name(config->dev->of_node, "micvdd");
+	parent_np = dev_of_node(config->dev);
+	if (!parent_np)
+		return 0;
+
+	np = of_get_child_by_name(parent_np, "micvdd");
 
 	if (np) {
 		config->of_node = np;
@@ -269,14 +273,9 @@ static int arizona_micsupp_common_init(struct platform_device *pdev,
 	config.driver_data = micsupp;
 	config.regmap = micsupp->regmap;
 
-	if (IS_ENABLED(CONFIG_OF)) {
-		if (!dev_get_platdata(micsupp->dev)) {
-			ret = arizona_micsupp_of_get_pdata(pdata, &config,
-							   desc);
-			if (ret < 0)
-				return ret;
-		}
-	}
+	ret = arizona_micsupp_of_get_pdata(pdata, &config, desc);
+	if (ret < 0)
+		return ret;
 
 	if (pdata->init_data)
 		config.init_data = pdata->init_data;

-- 
2.56.1.911.g883d8bcb20-goog

