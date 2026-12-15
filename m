Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343986;
	b=LCVItkqJ4nMTa3v4nvulfi2uaZiDBQ6DMHrVtvYja+K1DSTWSMUg4x8uf4O0qjCvzgjM
	 61D2iRkTkeQc3hPM4Jo1k8LmuHIs6R5box95YDcU5yqC5npVHdaKnyGJfQlotm1GBqUS1
	 vR+nbS0EqHvCskviMHu7p/F74O2xv0x5tro8unv1QFsOWsY3G7DkUcEqBi0EIXGpDg3CO
	 Rr4oNCHVF5PLE752skgSzD/cViUCUGNVl4cHHhsndyaola3YbC4fZoTl8zBjyQZ3K9U3U
	 dg3DlkjCT668746E7BmzRzAa+O+oKubWYOJHU+FMwHC05ZahrtW4MUQ7MHgycMFc5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
	b=S81f0bIaJy1kCzc74s0Ths0pM7zQoBcAvfKJtI4IpEVfhxxh4oV5YOxyfFfTASDnWgyG
	 N16WZsqtoouJYiF5gAW4liKX8O9VNFwT9nuybm0ALay2u8M/GOA0TANe5pdpviKjless8
	 y2zyx1IbuucW4EssHXVqL76/i4TcVpnbYFvAYaa/Ys2rZY+bNf83nt0CzvM20xS0OiKHm
	 DMkPqmbVTk6iazLwuObGiS58kACQf/TTCZ1qGUIqrpkd7vq4/nFp22Lj99F4Sp95IYAFq
	 sKPnv4XamKj3C3ouv2atUOiuZIx9pR4a4eGL0i5C6wi2sHn6l47Y0MJigRPCY/+QuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9F7606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9F7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so818398a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343985; x=1797948785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=a3XvW+1+Vzv1QVRPrTZD9mM1xdsU5b9YOAqT4BO4smsellAFYWqOogcctgZbGQKDP3
         pIYDv69YGn3WlndWEfcTpiobg4mp0cA0pFw6hqGkU5A6748iXPXiZUGDQy0ByO03MRDS
         N15jpH4BDu+23SJsTZU8UR/ElAo5vDoilLGniBWSsrAgo0oBiUQxk21++ZspzPk9Xz/B
         AANQ5guC+TFbBOIx3ZMKrmFFx98++0Ipg706NLQDvT76eQAyaWagXyoqy2aQF1/NLPJg
         ZzDV4E7N4ZUkkfeu8IWlcbOOHg/hrpXvNt8mrMxE+OytIQZ11YVmOPY836S2fqDeM2ZC
         4rJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343985; x=1797948785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=ORLQdpzdyB5Ifq+dfyZm4PGWLFtpxXlTp12Ogs4Ezh2mkwuTOkviqdZhvzJsrdHlsq
         jZcVV48rNAxU/TsUxPioa3xbYC4MyemwLquRyGuuDE10JRtNg9GRVf/FeAEi00AHlUpK
         5MPMZdgNN2TPIripoiLrFKL5QlcUkWwg8kHZOffH6NQQdt78hHVSAJMkXN8FC36VgmU+
         45mOmSb7U/RN73vEeVlqnngXa1JvYI2pSTmir2dBR4BdqqN9qIF3zkJSSvuqUuui3UgC
         QpdHFRFAkrSnTXhWrh0FmOj8JEWzUcRRNRsiG3d6pNJ2Df8aqjjkRnfYhcj5EEWIv2i+
         M6oQ==
X-Forwarded-Encrypted: i=1; AL+hErGJb3kc4poETu+L6xLQX1axsJcDUvTFsPebc98YNkQTPc33iythIdbpMoa/Z8J/Ce4mEl5XaiTE5XYnWlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvNMfCYlPl8SPj6Qd71s5PO2+9PYhbWAK30FDIATJsx0adT8U8
	YPjxE/rG32rj2VvZJLxhoMUuc4eBWwI+i20q0JTVvL/t5f8kWipzGB3q
X-Gm-Gg: AZFdTZdGx+VuaTlsSBD5x91QqUfyNfJegyoIfxtWx1BaO6hM6Kj6fteopTwwZF2xulo
	gT21YNQvSs4jQaJDOm5xri8ssqmDF1QwXDPmt7a929X56EbQRBs9RJvuKPJTx7KfPgAw9XA3FKE
	gTPUEl0ZrIFCvZKMnqujWnADRg0KJnFodX9yU0R7jZIwnr1XNl+vrPtdJjL9mdvFVZZ5Yaiwc8m
	vrsqYtACkFhqLL+HaSkzxap6KGyNgp992rbb36tjQlek41rEPMefWiGCtmjCNa6phS/ds28K4ZI
	lowHY7e7pThrSwBy11oterggdLayTMLm3eA5kqKpo44MSf1JgNvC4KBIQOseDit9uV3wJ5ATHZ8
	BMd53pJ3y3IB46Jfn5sjX+aSjx5RazUdF2eUY9ZEJKWHAUtJwb3FKJc8cJ7Yp3IWzRTqGsYo2L0
	3menmDBD22jNmKzAFz/emaFJfLhA6e/DPkdxgC6/DNkl3HD9FX/LEnjgYSIRIoUjybhBPxP8lVR
	zagYW2Acz+QTbNb9CmS5XdtJbMNipTaG7ih8UihOBDUyAqi7w5wkbFJ0I56osS4JQRl
X-Received: by 2002:a17:90b:570b:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b931cfdff5mr1367490a91.26.1797343985226;
        Tue, 15 Dec 2026 06:13:05 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:04 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:08 +0800
Message-ID: <20261215141210.617139-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Tested-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
