Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443973;
	b=NDy4usZoxYz32xUqI+erO8pIvNDJFg2IvNH/s6kQP5MgzkRCAbqfE+uEjhQ2RUniawyg
	 8Kb9XGFs1Wc50ooWeCHsN5I1ZSCfyzxn0+/+yKSI3wAue3nGfMwMjdZBAaWLeTaD7BxO0
	 XGxZnVkUe2FNv2UBEWfLU2QT2dhGpmoFl3rGpLu52Bp9lxsLi64xAui3FhPnDpMAEtIcB
	 FG7+nUDZSlGnUck8xVWTB/iV7tBalGYqvcM8Wa3gBihJyg1dYAPToYE8QLu0h7k/BdJYO
	 9EtNUX25Ut7g7ViyaROzdl3F0cCIcRT5Ofu3frndVIFV1m2cBW3hLMKvZe9SFmaPq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LzpY4UxyMFjXhLm9grsIUIIYn9UJnoyvSOz1J9FmiAU=;
	b=l7iqzvnSqKCtKQqLebhhRwhdZg6DL1aTDr6EH5xFiPML07Gj+uT6fOA9e0jCO81Iwump
	 ZxHJRQZYOE589Jm/OIYa5QdrbwkjBHcb+riStq8TXueo5KFBTqiId1fKHcFkiroXaEaKX
	 1katlfrlkFaZvlpA8Nu8QveSlRhHwkVFenYOq7scmP/kxhuU/QrSP3okKjj4269em6uax
	 QDZHxUumCF9R64iuxTeXtWFErWmPvmEiFn/WCeyaSESwZZP82kHNzuPKSlSS0FOPTrpoh
	 nDBD/4oMb4AhA8VXhoIMrQRFp4Abtu6lSxfk06h3XnjawaQpj4NCmo0doji3uOjmENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eTIeO/ie";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9A8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTIeO/ie
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so3538739a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443973; x=1799048773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzpY4UxyMFjXhLm9grsIUIIYn9UJnoyvSOz1J9FmiAU=;
        b=eTIeO/ie6k46/QeuE56GGu02W0qtoQ+l1gP4uyOCB7ZkqwDigYz3qhP1RtpMIRWCy4
         I+GtAgz0fMONjJjfHrzdSgdN1jb8tUzE93emGaB8v10zl9oN6uYIX9BxBgwJvoijvmNV
         bO9MPT0wGbfilAW5r5smQQIB1yRlnPfTgnWLGVv3t3GHHyyxN+5HaXWoVe4f7NlDvgbX
         68CwL1VOtRl0vpBWvZ3/SwHj5585XgtzpDrI5cLVlX7QR2J5crkS/5q3R4jS+XHit16d
         pnzixxmqZVlOzZ8agF1oBMyrJ5FJ5CHFXBKz/qw4UtLJcFqnIaya2qZZ9e0hZ+KD/2pz
         c9yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443973; x=1799048773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzpY4UxyMFjXhLm9grsIUIIYn9UJnoyvSOz1J9FmiAU=;
        b=qgSwGpR8LB0ZLZjx0og032DEl1lHDDqQPdoLTmtobw/uxWHVpb7lUctWl+9Uee4Ya0
         6VUbZoheOq+SIWnXiDhnOnljrE01xOFaqaBW4Y+pknv4+RzlGA01kkGfAuomTSoThHuQ
         wuOoh2zzENchLwn1KxVYQWAlsVjItwpCmNZ/Whlzqr5iCqM564wP34Hb4V9ZlasRPSc3
         yfXtxti4hTsnUH+kV6TT1GW0FYI2CiQr6OYV7JBnp60R+MN44wfF2RQwityx66nXZS5A
         sd6f0v0u9PHObL/txe+9mP60sqfWldwnuMwbJCpnvMt7iQFGvKffB6gzftWAKENkv2sA
         TrrA==
X-Gm-Message-State: AB4q+uF6mIiAzQZmpBFs37U4abrz0nliSqXcEIGuxlwTch9HVSp9Dlc4
	ou5tctSzH+OeQtFjWAastvKsuFpJRwitxuHFb+eMQER4MA/fvo4zsSa3
X-Gm-Gg: AZFdTZd/V6J0Pq8uRXj9lXs2CASHKS3gvseC5YmCYXMCBqpxJCaUKg2JsKw7ph7cCIP
	zf0c0Ecc1oju+zGu9WIsIcXOFiAUxME/YdHRtm8qCOGPzbinGhOz2WqkeG/aS2rtB23fPr7SjLG
	XCGYAg/Vr4BQVxStMTcb6b8VbY8FQPH1jwSSp53+KFRZPCNCG33syFUd2NzPvrwXZzlNW0VnaBp
	Y0h1Rjbkm79Q2kKFUMG9oMS/6X60iwNf/yg5vVnHPR//O/ujUYAqURaeWt094F4QE4cenRVn6H3
	BOpAdyaG4fpiZ8Z+V4Loc9UeZC8jg3pskLvQcDDiHO98ia9rNDKtAzNzCFrG5GVXbR3iHuZqmzq
	OKWXt4UoVLq0fK250sDXxcDwn7k8ssTJXbMAploqL7e2SLWpy3/0euAP9OqpVMIu3EZUcJxvsrz
	604MdTGJkjK9fV6gogaYgqJXhX9thx+QX+91mUit7CmL3cEUTgsPuGjXaqvnhVQ2xfbXI9qBj98
	0icKWwUXXiVSKit7R64/7NlUd+dclQUYu2+ZHUDRDkyfb7fgxbBT+1Gh+b9jhZTJmk3Z+5gJFi8
	zl+VjDiFt9lEe1dHmsG17UK8yUPYgpt2ask7dFsoM8KEqQfX47vy4GfRnT3VFB8rMKHPTHGWhCM
	8vjM=
X-Received: by 2002:a17:90b:4d81:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3bbbb450b09mr16776664a91.14.1798443972661;
        Sun, 27 Dec 2026 23:46:12 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm43311161a91.10.2026.12.27.23.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:46:12 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v1 2/3] auxdisplay: hd44780: reinitialize display on font and line changes
Date: Mon, 28 Dec 2026 13:15:45 +0530
Message-ID: <20261228074547.81959-3-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
References: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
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

according to HD44780 datasheet[1] the number of lines and the character
font cannot be changed by a function set instruction after
initialization, unless the interface data length is changed. Changing
them at runtime gave inconsistent results on the display.

run the initialization sequence again whenever the font size or number
of lines changes.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/auxdisplay/hd44780.c        |  1 +
 drivers/auxdisplay/hd44780_common.c | 30 +++++++++++++++++++++++------
 drivers/auxdisplay/hd44780_common.h |  1 +
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/auxdisplay/hd44780.c b/drivers/auxdisplay/hd44780.c
index 3383d2fcf063..7a8c2582c8f0 100644
--- a/drivers/auxdisplay/hd44780.c
+++ b/drivers/auxdisplay/hd44780.c
@@ -299,6 +299,7 @@ static int hd44780_probe(struct platform_device *pdev)
 		hdc->write_cmd_raw4 = hd44780_write_cmd_raw_gpio4;
 	}

+	hdc->reinit = false;
 	ret = charlcd_register(lcd);
 	if (ret)
 		goto fail3;
diff --git a/drivers/auxdisplay/hd44780_common.c b/drivers/auxdisplay/hd44780_common.c
index a12721fd3983..f1580ea04215 100644
--- a/drivers/auxdisplay/hd44780_common.c
+++ b/drivers/auxdisplay/hd44780_common.c
@@ -137,8 +137,11 @@ int hd44780_common_init_display(struct charlcd *lcd)
 	if (hdc->ifwidth != 4 && hdc->ifwidth != 8)
 		return -EINVAL;

-	hdc->hd44780_common_flags = ((lcd->height > 1) ? LCD_FLAG_N : 0) |
-		LCD_FLAG_D | LCD_FLAG_C | LCD_FLAG_B;
+	if (!hdc->reinit)
+		hdc->hd44780_common_flags =
+			((lcd->height > 1) ? LCD_FLAG_N : 0) | LCD_FLAG_D |
+			LCD_FLAG_C | LCD_FLAG_B;
+	hdc->reinit = false;

 	long_sleep(20);		/* wait 20 ms after power-up for the paranoid */

@@ -266,6 +269,23 @@ int hd44780_common_blink(struct charlcd *lcd, enum charlcd_onoff on)
 }
 EXPORT_SYMBOL_GPL(hd44780_common_blink);

+static int hd44780_common_update_mode(struct charlcd *lcd)
+{
+	struct hd44780_common *hdc = lcd->drvdata;
+
+	/*
+	 * N and F cannot be changed by a plain function set once the
+	 * controller is initialised (unless the data length also changes),
+	 * so run the initialisation sequence again with the new flags.
+	 */
+	hdc->reinit = true;
+
+	/* keep the software cursor position in step: back to the start */
+	lcd->addr.x = 0;
+	lcd->addr.y = 0;
+	return hd44780_common_init_display(lcd);
+}
+
 int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
@@ -275,8 +295,7 @@ int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_F;

-	hd44780_common_set_function(hdc);
-	return 0;
+	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_fontsize);

@@ -289,8 +308,7 @@ int hd44780_common_lines(struct charlcd *lcd, enum charlcd_lines lines)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_N;

-	hd44780_common_set_function(hdc);
-	return 0;
+	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_lines);

diff --git a/drivers/auxdisplay/hd44780_common.h b/drivers/auxdisplay/hd44780_common.h
index 4c87f55722b6..ddefad929eff 100644
--- a/drivers/auxdisplay/hd44780_common.h
+++ b/drivers/auxdisplay/hd44780_common.h
@@ -7,6 +7,7 @@ struct hd44780_common {
 	int ifwidth;			/* 4-bit or 8-bit (default) */
 	int bwidth;			/* Default set by hd44780_alloc() */
 	int hwidth;			/* Default set by hd44780_alloc() */
+	bool reinit;
 	unsigned long hd44780_common_flags;
 	void (*write_data)(struct hd44780_common *hdc, int data);
 	void (*write_cmd)(struct hd44780_common *hdc, int cmd);
--
2.56.1

