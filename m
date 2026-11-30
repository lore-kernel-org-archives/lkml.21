Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036755;
	b=zT3j/Qc6Y8S+jw6GtMXSC48PdpLzSZBSMK0dbzAN6zvXvPKT1s7OEq2zYGXzjWIsXGJ8
	 VFNHNYFI38+PQzButi74reREM6ccwkSZ37MTr/jzbnlTsSYigaSRm7Fjrpu806XsX67aJ
	 yg9vQjuajtZrEGtad6ObD/fzPOydnkearfdSGGIwswjcd4r4cT5Cqvo/EW04DiM64f1fU
	 gWztOSkfPTVQb0YG+k7nIbYj8QG3RLFau3IPB/fehy6l3KDD58F8SFd9Tv7pGiLdEH2V7
	 z5ChYP7nir0EjOTqQZA0WI4Rve2hdwlvt02DBvMadTWjQqwc6AbYnolqp+2tA+6Ug1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
	b=22W1wUydFg86SPMUZjJOPnV2EsRejxJAFcBkhpDr947gd9hlmHHsdL1yySYP3KZBYA1O
	 0tsMR93TWonEJrk+pUo0fIWckhnIA2+5C1wU+MlGH/0DS8nPpWvPjH5pkZjOKh2/76B6s
	 576MXQGAgbFzyG6cuQ9vp67E0uBpZ9KXMaGmIATc7QKDQY2ca9YEhMb+iDrylYewPqmuZ
	 0d3jbOKEV/NdqLoIq2ARAPenoDg03heiRJHUe2aUYhO3sZcRmr6hylpBHjYq9dgb3x+ry
	 sCaHloEiJbtPyUKA6U+ADAnDbqQ/yxXhTY++0TZn6CPSpixQNGT9WMNcFDLOZ5ssCkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNrdgUzr;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360CA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNrdgUzr
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so105512495e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036753; x=1796641553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
        b=gNrdgUzrTPyrVnP4O4Ey6AhPiBbbCdqQ2Uv8GbfP0s45cXgK+yFDmZMzRnZa9LBijX
         fZ7bv8CTWTRqXjki+ug1bflbPiL+Qx4NLhykteSpFP94GYztEaJ8qw/8Zbpu74DlzIpo
         pNjhMoKtGsqTD+eRE1i1zuanUxGnKINZWkmCnAfHwvxiYQlyAf6YYWqyizU5nZ+p8GPg
         dLZGBL2TYxhyAbZITlSOJoBcoQUkH5GYkCvSphgYPGHxHucV90j+52ln6QQJMC0mSarV
         O0i0P3O3Rf+bDCgbEc7TR9n8nIQd1hj0YNvgvaoEt+deJtJk2sXlqM3mCSy3x2JeeOHE
         BUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036753; x=1796641553;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KZ2ZZaUpT0yNubovoxde9t6IXGQfD1yAKdNM63OIhGo=;
        b=s3XL0np0iMVbIEC6WzaeHV/mzuMPSZkc3eBlpj3+sMm+qLlGgwDVGuuc5InEgo8hOJ
         YKjfTD6aYhA58bnajRqmp8jS3qnJ7hGo4nwQAtk8zanSijviTh0PGRHWKniMBR0f0Xt1
         6jLwCjDYnlXkDdLLFuamaM23nkBpa3OpVa1+1qbac1h/c1vD9CrD4Fnqsi2jVEeI4ML8
         UsWNut28x2F1wMQKzZ/KDwJKm9td1G6DW/LzesZyonZOWJAanVpNu1bQtR8HknP5K/YR
         eXpDgQU+gVw2bTwrYcqknhRXjHNUCeO1+ZkgYjjZ4nu2oZbAk8/3H6C52TO39phKp4Ll
         CWZA==
X-Forwarded-Encrypted: i=1; AL+hErFpMsZSbtB2BJJtIC5KNimOx1nsPanLUPUu7ESxesWHFwCBTNejrsi9WM4Cf/qMCs1vlOqJqwjSOWilB2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dYnnGkOADgrAMJiLJ/oPDMjTSa7II9F2o25WVs6rIs8zrvVBi
	NvmuOk+yZGLFPoCI9bqq4YLL3QEIb4xCRW7fYC8GwoOzWCvygtOwWRI=
X-Gm-Gg: AZFdTZfJtmSzI/x9pF+rBMNvL4/YznOqTi6boeBdH5phStGE8d0TFxWWJnSLCrWCZKl
	5Nz1P5BvjzlZaTvLngZzvdvzK8WbA25oLXKPAmWsdDzR1PRmQz1dQcOX+JpKQyeUEo28qsfTFCP
	tMHeKo0Zr61wppBUOzWMNyMUpkmOBBoT4NMAxkD14kvndFjlGpJ0zxy7jhmlVGNuFzsvdw+749g
	fOreguTw+u+upnEN/FGf5WFUYcgAJu92JRFAC3OqfaY3zvhMuLK+lJtL4S6NMpYdcGilXsEyLDG
	ECHuDLw05zM2/ygL2GggWS30cF1TUVWl1vzgqB7bh/8hYPOWIpT8sq75s/B3Kl0AyiLSZz0ETF8
	TC1XzfZMjM/gsUBabOiKf5Vwllq/sOZ3dj9WBpbQSXwK4Di8oVgtTnFhSn1mNnl7CE2Qk4H7WIv
	KgcgmnxhsS79Bp0w/kLYJF5CBbUzKLRIuNpyxv0FcrOLdRIY32W8BwuD9DreneBKSwNk+48vp+c
	TfO85W8aW2xJRY6ydQQF5JWRk7nxNddFgg+2J8Z+28B6YgVWCpWx/q4Dp+P2HmSXu/4YeWLrycm
	BSHe00VTvLxw8lyocoUzSjesLSBTe7oi4MOpJ+/qdTgtc9qbhiiY4/pp85weCGTpeFLDZw==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id 5b1f17b1804b1-4bb88826c1fmr637577935e9.32.1796036753433;
        Mon, 30 Nov 2026 03:05:53 -0800 (PST)
Received: from otos.tail123bf0.ts.net ([2a00:11b1:10e0:eaa9:1d8b:b513:4246:d7c8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm468535695e9.3.2026.11.30.03.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:05:53 -0800 (PST)
From: =?UTF-8?q?Oto=20Sk=C3=BDpala?= <otoskypala0@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: wireless-hotkey: Re-enable HP 14s radios on resume
Date: Mon, 30 Nov 2026 12:05:41 +0100
Message-ID: <20261130110542.808136-1-otoskypala0@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the HP Laptop 14s-dq1xxx (board 86C8, BIOS F.42, Intel AX201), Wi-Fi is
hard-blocked and Bluetooth drops off USB after every resume from S3:

  iwlwifi 0000:00:14.3: RF_KILL bit toggled to disable radio.
  iwlwifi 0000:00:14.3: reporting RF_KILL (radio disabled)
  usb 1-10: USB disconnect, device number 124

The radios are enabled by two GPIOs, which the DSDT sets in the _STA method
of the HPQ6001 device. Linux does not evaluate _STA again on resume, and
both GPIOs read 0 after S3. The firmware saves the GPIOs before S3 and
restores them in _WAK only if OSYS < 0x07DC, i.e. for OSes older than
Windows 8.

Evaluate _STA again in the resume callback on this board. Other machines
are not changed, as the other HPQ6001 devices' _STA may behave differently.

Tested on the HP Laptop 14s-dq1xxx with this driver built as a module for
Ubuntu's 7.0.0-43 kernel, with Secure Boot. With the stock driver, both
GPIOs are 0 and Wi-Fi is hard-blocked after resume. With this patch, both
are 1, Wi-Fi is not blocked and Bluetooth stays on the bus (2 of 2
resumes). Not tested on a mainline kernel.

An AI assistant (Claude Code, Claude Opus 5.5) analysed the ACPI tables and
logs, and wrote the patch, the test script and this changelog.

Signed-off-by: Oto Skýpala <otoskypala0@gmail.com>
---
 drivers/platform/x86/wireless-hotkey.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/wireless-hotkey.c b/drivers/platform/x86/wireless-hotkey.c
index cbe92c967..d64bd9d36 100644
--- a/drivers/platform/x86/wireless-hotkey.c
+++ b/drivers/platform/x86/wireless-hotkey.c
@@ -9,6 +9,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
+#include <linux/dmi.h>
 #include <linux/input.h>
 #include <linux/leds.h>
 #include <linux/platform_device.h>
@@ -176,10 +177,31 @@ static void wl_remove(struct platform_device *pdev)
 	wireless_input_destroy(&pdev->dev);
 }
 
-/* The firmware does not keep the LED state across suspend. */
+/*
+ * On these models _STA also sets the GPIOs that enable the Wi-Fi and Bluetooth
+ * radios. They are off after S3 and the firmware's _WAK only restores them for
+ * OSes older than Windows 8, so _STA has to be evaluated again on resume.
+ */
+static const struct dmi_system_id wl_sta_on_resume[] = {
+	{
+		/* HP Laptop 14s-dq1xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "86C8"),
+		},
+	},
+	{ }
+};
+
+/* The firmware does not keep the LED and radio state across suspend. */
 static int wl_resume(struct device *dev)
 {
 	struct wl_button *button = dev_get_drvdata(dev);
+	unsigned long long sta;
+
+	if (dmi_check_system(wl_sta_on_resume) &&
+	    ACPI_FAILURE(acpi_evaluate_integer(button->handle, "_STA", NULL, &sta)))
+		dev_warn(dev, "Failed to re-enable the radios\n");
 
 	if (button->has_led)
 		wireless_led_set(&button->led, button->led.brightness);
-- 
2.53.0

