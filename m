Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=yHBQEt0USj2GbYT3DKYV7FdKR6YCWlIZOGDsie0Ig60AIg2A5WI+znGOiHwORR/NJhdR
	 7xFHJC5OXTPx+Igu9vB20oCTHt4WSBAn5iTb9W6uHDbxUAP8ZxTtqPWrdWLjDjecp2+9d
	 EuCKR9veMDd85rEvf8QWv6irAg2z5d9hLpBO2YVllWf1k9Ekdg0xZRk3SOhrqBqCZin8K
	 w9+5Zn29nRstP3mss/0K8bvN59fdOFSU5Iy/psfEb3FD8n2ci4IubXyP2PY4yddiQb/Pd
	 KEsdfJ0GsPGt2HeqlrKbFYFJmIKRerybY9HVKGWoBobFKGfsTve9VbRN6eUhKZLQv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=h+YLK5GnZoj/6CTuEcH0K/qECla6Z0k2s0Im51eo8MT8C9w7IMjZGyfysS3mN+WpAVOO
	 2Soe98uPaM0pOeIFPsW13uYXEg0tAE8HV8xgJpAmLV0+CC6SUfmnCY+f421VDk1J8sjSk
	 Mi4IzHDwnO0NBU5ckqDBA1rQ6siRCXDJXWSBEzQvjKl0riCSHcGROfKuSOi8xXwq7Lf5N
	 Ptxhi+IIlacOvh5ojI8/H74nrGeEp6gYHRb50ODM9s6A2rhdZbRGqvDxg9acermk6H6r2
	 8/qBFGevRswH/acDAMMZ+m9WwxaAuykictnMJ31K7+nZDVnfJa9Tx/pYreHc8N8WlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D1A606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1005246a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PIVQOUT8RAfd5cenY8aR8/WM2nb4Ze0aHYmxPwHW/ERsNjRvWa0/ntWvBQ7jyXC2oo
         5jAB4RWHiJx3vcuFbd4am92XRbuE6stlF1Cgl54SSRnKOoAtXBJ4PWfcG07WQJssc+HL
         +ds0ZmEmpQ6vMu7H/rWbP55P1moV0OKjbC88UWiUH7hcPe9BBkTcCkYVS2ozwZugO06L
         QqMy3ghYnStPTkShITzvNEQopaEmjsRsEbifG8KNvlqlgPQ0xrj6OyywjMPjiJtAfSHE
         XuTQ6ZX3xDwdWBRG8pjgDCX1Lka3mnFpDfttG2EWyxPuUnetkqmegBZxJpXy2TTu2uUo
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=TUVQcXgUHutk+yJWq63h2J6hfCw5YWxp2b6hjAYQ13YyBeE3JK13weDfIeHzBvMwlA
         Tr5yms50bfBwW4Ywk5JRt5QIcy+9SOX9nuIcSYnt2BnVpSwXdERjcx7l+9ee6yH1pNQZ
         bvK0mun71EX2KQ4XlaY3QYaCP9dn83jVvnXoCzjpzXOvA0yPc1zFLL1mEB+hIXrK81hg
         /LJDF6J0RFuv91r4apwcxrpMWWouFlYWxoFVm118XL2+4ggk+EpglpzVCE6qeGDe1Wqx
         ykH7mmDZob/lsEspyxqOFxgbhSmXRTORfqX6bODvb/zb6RIy+kwIYB8LH75YKLFC06JO
         BYtQ==
X-Forwarded-Encrypted: i=1; AL+hErGAHKoP3TH5ecxM3qAN/57iErWV/lEozP1TdjiUfHzHeTSzmMswDQ/iV5nMSfqZnKv+nleXcOTA67m/euA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/wcNlkZrzj2kkfA9AM/zFVKU+3eKDUxOg7Dok7Cd2Z+RbRM/A
	FUa9HZ5+3gIdERS+963Od0sVPzeDv7WZJwneaZy8N+FCNbmqX5madwiGeLW8aMx+qXY=
X-Gm-Gg: AZFdTZeGJY+tQzwI74k9ah4ej2JTiSaRUWn0vJNCnOHhheTt7AVe3nuXgPs6oEYQf23
	reNynuvAsc8HUG7SHxbTdd4ceDA2tbk19OuhtgXduZuM1u513r1bytGG5bkgY6Az1FvxFbhj5AO
	oowTaPp+p5GarqKZ+hTu60ZG8NdtvN8lzBz5seSq1CDVRbaR4fPIvkRnMMEdH2RWsJOR4ws/YYP
	3PfcMiJ0POSM3TWLhypGdqTpJ6uYXBAdTA7q2MT84FW0BymcCDA86jo6dTkUskv658ZXX8dhtX4
	r6lHPhugqPvRCFdL8i+N/ulRJb6upAFc7wAUJkUUeIGue6HocHUDsOVdSsuo30wb6nHfNg+30+2
	K3s5Y0ppIhn14ftWoAQc078DG2W23UZpLYf6OHAM3KJtxMuXfxJdWs/dkpDJmpR/hT8mhHU1WFv
	NxcDH2CYkhBWABBrr8SQNIPEEmIBIBmkbPhWgeBEZR/3Wq12CH12oixSbPbJrqVd2cZSWNIZ3SY
	/2mCl8pAiLOHk8KdB/C8U2mXA0z+V3gsirDP4GIkgMjJed8Sd6OFvl49wHU3Vst2dVZ8mZ5y+es
	dfY+rlxrLzLS7VpbO+B+jxFXEKredndFiE061sj2gIZT/woMFolKyNzompbG8MMiSyaki0BfeBd
	XaxbZsTvIRAJwX5j8rQGek6rsycYik5RSE3eyxgw=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.56.1.987.g2ec0ab4260-goog

