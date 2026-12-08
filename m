Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742147;
	b=eEQM2lKVtl7imp1A/UMMTQCr2qGLnRRegct2jb8bf+vKfk7Cm67vcsa/VJlUD8kffMm4
	 RoGse8kz1zKZ66yuzURXmpUM4oF4wpwr57Y8bVJUf+fHE1j1O30Ptu7FE1Hbsxk5Ejw6g
	 s6N6Cu8Nh3DKRklDsVcBTfYieou5nKuMsd9xKy9+mihn2L0eYjVI+iqS88Bc71wQppCU2
	 em1584p4C+L8yoqm/R7qyA90ol9yyUJxI6VHBac8DfclS2wkQ0nU77BxYzbpGInUYP1MM
	 C+16VSpDO/XeqriYqFUUUmAReGaQaggfqx+79aiLBd7Fb568PCnguUsNKTlPM5q9jgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
	b=3sXVGv5FlfsRdNYEIiu3vJVf+Fk4hr6Tze+14v2JgI4jzR6XI9nwuvtHITWP1vDXUOPs
	 fCKKB6r/I2kt4d/FBQCisl2JNfuRmeXm7aVOU+4D79n8DGQqaykB+SuwWA0eOeElgyp+t
	 pSTArzO2wjAeNaTBaCFhYbtXjd8Jt/07s0c0pWy5jK2TpsFx3DqwqGs1FddutjJHL730r
	 bZs/xFXGNQ2Xe4+MIMKB/oBJ2jWygx5zMTWkIlIsubm5zzu4eczUX82RhReD5X1ha3D96
	 JarB/eLULuZpJ8APsPZcITqDRmQf1mgvuDpvJ8stdrNeIHGcE55NS4EprnEQoanAndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="psB/WIe3";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E08606A68A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E08606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psB/WIe3
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso2043436b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742147; x=1797346947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=psB/WIe3QQ8Xusz17vkUdr89JpwjweyEFWKAaqUueZoFaOVOwHU9SXaRrL9vZm4aEF
         dCmvEA9KV44aSgAdpky1M/28jgTdnCD9Cku3qrPXShH4L65IpOG75fBd4ffY2wM8OlsQ
         iq++Puci/vOvq1ryKsuAzH/d96njUSTEX328X1hz1zlB9wufn/6JZKc/9ZMq1zecda0w
         wgbEWtFqoHvcEYhshNFJ+73tJFFGVmmbPPsFzL11Et0x2m9YG8nA+xZgKopLZVfROwpa
         tOgEhhWDIOo5rRsq7e9vf2wpeaYJN+fu5S1uJhL1wzMGaTucbpIXgi2q6OtLTqfg/mP9
         /sQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742147; x=1797346947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=X+RthyukTX8L5l3JXESNA+4p39WwHY8uYTAxyPgqL+z+nTzsFiYbaFI+DCjOcQH9yw
         QrDO6UFjmAlYGem5ilj+krMjEwcJa/Iaa8619K6wHir4t8LJIBR6lIqhTlWAcsPt/X8y
         3Iqd957/7FhvOpEIC9+i+kEeprL0puR9qEf7mpmw1lGhrsA42HpYA7aoSKQmkoR3m0eQ
         M+79i/ur3mTdGgUSyKxfaDsFht2QiOVXO57pBU/takmNvYXcTi15Zjg0eMaXMhqBVDKu
         C6LMYwX4pj1/WqkAypjngVMSgoeZV0CEq7AhuhQ4I6LgdSjzHvf4XMpRlMmbpZVcmcTA
         gcxw==
X-Forwarded-Encrypted: i=1; AL+hErGq/lJdBYKwvo3jQi3ESQNRMuTzksBI/cLn3uTX+3N0qxywNYUBdGYgSQXX0IP77gd4jNLzOIS1lRYZmVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG7wYsBPTamhSIcQ4gEtv/MdtP4SUnYB1+96BvgkKR8HdSkamf
	GoZDKIV7S+iNYu8Vp36I0h/T8LFfY6N+WljINM1I8as7bcUfrv2kWj1t
X-Gm-Gg: AZFdTZcpAJTPvtDtZtkkqcrebk1KwCmKqwnTopRbKR6miNqmytgVSdxVSHg4eeDftMj
	HKy3P/m5oAcI2nts6md9lSM73fXlgcUz1cAKZg7Ww/Ss/tp3hlhnWTQvaSzXW+bUY/+j4ktu767
	4CdvJL/KyoV/2Fwy8jAMKcu4nM8lIECFScyYP7k7SjPdcr9kivOqTMptFTWt+6g5YkxVekE9NLK
	N4H9+bA98tlU4qJWpvcVK/teCyzPKiWAM1jeMijehUYW63OL4ZSLeaIr9FNPQpwf9zbKhwiSol6
	O8Vo1xUvAmw/ChR2/PIoZKhS+X4oZEV9DoyqCZbSMiEk5KI1MDKY3MTEq3BHVyS+wvaV/iJKWS/
	tDp0gb3FEv3B+dsz00urraXjsdeIxvIEcYBw1ySOYXaE+vtWGEclIevWrxK72bQGypUkOKCiPJI
	JdUY9WxFSvnX9IKxmUFbJQqkSmhokh1doTAKNgRiO+zQ7iKHqIdQTur7hm/874DmWB4Ph4B4t7i
	9rKmKeTT3uuTvLISzBBlGJgFF9nt6auyKw4WMzNA7fO/LfTh/C/0Qqfd2HKGxRNrIFBvKJYki3r
	NmLHIN5GLz7cdQ9Liab9EDxCsEZ7derqIGbqGy7/24D91x3fJPYq3uS49StMWu7QzS0Z5jaCyeX
	rmR7JAlBRzhJQU3sOwQ==
X-Received: by 2002:a17:90b:55c8:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b5e064f801mr11234617a91.56.1796742146374;
        Tue, 08 Dec 2026 07:02:26 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:25 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:45 +0800
Message-ID: <20261208150146.591931-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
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
 
