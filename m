Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436799;
	b=MCaMlzY6c/QoOjkiM+HMPK4AXXY5rwMwySkutqlzdt2VxO7ndJHmO77POaHpQvS6+xFx
	 D5d9suCxtfmH8Xvk2L0Wch+EQaFpXmLyksldkC396FLLbUnOVgval8x0S9z8bwnqKEU0O
	 cvg8EQjSoDG+ibcqmRVBN1UCbAZy41EiLdJb7wfS3iaEgaOagbnWiAnTFfJUdD94qqve4
	 vZXnqXrsb147Fck0q8RnCsnT3cgYP0bleIcjTsLZTE6EKv2thdfJmcud1RwfcFL5B5UM5
	 iA/jkXpkpnJZLDJ08j8l9701KL/1o1K+SNAxuUAyen0md2i7XKjmpIIZ0cupTshtOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
	b=ln/wcV+PQ1dAVtWVJjcAUuZXxL/xSNePZZS7OCxjP+1T+yW/J79K541XGoQsjgTMXgk+
	 R9MJTdMQLtsZnQeipNXQhN1PlKhAGQ59YHJTkDxS4lR5S9yE+qRu7zbUSW6m4J4whu37m
	 v9DTZlAF3qrYBtou03wmO2sxPhXTT7aNbvc2BBReESZ8vM1j+yMgDyHWy5G//5mlEewDs
	 6ojaPOMdy96I6Gzt6Ef0foJ3kpGJnkitB2TmhtZyadm1BfOtTNW6kuKVBrDLp3vgq+Fw1
	 sDIomRc0SKdqUDzWxmViF3BxhKMKFcjflZ/zIaZCQvxIOdMFWyjRd7paFyz3/yxP7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PjnFN/ft";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE1A606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjnFN/ft
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1898554e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436797; x=1798041597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=PjnFN/ftF37kx+AE7bznD1+CwUQs0npNbc1GVtoDOf7zQ7sD4xqHe7ldERcUzWLOQj
         IXYeulJb9O0BclZkPac5QFKgk5RNj/DJYT6eR92nyIFHR/wiXYTvXmFBcBG632WJMGEM
         oe9aTwv9Qe2yRtgvNTAAJO7xqjX2IPkPfJyfp5s5M+yvLtRlParJrNACGgthdWOSFcIZ
         /zuK/HwXhvwRn61/76IpIABWBIvFfwcbZech0NbAdyGEHikvMyifW+bnN2MF1Ldy1iJk
         Rh2KJR1X5fxZU0P1oE04+E3UWkFboyWJ6ucPKre0cSXnAvbqXX9xstaqUV5QFcklF8OA
         xULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436797; x=1798041597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=OnYk9Xn0I5N5aZaPeiV7PrMhD1i1yzjZrln4bRLtFDn0qOH4mHM6bbLIwoX4NGOCGd
         NCv76P1PDQVWoFUq8ufI48VT39tBIGWWqY8cmjodGZXLGS/VaWPgGlBa7ztvi/sr1Vu4
         6iSoIEyS6GRqx+h5ZEKumGgII0pCSi1BbHCpCEOoEJQ+bmj8ve+gvVJx7Ms6DwD0EvG3
         lRY32z1IEB4EOO/P109K77PIYsQQVcXSOYe4vIRGKIqR7GmCPH4WMUilONT78zLf0lgc
         CWkV4oEL33+Es4SVlWj7btwokn65Pv26l+C6tZiVn+j95lj58ubLf4evS2IlAVOuOoKV
         zQzA==
X-Forwarded-Encrypted: i=1; AL+hErHHkIBofHkb0ANkw5CnJmop7OS++6w9jDw0zESzz721yEHQEd/XVw3GUpoSxOjL6tn1uMD/3L11fjlX2zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtpv3E15uKeYXP8x6vC8EVvpHzkwgT39Rp5vsLvIlKTEv6QIXc
	rN9ofIjS6LgTT40myZzZapcobl8hiCa7r1J3/Lue23mfKDx88j1Kn+G2
X-Gm-Gg: AZFdTZeHI1ci2K2VH9WwAdr+Hj8CTw/IlYtwOt2jNKJyC4ogipuR3P5aY4PcR6SNb7Y
	UZiMrDG8b1O/NBEvasFrTlz4916AMvFWzsXCSbMyS0WbHAJQC6lVQPH2x8WhmBi9wbOMArLhVCS
	bNJgpyP3mVq27XiHyAaA7l1QPHnQKrL1whY6BebdPGEi4BvBRLPaA38drGIQN/MXGAJzd7+GXls
	P7awET0ecFxMDcPgpLcMsIKHr8mqi1ICHSxpnlAex1owpN0WpBBFeYi3UvuPuBxNwjd+nOgL3v4
	j39PY7xgNcEygJhv+Qycbs/GS3PWRHARz7lukk8elIpv7uaJK8lX1ia9VmeV/bZ6E00L0E1oMtf
	sHvBrITOxD0Dq8TuHRM37kLsa51kuaYBSTU+/BUIVoHDSlcef4R2mg0cEPAFfGyXcD5Lc9llAzY
	Y27MaX6X1zTmUUT5HCaEu8rzZfcGMnj7tSsczEHaHzR9+TlhIGAwCNyKkIcw64bVnaV+S5jIBiq
	AUfOrSwkjoS7mzHzXl3qEFQez4VrkWNc+qXnXkOVP8pY3jZHFsaoZCD1YoOlk1uooZehWjregQf
	tWEGlsYVimcH0euV6TFTKme/7GeHJzDzGnD80vvZx5XgofKecK/tTubynTe7yQ3zs1djrVbYVYh
	jck+Cu+ugoUOUHnLeALxQeTGvnUES57g=
X-Received: by 2002:ac2:4c50:0:b0:5c3:a0b8:a66a with SMTP id 2adb3069b0e04-5c54bfda37cmr876750e87.40.1797436796693;
        Wed, 16 Dec 2026 07:59:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:54 -0800 (PST)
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
Subject: [PATCH v9 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Wed, 16 Dec 2026 17:59:31 +0200
Message-ID: <20261216155931.420378-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
index 0fc9e18cae85e..183115452004c 100644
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

