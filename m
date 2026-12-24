Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071128;
	b=ccFnU/dhLjlaeSb+vZZy539KOWzp9A6RwqDbm2gYoA7vvzFVblvSaNab/Up3ZiR7fHEE
	 DOjX2c4zhfK016PLdiR/5FMzm2jwHsISyQH1UV8WicfBpgmj9RLuE84kPsGM2qDrmfUjn
	 dgEW6qDjpRbZJYWt8NL263K5MoMad7ElSg8Fe4i31ivR0J9YLR88q2VfqxChz3sP1ZXfF
	 bwH7FQgGRX1/IV+ij/CQjWXzya5B3+VQTSM+sDDJFkqkEBJNG+SQ7vYFJQuLVqVMzPBkp
	 hm/Pk8vPaz9NTOzqLVs/Z9GeSYijIvAtm8FIMmro20WS4au8EYzmGemoTfYEDeRfSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soduL1+/bA/fyHd3WroYagOZBrzFWXPp6ti7TaYwXlI=;
	b=5EgYtxkhjSV2ksyjk7gM7UFLsNG6XkRFflXYrGbWn3fmz/59GkyU2HF+mse0XyIRTCXw
	 dDEltK1JFrCOv2uloIr1UPoJbj1f3C7RBe6cVCQEOEIKtYqxL/i1j/S5L/shwkyAtZse2
	 VlTTR3oEyLnsrGNmq9QBmiA2E/DusCKYfXjC7hWRNtgSqAi6JTLWtbonYIZba759a3u6Q
	 G70+WOkrlGiqsgG14golShEAioY5wGZhDtd1pAn3oV/5+rUwAwkOpJ9/yIw/PO3xz+RRU
	 2+OufoU2NHLDL2ip08pm8Un1r8ihHI/DsGsrM/bEugr0JPMjXydliy/UWEmfW2UoKtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5zr1lNr;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88453606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5zr1lNr
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820c83584cso2166200d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798071126; x=1798675926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soduL1+/bA/fyHd3WroYagOZBrzFWXPp6ti7TaYwXlI=;
        b=j5zr1lNrdqj0ME9FyaAJRORtmKsyLVY4FAr5jeQIGx4QTA3jGuiDPlZRBqvRuMeLww
         IXJ3tzESenRv3hl5tLFpfARiHlv5w8AuJpS2PQwboOnHD8qV4WSP36rmBXqmDFxdXVdj
         st+J0LGev1THLtY8mKjF9KIx962bNiGoNI20My6zKh67vqAA+lBfhQnVnwCinUz6QMF6
         zbHDkdpxFo6chsIar41kr4LrCjS6wq4fymECYT0FyNkSB61ove8Fx4TJJ6pmajX5Bq9E
         hMvn9tQPTRYoK+ObhQOKLNqXectXPpgUqZhLQhRQkcstQzTjEpokOzyUvhnXULUwNIsz
         N+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071126; x=1798675926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soduL1+/bA/fyHd3WroYagOZBrzFWXPp6ti7TaYwXlI=;
        b=Mmyw/vNsJ46h7gIGU2erok17DGSWaHwyaYIaEqRq7z8o1SDlUXc99bwwa+BpecIJRz
         c5P764cSs/Kx7PL0oWE/yaTbAsf+dKohtLonOMsGYNnsOpKrSKW31YjEvpnIWw+SQ1I3
         htQzOBrQIOUuxtmY9lVol/ZfJHkToG7aPLrmCrI/7spFaWopCpq+l+d1/hoAtCjtvJrO
         rL6SjfFMl4rYazPzGiZcN96e37j+/gkNtdZyPJTcvLFkDHevcIIzlwehV2NArNKIg+eV
         wwcf8ZGuWAWpenBT14Va+spr31DATImoyANYIVS6V/89/L8Y8gMsSBFmL5QOAEn3n0Th
         dNjw==
X-Forwarded-Encrypted: i=1; AL+hErFu1gMY9inhAaSCZsUpdf+EsHnsF6Ac7tXZUxmUuZr4osdVvQ6dM0OE5kK9GzZl6sU50Vl46Aprz3O5IdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFps3FHo/iKdYAFg2wpWNjblhL6NyRdTMWlpZ3JKW++TapZghTt
	pjxz2m8JTw8YSoNqeQxfd/I1Eonbs1lQX7oazse0Bmevq3R+1Wv3kG34
X-Gm-Gg: AZFdTZc5Gv7mAtbKZX2Zt3HFibHEbdo8C5EYaAbhEfxGmHN7eqIdREIaSCzYWJMD+S+
	HYwJORr9Jt2ZHFP//tDmn7ZyAE5hIHzc009WrrZnLaOA+a3mVs7+e7A53VPQ3ONkRCzuIXzBhUH
	+NSR7UxOstkBp0H2gMBQuZONFWrFw1IWBZJlO/owO1NsKcYbD8JJRmnvuDWrno781NrkqaoFmPD
	9a2A/tpdacJ/rBRR1Pv0iLwZ1WBd71YT8OtTBuYyUcv3USh6Itq9JJ3OHZbwySTZRpYgmeZCdD0
	Tu3e7g3QMWcMWcs6Nr2uO0BMztgu6vr730cnCQGykJZm8NzAnSNjtdX+ABJDiSQ1uxfF3IR2BtY
	4f95jKTEH/KlTNzKfomDnrD++3Fsy6J9s9+HzzvdUoHxMMZxLwoRraflKO7fiMUD/JQ+f7Ugjvs
	585o7Jd+IP1lM4Bw+1qfxqmmsO5jgGA1CDg9IvPcPNjj+bVEkGcoLvwTq+h3OINVh2ag5wBLR4G
	GwpxrQ5Anpi9Sei2shvjmKqBWAM2kDlgQ8MSnZ6XBAn6rzQsfeubMzRXdP7KNkJrD5Ej/wJi1iG
	d3oR7O8IRA8cZyKOmMS+EjLKOMsbBryooGHfuSsNX6WwdNLGo1ZxkHzNsZBAwoOzSAtJ7bt6Np2
	H4xo7nw0E/0ew785Mumv1QWM+W6fN7VJBhTna92ihqGN7RMYxH1Nc69aMN7Jo4Ra/8l6h4Wtmkw
	BWBfGiYG3KLPlv2XgJ0ILza4ETFWo=
X-Received: by 2002:a05:690e:1489:b0:681:e6d2:be0b with SMTP id 956f58d0204a3-6820eb89680mr1987246d50.116.1798071126502;
        Wed, 23 Dec 2026 16:12:06 -0800 (PST)
Received: from gaia.home.nedlinin.com ([136.53.37.123])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e6547sm6247608d50.23.2026.12.23.16.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:12:06 -0800 (PST)
From: Chris Heath <nedlinin@gmail.com>
To: nikolas@koesling.info
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: pulsar: add ATK Z1 Ultimate 2.0 and Compx 8K dongle-L
Date: Wed, 23 Dec 2026 18:11:31 -0600
Message-ID: <20261224001131.162638-1-nedlinin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the ATK Z1 Ultimate 2.0 in wired mode (373b:1201) and its Compx 8K
wireless dongle-L (373b:11d9). Both speak the protocol the driver
already implements.

hid-ids.h already defines the shared 0x3554 VID once per brand. Do the
same for 0x373b and add USB_VENDOR_ID_COMPX for the dongle. Add
TYPE_COMPX so that the battery is named after the USB product string.

The device info is 01 13 03 00 when wired and 01 13 05 00 through the
dongle. Add CON_WIRED_ALT for the wired connection type 0x03, which
differs from the existing CON_WIRED (0x02).

Tested on 7.4 with both connections: battery level, voltage and
charging state are reported.

The patch and changelog were drafted with Claude Code (Claude Opus 5.6).

Signed-off-by: Chris Heath <nedlinin@gmail.com>
---

Notes:
    v2:
    - Add a constant for wired connection type 0x03, handle it in
      model_atk() and include the connection type in the model name
    - Move the device info bytes into the changelog
    
    v1: https://lore.kernel.org/linux-input/20261223202033.30811-1-nedlinin@gmail.com/
    
    This still overlaps with Natalia Laskowska's pending "HID: pulsar: add
    ATK A9 Mini+ and Compx 8K dongle support". I can rebase once that lands.

 drivers/hid/Kconfig      |  2 +-
 drivers/hid/hid-ids.h    |  4 ++++
 drivers/hid/hid-pulsar.c | 14 ++++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..40f82613c 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1407,7 +1407,7 @@ config HID_PULSAR
 	  monitoring via the power supply framework.
 
 	  Additional supported devices: Kysona M600, ATK VXE R1 SE+,
-	  Akko Gaming Mouse.
+	  ATK Z1 Ultimate 2.0, Akko Gaming Mouse, Compx 8K wireless dongle-L.
 
 config HID_WACOM
 	tristate "Wacom Intuos/Graphire tablet support (USB)"
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..46e8030f8 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -270,6 +270,7 @@
 
 #define USB_VENDOR_ID_ATK_ALT		0x373B
 #define USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE	0x1085
+#define USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED	0x1201
 
 #define USB_VENDOR_ID_AUREAL		0x0755
 #define USB_DEVICE_ID_AUREAL_W01RN	0x2626
@@ -378,6 +379,9 @@
 #define USB_DEVICE_ID_CODEMERCS_IOW_FIRST	0x1500
 #define USB_DEVICE_ID_CODEMERCS_IOW_LAST	0x15ff
 
+#define USB_VENDOR_ID_COMPX		0x373b
+#define USB_DEVICE_ID_COMPX_8K_DONGLE_L	0x11d9
+
 #define USB_VENDOR_ID_COOLER_MASTER	0x2516
 #define USB_DEVICE_ID_COOLER_MASTER_MICE_DONGLE	0x01b7
 
diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..57fc8e39e 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -12,10 +12,13 @@
  *		-M600
  *	- ATK
  *		- VXE R1 SE+
+ *		- Z1 Ultimate 2.0
  *	- VXE
  *		- Dragonfly R1 Pro
  *	- Akko
  *		- Gaming Mouse
+ *	- Compx
+ *		- 8K wireless dongle-L
  *
  * Copyright (c) 2026 Nikolas Koesling
  */
@@ -41,6 +44,7 @@
 #define CON_1K 0x00
 #define CON_4K 0x01
 #define CON_WIRED 0x02
+#define CON_WIRED_ALT 0x03
 
 /* ----- device commands ----- */
 enum pulsar_cmd {
@@ -62,6 +66,7 @@ enum dev_type {
 	TYPE_ATK,
 	TYPE_VXE,
 	TYPE_AKKO,
+	TYPE_COMPX,
 };
 
 /* ----- structs ----- */
@@ -556,6 +561,7 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		con_type = "4kHz";
 		break;
 	case CON_WIRED:
+	case CON_WIRED_ALT:
 		con_type = "wired";
 		break;
 	}
@@ -565,6 +571,10 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "ATK VXE R1 SE+ (%s)", con_type);
 		break;
+	case 0x0113:
+		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
+			 "ATK Z1 Ultimate 2.0 (%s)", con_type);
+		break;
 	default:
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "Unknown ATK (%s)", con_type);
@@ -758,6 +768,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE),
 	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_Z1_ULTIMATE_2_WIRED),
+	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_DONGLE),
 	  .driver_data = TYPE_VXE },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_WIRED),
@@ -766,6 +778,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_AKKO },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AKKO, USB_DEVICE_ID_AKKO_8K_DONGLE),
 	  .driver_data = TYPE_AKKO },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE_L),
+	  .driver_data = TYPE_COMPX },
 	{ }
 };
 

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

