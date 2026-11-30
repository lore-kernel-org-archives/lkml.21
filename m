Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078013;
	b=OjLijoTMLSVylMsvL3t4GYu9qrgFSvnHcrpG1xlCW7aUWbAuA5+nAu/Q8H6lQxmmDGB9
	 k562em93MrjGMc4wQtq296Bfc5upf+v9LOUzG+AgsVDmmcljH4MzkxQ8Gu4O1FuDYWKo6
	 LnwHPgkyy7QccHVlUCeb3NuwmdBg7im/SCXTlwFnigzmCpte9esVGc9G0sk7E8Gg7jSRv
	 EnffH2Y0jwqn9KGwGWRVWqCh8yinwDZbFNhVVDs5+PRd/RqwAHtHFwupqpzZl/DkDTCJ+
	 q/b+8FEDSa7PkNjiUzG5aWUtkWviJZ8Iyxhy2YXsOj9Vri/uSVUC4RK7P1Dn8G5c8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078013;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
	b=hgj6pKQpZP+KUlF3B9mPMCY2IkSFyOZ2x1nC5RTW/7KZl+BiNqamVb4lAxRCO08hz0zz
	 GX98tdAtundrofJc9BYFAPwyux6SHYeutMVKn0hz1ozDyqop8r1B/d+uUYPEtQ80qoR/j
	 I49po0upG1wsG0b5sl4QSfsPkP1EKEJ2MjTF5pOUVhxFtFdTvhzcV8fnraGEVF8xnrP88
	 BqwsM5BgZYXlI63L8u/b1IzygujPMiSkafE3d8nXgRJyI/4YluKYuh59bCNGQtNfS4SuQ
	 j5GUDBD/B/3dH+nxDSpJcC1N7mEqEhMemaNDca9ZLaAGX0wE0v7B42SBKQ98+rl/LAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FB1606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FB1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WcGci8LN
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso6768289a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078012; x=1796682812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=Pgx+ViEqhrgfvDpfUD7p75vbUdU292fdmZPnkkNzd2J7nvrjdPTjFVteqLisEd7+tM
         DZQg9XD796UbK5RW5Z4ylCxJIkt4GbhWuq7Y2WnrVukJ4tK0kUzT2eMptEQDTsFkRtrP
         RjWjj77fnpbzm378DXsx9cDoeIPkhs3goS257kABdZA9oy58dvvQu6QOsiDrq8QkEh5j
         DoAjKu4HTWsysloEt06CfdP2iibutOGXXJVgciqey7VkJdJkGgaspzqiO8rgbplGp9Kx
         ayv48IwSno3zukc12uLySHNoZeejhlC8r4YGGGicRuSSvZffoXGUZhNNKnXg/YbkX5NE
         Lu5g==
X-Gm-Message-State: APuU4Z8BLImu10gpsnb28MhNr/HyVLTuATO7d4Gyd58WiL1OeuLJke+Y
	8gO1EjYSCTU3dzMCDyTig7dTanJO1fJ1FuSJTmRztvLP1LxFu5gqaXkkEbT86pDbgT4df81cIja
	ykphtt3o42l4rxrax7V5QP7YJ+W6sEZtQR7eDzh4yIRqwAcZjgUZuUEEeaQoG6tldTj7mlqiT8m
	fY3/1XQ3gF1rH1CAZj+PRzGdAwFqe/M9yX54F8Wh/IaK9ESQm52q4aT54W4ER3kF80uyjMkgBuy
	FaqtsEkQWYF1JlcCafH7Io6
X-Gm-Gg: AZFdTZdPvqPJCz49zbiudwKzzRuCc3xpV7QtiSBuOg5bQNlt6hOG29Ov8+EUjkTaVEZ
	q8Z4aaTp7AlWrgbbxjONvPVSVxe3aAXoLKMM2PEgUKuGCRw9v6bR+TL3cwu+msOuPtiZn2yIFJY
	76orTUk1XK5qaKSLn1D+XxeCR6eDNv2zXlNcDzGu1gjDrq/lRgFf2zui2UiGMk42fnjx5pdDwdq
	bVE5EigXxRcvcJbYGdsgKHJUwOG0y2e62nE5CIe0uTrIYJL7r6mEGprCdopIgBKv1N1iyTCM1QE
	CY8gXg7o34TZ72qdHoHVKrJvem+xE8ILhRfnpLwi+G+4kewuNovu9XmllSdfW6wlwk0W7fcnDUz
	FlxmheISuxefku0+WwVZTSuavEb8R9xjfDZho8hzWttA4ytNxoVdEdiIjj7WaxM4yNULXXxP/Bs
	KjBeoTxTgD4kppKN5eV3h95eWj2angeWjrPRJ/E35HWVA=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr37294509a91.59.1796078012094;
        Mon, 30 Nov 2026 14:33:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b517bae3b2sm3081324a91.1.2026.11.30.14.33.31
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10891776eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078010; x=1796682810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqvFTN093f7hbT6/AAng1pu+YkhCaCRHYOHjxqd9NuE=;
        b=WcGci8LNGHXdxH/X6XWqO/vjfHeIeCbuLTzhL9TQkroqP+C3u9SYwGaa+vXyKFnD3v
         yFYZ2O0zDdQZ2NLj8m3yuEq4g44A0ORsay5Pkim4Tv4WnqaakUIX4g5CqO5fM2P6W4+g
         kuD1m4XMjOi5TAiD8Gyp+32yVBv22Ig9Qni5A=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130971eec.36.1796078010244;
        Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27130935eec.36.1796078009402;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 2/2] hwmon: ina2xx: add support for TI INA236 power monitor
Date: Mon, 30 Nov 2026 14:33:10 -0800
Message-Id: <20261130223310.2979752-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 shares the same electrical characteristics as the already
supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
alert support, update interval), so it reuses that configuration
verbatim. Add it to the chip enum, config table, I2C device ID table
and OF match table.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: forward porting, commit message, comments]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/hwmon/ina2xx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index aa5b39a87622..82598d3fac90 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -126,6 +126,7 @@ enum ina2xx_ids {
 	ina226,
 	ina232,
 	ina234,
+	ina236,
 	ina260,
 	sy24655
 };
@@ -225,6 +226,21 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.current_shift = 0,
 		.has_update_interval = true,
 	},
+	[ina236] = {
+		/* same electrical characteristics as ina232 */
+		.config_default = INA226_CONFIG_DEFAULT,
+		.calibration_value = 2048,
+		.shunt_div = 400,
+		.shunt_voltage_shift = 0,
+		.bus_voltage_shift = 0,
+		.bus_voltage_lsb = 1600,
+		.power_lsb_factor = 32,
+		.has_alerts = true,
+		.has_ishunt = false,
+		.has_power_average = false,
+		.current_shift = 0,
+		.has_update_interval = true,
+	},
 	[ina260] = {
 		.config_default = INA260_CONFIG_DEFAULT,
 		.shunt_div = 400,
@@ -1140,6 +1156,7 @@ static const struct i2c_device_id ina2xx_id[] = {
 	{ .name = "ina231", .driver_data = ina226 },
 	{ .name = "ina232", .driver_data = ina232 },
 	{ .name = "ina234", .driver_data = ina234 },
+	{ .name = "ina236", .driver_data = ina236 },
 	{ .name = "ina260", .driver_data = ina260 },
 	{ .name = "sy24655", .driver_data = sy24655 },
 	{ }
@@ -1179,6 +1196,10 @@ static const struct of_device_id __maybe_unused ina2xx_of_match[] = {
 		.compatible = "ti,ina234",
 		.data = (void *)ina234
 	},
+	{
+		.compatible = "ti,ina236",
+		.data = (void *)ina236
+	},
 	{
 		.compatible = "ti,ina260",
 		.data = (void *)ina260
-- 
2.34.1

