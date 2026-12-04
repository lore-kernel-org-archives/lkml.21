Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364397;
	b=Ws/u20IU6bGls2YxEeTeeLe7Zidp8GFffxbgpQ9Zqr87F9WZRpnLM/P+QA4V/xPxFf7H
	 68QPUHptUZUioQLXfEPglsI8MH/VZUnMPXpu2mctGDMeKb/8dLi9/DAbvK2uPzzvYlmO5
	 7JGEdnNLwW4e2oH3g4GwoCfCTPkG+RH72z3rxF/fA5pjpdP7BPkqeOOr2TJdoXwjNF4ZD
	 SE1VycdaO9ptvrODO1NxPHfTI1zUNPdFecQLCfDslOGWiB+xZvP9RD+j8/sV8Dzb8wXwD
	 dTxnKVKPHa7D67Erv0JaHzL0/loA6BOP00fHn20h6KDj37bJCTQhzPQfETYN6pYXOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
	b=TW83mMO7k12He/4mkdLEf32F2jF+E3mlFSXLxhNubJNmrDuNgy+pA3J84RpswUm1+Sxh
	 KZCFHL+xmwfPq6Y9ORrsurrzHGIAyH42ZJ8DT/7O+YcyQftE1/8lrJL+6Qk1yvLVD/xNU
	 B9LfSdOTYMB/HNKumLy2UmWl6FYLBh/oFLERdN6rmNMJt1rYFn3xbwd3i7AzA1VxjAvlI
	 TCjOoUlkOGook0/wEHHCvisJRCmc/YRQZ57SD5ghRascJhTNa5DpMjUeFAP4Xirlk7tAu
	 grc9ZUv8WYRkyH8t05nlDyucpH9AwY8XDF+UqTjDqnWuZncYJ5Kd5YIxftU6WeQeIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB61606A686
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB61606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b00804c30aso369801fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364396; x=1796969196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=jmGc51A0KOYc5BzTv65eQmwrMibYqFuCHK8V+UNwLbSKV+0R/HA6+KV3DS8O8j6FOC
         lQMTlGoeZkBYPv9DqkZFb4cN/nodyTK9rVlolyE6REH4L+9J7KYAeLJjbyeElx4tiXU5
         Mc6T/aywHgzyD9gIXBI9XO3q0MeCLngSKkfgNlg88Gd5GaBs41N9KiWClq/uGtzFaJ0j
         TQxBSn2v9vg4tH954aZOqsIqMEDiqbPKZo1l8aXiCVGqgi23MwR6qhKX8GtW20Ei9H9v
         2KsKCDmZxvAJ++QZYbSZUX/8wmEG6qKymZCnJLnxAUtQZd352JYealXzR6RIecJwdw4Z
         Ehcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364396; x=1796969196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=Ywxr1/7A/BvmzrBz2KdZiMFwBBMV862EmP1+pI43FAOzM0Yjq8ILIS4cxWfK49EktY
         yOaKGRdc4QZ/DS90mMiBP2ZDt070VAH8DreJIvA9NNwdnjqkaKsQFf9X9nA3blZmHXzm
         ERk0cPkfpaLaSCGPcPtYVb4mHxSue+xSLl71Gq+xc/L2MzvrJKd7QwkWi1q3/+TYSjVR
         fI1XsEtXymfqREp9gflAD7bPgUgSs06lPB/aOA+bT45FlqKKtMWkesz7cJsCiapXFTRu
         Qn62nEqLyivzoM/jbVtjYa2Fwotqqb9C8dzOPqssrSyeIarMr1LoJIeA4XnIZo+t66FH
         Z2lA==
X-Forwarded-Encrypted: i=1; AL+hErFqVx5Uj9H2sA3N0tQcNsg37OO3q9xae/qw72w6Zrw4AUwnUnuh45OlCslzt039cLqHfkHZ6lS3gQo3B7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Lv7Tf83GFKVxvui5pAnkBsleiAlcbTJdyQdxINUdNPudT2Z0
	6d6Xz5retsoKRvC212Yk8a/Jm2XKrH8IQn9mSgzAAqftq4tFII1s4LVI
X-Gm-Gg: AZFdTZfY8sbFRB2dzVRe2XAxzfRbrKRz9CKbpUMzekhiqceh2e9giFqDulOCOzrqzLt
	WetcA7Sl0XepRTXubs3mHY0y7tb9qvLBMH9w8A01iEgJbVCnyxihzyb9Kr16tMH9LXakoS2T3fY
	iC81TfdzXh2QjocxBYSpMWhsa67vxVYqsoyd8Fwxd4WQaBEKT8WzkV1bwTsDYYg0g0AUuETNOIW
	oku0DO3X4SGwZTJ9OoD0WiiogN3UCVoFkZAKSPesE/H1hfANLY/uVl7wJFAIXgYwrlE0kne4Y3r
	KrlhgtSM62ljZoBD+dUbcdTS8qX9XSZhMAok7sm/7Up8ytTxX3xL4BdHazjSFDiRGluMY6semH3
	ahVOqmy8TF8LQc4nTGy8D+F59N28ZLL4xGbvqECyeexpK/fhNY2G3eWxsT8vi2MY2nEV4bciYr7
	rLPwhdlffdI6jVySJoLkQye9imfudgZ+cdGaRFxXwWta0yhyznIfkRUBKz1QDWZEAid0LDHNF0W
	Mzn6rZjJ+FATHWi+cTNUv4WWOLA3+n/e8SUQsV5XzmU+0hqfAbMV8IHNv9OWlKdF2gPhIv7T+bc
	QMvQPSrxGvf9FgYaz6ilhf01576cKoRyfPfB/MiGqO3NxL4dBf79lVuzkR9Zyo0AgRHIS+2ZsAD
	2KjYqrxhf33M9aYVxQPuIH6EkDKGs5ak=
X-Received: by 2002:a05:6512:693:b0:5c1:5b06:27c0 with SMTP id 2adb3069b0e04-5c385f4676emr155254e87.3.1796364395520;
        Thu, 03 Dec 2026 22:06:35 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Fri,  4 Dec 2026 08:06:05 +0200
Message-ID: <20261204060605.20688-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 supports a dedicated main power supply input alongside parent
power supply for its internal regulators.

Add support for retrieving and managing these supply regulators
(vin-supply and in-ldo-supply) using the regulator framework to ensure
proper power supply dependencies and power-up sequencing.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/aat2870-core.c            | 5 +++++
 drivers/regulator/aat2870-regulator.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
index f5409dd91efb3..9017960ee73b1 100644
--- a/drivers/mfd/aat2870-core.c
+++ b/drivers/mfd/aat2870-core.c
@@ -14,6 +14,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/aat2870.h>
 #include <linux/of_platform.h>
+#include <linux/regulator/consumer.h>
 #include <linux/regulator/machine.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *client)
 
 	aat2870->reg_cache = aat2870_regs;
 
+	ret = devm_regulator_get_enable(&client->dev, "vin");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n");
+
 	aat2870->en_pin = devm_gpiod_get_optional(&client->dev, "enable",
 						  GPIOD_OUT_HIGH);
 	if (IS_ERR(aat2870->en_pin))
diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index c2d67f99498e5..aea9a5526a110 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] = {
 #define AAT2870_LDO(ids, match, vsel, vmask) {		\
 	.name = #ids,					\
 	.of_match = (match),				\
+	.supply_name = "in-ldo",			\
 	.id = AAT2870_ID_##ids,				\
 	.n_voltages = ARRAY_SIZE(aat2870_ldo_voltages),	\
 	.volt_table = aat2870_ldo_voltages,		\
-- 
2.53.0

