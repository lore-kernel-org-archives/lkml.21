Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484400;
	b=2zdewUE7ozG1JI9r5Ntbpc4Ex49mYKXR+9jLo9RdHnGWNPvlyPKzNkOyKpddHXxsh1zp
	 ryJngKEIC4jKO0Q00DHoR+9hlS1QigNPZ8qPRENOio3WRCNVswamsteCYODl3RCBYXSOx
	 PMdtz0Si28lB9uIWriHc6GtYqkMz4LapMA+C4SGj95TDuRFwAy9FTsoMNUCoVasWbDi2x
	 Mr1MG7dNabf7vrSEUEqCU2+dgCOwdU7XaKP6rQ70Ro6YdaDGzVdFoh54oUSoGYPK7EIcA
	 lY6wQsfHuw208DOyN71PGbIkihn6itIK3JUXBrugXuoM/kxnMBh65FbCOxS6sPSyqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
	b=ywR3nXq+c2/+OGyOsa+d7s8TyeW/3sgmIzvYTPqbhmizlY8TC2NdW6d7bHBc5RM7qvBq
	 LqdiCh5IKJwyEE6fO4kcVyaxukLJ4cEDsf/nif8hJ56NrZOe4UcSwpBEDxzGPnRaOKj77
	 +sF5VxqExi5Q9xsUo7QFZvBq6c7Nn6TzvuJ3dAs6Rb38b9iy+bcrYOsghI6qDuSgzjcmW
	 7PV6aCvWIM9HDY3b8KfZSwn4KK4/CE8/z712wtwh7omy/F6/WF+dpZd4jSuUrM2DfwGaT
	 ciKyagdtdhZETbNQHUxldRP2LavPtA0oa0uMJkOEJuS2nJG54JQ4ziUq3UPRdU48Oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tck4jJnp;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88099606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88099606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tck4jJnp
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2159200c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796484400; x=1797089200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
        b=Tck4jJnpy1hG4OhUERLvcR5W8nTjG7psnbGVdz3oI69MJK0deJ3ZoDFcv7pJ5EOln/
         U6aGBPMseEQvaO/wi9Ga2/8lhTYpeGAo93wgOavThgG9U4shRLogVWiC0/8nj8UCvdIK
         UFYpEhCMFylg9wFW8r6TzDk9wJE1v0d6XsaQEdKG1go/5U6neFqVoGt7Y4mC+VUAjMEc
         PuMdSP9QyvZufrDz0lwMuVGC9ua+UmiPvm82qSQs9PE/qRA6xLgDZ0RXeoFqnel4okdX
         aoY11Mi2BXStkF5CUdSwvn9u4oHuga0swbqS8G5nKq/fn+QU7gqO6Rm4b/iLunWF1435
         Zc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796484400; x=1797089200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
        b=dR1BQNrt+pI+oCJ/n+l/wdhEPrEsWmZTxtr3DP2u9Spkz8E9iJQuj2AkReJPVCwSej
         2xMgi2F/tHuOUDYn5IXVeNpze1+DA/7H/eABvjYLV5k+l3xGqBv0l2nGKUMhTZc4gjz+
         SHYd6jzUqn1MOdUTSlmMLm0PPFCGmwEhV7nRNsycQewJibukT4S0pppUsevgWCj+HWaC
         Jb68EN4OGDL5FZ4h69PIU0TRmfIQ2lyKsO2iA7HkMbKCVSuW/A7cRmiCGBzacM9+1sWP
         KYzytcxfHwW3P31yoTaDh6tQ9c1Uw+C/MIw72ISBmg5qe4MkEE9l5r5g45rKipj7/BCq
         bNQQ==
X-Gm-Message-State: APuU4Z/K18xCTAg691gM50vfPA5RrXxLAhQNSnijtMloVyLjhztNLXGt
	d5gRhHWkdVWqJpU9ZoCoLXn/+Ib/t5ij500K7JGZkitm+gP8XxS8o692
X-Gm-Gg: AZFdTZfup/C92CYZjIFu3xrtjvTEJsEJKTsYFlLrvngVNwQBAZGyA3UPIQYmUghQPeX
	u76tDQzDQs0vaW9a49XiuJ+4X5swzVhhE2A1eOaMAvpjGopHcG2nEmLgaCqcoNLpBDyBqbpb67U
	0O6nnJz8kSXp0pztPghzDBXrVcouZ4h4ZtPpixktiY+Jut1IGUoF99tAIyLmothBkdUiEZSuDD1
	tBDMnNBvP25SOEryaMsKf9JeEYhN37EyqcIEZG9g3O3VDefUARclfXB/6RKvmM/4p8UWn08nkea
	L6Z0OVX5SgdT5/3tf/DcgK3nbQLGFf/EPLVcv9OKfQ8s00EB47/zMxlwN0SLk06Cebvkxj7Widt
	D2Dbmf5CKV8jSbSfspmVcEgZcUpwyEIX0Tye6BdvKy5ejNZnnw+P/aBefWrBg3IskOLjjm6pRlW
	gx6w0FRCK8XV/nTAyuKo5xDzxIBAP4oIb3nEtQgEnGlmGIq/ipLyBmikksy7UE/lUx8kiR6qrCO
	UvhhQyG7iyCpRHkMvD9L2Sy6UGK8cY9GtM5TPzcT9GiX3fryYCcJV0x/m4hUnilE2H1v3elSzCs
	J4IGbma/1XHs0jOY5o1lmhIHoCiRtzmYr29dkxi478mL0A/Jsy+ZLFa5EBGmGr9QxLiAkfPn/7L
	jGyICJJeEymEX+5hHub8JzpQg4DFvyaU=
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr4776856c88.10.1796484399354;
        Sat, 05 Dec 2026 07:26:39 -0800 (PST)
Received: from sumeet-VirtualBox ([58.84.60.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm17824949c88.9.2026.12.05.07.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:26:38 -0800 (PST)
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
To: sre@kernel.org,
	wens@kernel.org,
	t.schramm@manjaro.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	sumeet4linux@gmail.com
Subject: [PATCH] power: supply: Use dev_err_probe() for probe errors
Date: Sat,  5 Dec 2026 20:56:26 +0530
Message-ID: <20261205152626.720455-1-sumeet4linux@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use dev_err_probe() when registering the power supply in the
AXP20x battery driver and when initializing the CW2015 regmap.

This preserves the returned error while avoiding printing a raw
error pointer with %ld and handles deferred probing consistently.

Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 8 +++-----
 drivers/power/supply/cw2015_battery.c | 8 +++-----
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c9cf..4b5e41564a80 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -1118,11 +1118,9 @@ static int axp20x_power_probe(struct platform_device *pdev)
 	axp20x_batt->batt = devm_power_supply_register(&pdev->dev,
 						       axp20x_batt->data->bat_ps_desc,
 						       &psy_cfg);
-	if (IS_ERR(axp20x_batt->batt)) {
-		dev_err(&pdev->dev, "failed to register power supply: %ld\n",
-			PTR_ERR(axp20x_batt->batt));
-		return PTR_ERR(axp20x_batt->batt);
-	}
+	if (IS_ERR(axp20x_batt->batt))
+		return dev_err_probe(&pdev->dev, PTR_ERR(axp20x_batt->batt),
+				     "failed to register power supply\n");
 
 	if (!power_supply_get_battery_info(axp20x_batt->batt, &info)) {
 		axp20x_batt->data->set_bat_info(pdev, axp20x_batt, info);
diff --git a/drivers/power/supply/cw2015_battery.c b/drivers/power/supply/cw2015_battery.c
index 9fab56756dcf..f618c76cc55c 100644
--- a/drivers/power/supply/cw2015_battery.c
+++ b/drivers/power/supply/cw2015_battery.c
@@ -657,11 +657,9 @@ static int cw_bat_probe(struct i2c_client *client)
 	}
 
 	cw_bat->regmap = devm_regmap_init_i2c(client, &cw2015_regmap_config);
-	if (IS_ERR(cw_bat->regmap)) {
-		dev_err(cw_bat->dev, "Failed to allocate regmap: %ld\n",
-			PTR_ERR(cw_bat->regmap));
-		return PTR_ERR(cw_bat->regmap);
-	}
+	if (IS_ERR(cw_bat->regmap))
+		return dev_err_probe(cw_bat->dev, PTR_ERR(cw_bat->regmap),
+				     "Failed to allocate regmap\n");
 
 	ret = cw_init(cw_bat);
 	if (ret) {
-- 
2.53.0

