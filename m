Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436794;
	b=0DEXQSbRDkipcbGnomkYL4fTXDTQ7mVFXeEjUnlaSLw93sl6VOVhJQfRw/V4dFZXUQq2
	 gxgZVDnGktOjCD3ZXAY6gEd/uum8pSaFuCnUCghSRnrL83hUo1g3i7PdzwPZF1pyMhlvn
	 Vi21yY4W2ICm5XLh73ndcxeaS9pVQySMJ9jmWf9s84CwNz+1GKYdf60tv2KQpgBMg9Gaw
	 pk9JqGKHyXtSSckFyFQcrSCPeiJAXwpng4jTgG9Ly9a9e9vcCQIN2VkVqyAKZaRK276Be
	 ZLv0MtU3xZCztuHDLm0kMz+QgvcPRNb77kH1z+K+5Hh/o2EfQbM0PxrWd+qALuTwBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
	b=ZpRIJdxVhK/p8fVbvFuJxoU1lOH3/ufB/qDcU0UNhRPemmsoSyCuDtFNbe8cz/x47QRw
	 NGQwV9iGIqPJ86ZpiMaSX/xFvXCCracZSmcuh2j8i2s4/TGvyjBtRn67P5kAjpBT5NFvY
	 rb3zCBNf9AtVq3nRKQxqKEGmWCj/Cu1lHRIjSq5ChbER+jvReiO38tUKKIkwhoI4kfCa+
	 nZTW68TupHf0M+Oe5b7j3TvQpevA6J8ZnIEtQT8S0ApBpHQcmVtXU4LAJrXKcxnrcvBzO
	 cCDgKLmPuClULKNszNKIe0Bj9r2fE0vfy0SfOe0nKH6MsWDrk1Y075Y8CAnWlXkWvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5F4606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5F4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso1503985e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436792; x=1798041592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=sqguAMVt82tAhxG9bWytPmaSZ/Nvlt9MNEk6Jk82+doy0zALU3vFCJbIwdy4kKVZrU
         gAJk/9c94aBuTM5hBRRPtA1eBvHVpW0lBxeUAyn2Y/t48lmYV6z/bFYiVpSItZE4FmGM
         AIkP5yjyrV/1RhC1X6gkcvcTbUkH1CoHzjDbUSzHuGYtE4J1h1g5h+8TsvbwCc7oAQaQ
         3Zr36DTaei93SbtjGBvwVF6AGEWyxnsvBHUvrRPEaygI7kvg+i7tWCTq5tk7b3MnChEc
         N1JFikwXOOuIZBEQd1CaEGYF2GfQ/X2YczrNc3zh0lERSZ3H6ZgSpjCXkaDParBeHK5i
         uWXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436792; x=1798041592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=l8vXsgNkwZbyPspkVjxTo3ehGiefqW4huy/f9drZ2/pHsMAGe7Zi4cTpw/F8CGKLD3
         RvLR9fKp48k2O9EA689wxrJ6nEPBXujgJESuMOicS75ObECIX7lfatJB7XKpsYmBjMSx
         4gvB0JVlxrIG/VYqGZWbe3JUXNLG98WwpCHoPBcnOGUbjJOqOBGQQq1/fBnXanhoWwbf
         9BiqO+IFVCmvnTXiRDl1ihDQgttrfBO/zx2e+4Ivz2MpRV4tphltc2OSN57PMa1jUYQZ
         nB1SpyiJXo7iDtiW+1GkATbj7NvEtNy4nWEMonc1/e+HBKG7FVvUoeJWZPl9tNffAW4V
         mqFA==
X-Forwarded-Encrypted: i=1; AL+hErGWX1E/e2X8wtZxPv9iL0s9PPBkEsm1q1NWaBAkqrugmELeKP1DzvIs45dpklCb7bbSxmNlZd2aPNkO+qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4IMDW1VIED7vJ8W2gytCFdzuGafG2SaMFqSYHZwDjVyY9g7Bp
	u7hsKx56dUAeLfmdEFUTB5paNz9OthgIW4p1NT1Y40l3ke3upH6Yce+G
X-Gm-Gg: AZFdTZcA+glZyk9zi2HsftMV3BSoQbE0vGVkYBrHxASfZD9SVqth1HqXp0VsolDbDIx
	leuBHzBDmeEKmVigMxrRj1PFjdmU8ex8YntnGilHeQWPKUU6VqjvFHQRjVQkZwHLIivJ1dp4Dqz
	vZ8CO13LnuvtgPPLKNbqoKzdtwEVqTiS70jzG2hgZ9iXM+Gk1cu8L0ey1MtlyA+fZAjDDfI8GAj
	t8HBGAhEc1OtY3p2KH3twv62xWgJDNxXtbf7d6f+Jz3M1DT3ba7aMq1gh2w8ysLgcqYrLRbYVIN
	dXdqsodOORBZ96rG1n4PLm14n65hu5ZN+lTC+gBvMqBB765oawGjj7i/RgsJ+noaP2bU27cjMI8
	a5eHl7pdORWgIx+H90DO1fXTI+bR7BG1z/NFqrN9hbAcNDoUuVO8teonoCNJRUVLMAq30fbSuRx
	RRBF49KcWZ1D/McSnOvddTtrHDQbVCkqaF9UMhS/xp2rGcE1SQl4ORJHxyixYen9RU0v/nu8a/u
	VM3uD54kyo/IVojSJX8VB1nwqtpGWtTAkb0S7Ar6jcejJWmP9mTcHdGzwc8dr8pj0dgoLoS7F95
	XIOP/hP11SePU9gOnBFK09MDScz9fLUrCewfDdPR5hxsb5k7ojHOUbXb4bUekTJ9EJo/H/piVKB
	IIFdUAIBXELUzaLg13whEVVviRGD+rJk=
X-Received: by 2002:a05:6512:10d1:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c54c02a6eemr1182206e87.30.1797436791313;
        Wed, 16 Dec 2026 07:59:51 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:50 -0800 (PST)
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
Subject: [PATCH v9 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Wed, 16 Dec 2026 17:59:29 +0200
Message-ID: <20261216155931.420378-3-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 38 ++++++++++------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 4fc2febd07b25..304f036414373 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct backlight_device *bd,
-				     int brightness)
-{
-	struct aat2870_bl_driver_data *aat2870_bl = bl_get_data(bd);
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(bd, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -128,18 +116,18 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
-	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
 	memset(&props, 0, sizeof(struct backlight_properties));
 
 	props.type = BACKLIGHT_RAW;
-	if (pdata->max_brightness > 0)
-		props.max_brightness = pdata->max_brightness;
+
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
+	if (pdata->max_current > 0)
+		props.max_brightness = pdata->max_current;
 	else
-		props.max_brightness = 255;
+		props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

