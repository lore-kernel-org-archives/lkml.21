Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299927;
	b=DrbLVX0I/RDlTn2LhjVjH2nEisjVgpv+Xa3MfJg1P8xNHY3nPaBCvQgiH4lvNwqNTl8C
	 Hzgk/x+H7db+nCbEMM0hayoPH7LXUULmcdgf5/svfCjiPYO4+0K9KlkTN39PuGXsl3OQ+
	 K6jt/ljPNN3TxMCuSn04PKxR0Q4FZT2zyxedRqMUg6Izu1TC/P/SJzG5iS801URKG4/c/
	 annBBu1CUNzBvlS/cO3uThzRWDe4j1T9ks0Cs4TQM4GNgckkf36yrTTbX6UPlz445LwMZ
	 WMn13nUFRal5HP9mDek0LFTpmSzAHJ82DV+KjEb1UbJjwl+aeARZAAXRXJVHdKm57HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
	b=oplo9ERRcIgnYJceBt9o3o+bwt2awxS8cxnmGiVw7+8HB0CT4TT3ewVqKQZ6tajpjmsd
	 9PtLozbz33gN45iWyZBkjp1qamhY2NzpYPpQO83sba3/Fo/p7gjPKGHDRsKfY087wifsy
	 JWf4cysOR+WlzPPf+mktG49lx+vFLiu+y36JCzIa3ihJirNoRiayv8IK75rATifTnejt8
	 Z51t93O2ORK9QFZi9QZqtgetDFucaOVV7iFiNZ0eeaiWdUsRB0aI23+rpHlFOWi6hlzAc
	 DCsjhrJAL77acItiV1yEKMZm4P72too2xNZjspSjqoIZJ1qlFlmVQkqi7adVlFYDfkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uPtwoCW;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3D4606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3D4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uPtwoCW
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4876972eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299926; x=1796904726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=0uPtwoCWfq+pVBtQzGRtyTGP8ZsS4G8DRTNJncJODrNLDV3AG5pV5f2u/9NVYgehZD
         OCQA2hpmDcnpgC2EsAc3Wy+bBk1qu4GwwmANZMAYX8Gp4qRSSdponK86sbXixFnBymOU
         tLfbbBrmaG5hv2rA+qjnQ5T3hcybm5GndOKR8Fy6ZrQFqNlgrvWA5cnmH2ZKBwyFAEgz
         lSOSlpIA0f32qG1Z+TaTItpsjB4RXHmSBnBPAGcuLzPjofsIk23uJaUwt1yx+sgQGWNJ
         QNmbirv3QTswK8/dIRyAzl/oPrwVAduSPcIzPhtdyJu8SEtz74sf84jx4VoS2c4FCxvV
         bouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299926; x=1796904726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=KmPLoFh+KrYJ58eSKijljPDu+KnVVKuTB9vaArBfx3doYyGDhSoy5ivCO5maXII4W9
         jy6FcGeeeMXTQUkbA7ifwErmHOnfK/nbKOjGDcsSZnh9Lb5Hn+fklLkMBANkAhcoIBq+
         GVeIXvzqnt/jc8Caw2Dd1U5zYE8MZn5cnEqkS4EitQl/txDwUmdRALZRH24GiSr0Ue0p
         paVVdDW4Z0+VBEcGtB+uRj1AvC9s8MF4wWfaorMsd/zwOeHylzIjfzDRXSfZUIycAqw2
         mpSDL8HOcftfdGwNEleWOHr46ACrCKSZ3Y9wyOMvANoCYumEvlhoHi7R2slEhffFaxS2
         yUUQ==
X-Forwarded-Encrypted: i=1; AL+hErF2OPb6TqTYVr0ZCONwlPQSQuyfHy9bkY8Ia34/RnYRi/jAMTIlObB89OYunEnUy0sf6zcsSlH6vceUAjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LRvkDfiG0FHNJ0XqO+YyqmvU58Bobyr5J1AUQzSEQ+TSWL9X7
	fWtCNIBQAsYnDYFaMYcajNQonnVwVtdw9eaIXNTEpUKvR7PwvlXhQ2nb
X-Gm-Gg: AZFdTZenpbXwt23yhFD0snlrxPKv2f8KVA/88lkUs/j+10ScpWKPmEfBqwN8vxL6fng
	/OshK8OjglTlP9r2GP3SsMaHbVriV2ujccI7qiKjoIXkUYgEZH1JgFn0n9yH/HNLW/J00V5g/ZM
	T4oa3/I8SA8vaXWC2k2HRz/6qRj464FasH8lFNGTgrmoADxSZ2qv3Wa6sdp2CeVFz+wIQjluijn
	psm92NJVt3jjKmCvU2Yj0A/9rEq6vi/h5uuhUFHIEGkwjQ2dipovqITMK9NsVq9DobBDxpv4r1j
	KmRaxCV+w97FLaMo1F6zFRhzLWgvrs9oCFDc4q1pDfgqY8IKl8/Kc0hPRktyzBcj1Sm6xY1hIu/
	4GDL+SNiC9JpXib1seude67rXskEGbv3ZzNWX7s8o2t9b9aa2i7Lteiu6o5wsMXGaitGMJtsDLH
	Yq658RtAWM9lRSCxgWrA3kddY6GLL7cYFT1FyVPJgpcGJlsVWzZ+QJq8uECj4hMcqnPDPRZXRmR
	PrDc8EQdKVkLvo/EiexmzDwDgF+5nnZYsIHaZPsFF3HMxoBcRnVCOvyHl1i0KNem/HHMULGe6SI
	edOiRHKhj+YHp6oxY7YBeHFmLHIX
X-Received: by 2002:a05:7023:a41:b0:1a3:87c8:7efc with SMTP id a92af1059eb24-1b5569026dcmr36892739c88.39.1796299925983;
        Thu, 03 Dec 2026 04:12:05 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:12:05 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v6 3/6] platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core brightness
Date: Thu,  3 Dec 2026 20:07:01 +0800
Message-ID: <20261203120704.41431-4-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

A write to /proc/acpi/ibm/kbdlight writes the EC level and updates the
cached level under kbdlight_mutex, but then assigns led_cdev->brightness
directly after releasing the lock, without telling the LED core.
Commit 06da5325d02e ("platform/x86: thinkpad_acpi: Stop setting
led_classdev brightness directly") already removed this pattern from the
sysfs path but had to keep it for the proc interface, which has no LED
core path of its own.

Stop writing to that cache.  kbdlight_set_level_and_update() now only
writes the EC level and updates the cached level, under kbdlight_mutex;
the sysfs path uses it, as a write that already goes through the LED core
does not need to be reported back to it.  The proc write path instead
calls kbdlight_notify_level(), which updates the cached level and reports
the new one through brightness_hw_changed, like commit 07f48f668fac
("platform/x86: ideapad-laptop: add FnLock LED class device") did for
the ideapad FnLock LED.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>

---
After a procfs write, led_cdev->brightness can retain its previous
value.  This is acceptable:

- Reading the brightness attribute calls brightness_get(), which reads
  the level back from the EC and refreshes the cache.
- At this point in the series, kbdlight_suspend() also refreshes the
  cache before suspend, so led_classdev_resume() does not write a stale
  value back.
- Software blinking may pick up the old value as its "on" level, as it
  can after a Fn+Space change.
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 44 ++++++++++++---------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 3ef857542..80601ed2c 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5113,12 +5113,11 @@ static int kbdlight_set_level(int level)
 	if (!hkey_handle)
 		return -ENXIO;
 
-	guard(mutex)(&kbdlight_mutex);
+	lockdep_assert_held(&kbdlight_mutex);
 
 	if (!acpi_evalf(hkey_handle, NULL, "MLCS", "dd", level))
 		return -EIO;
 
-	kbdlight_brightness = level;
 	return 0;
 }
 
@@ -5147,6 +5146,21 @@ static int kbdlight_level_to_brightness(int level)
 	return level;
 }
 
+static int kbdlight_set_level_and_update(int level)
+{
+	int ret;
+
+	guard(mutex)(&kbdlight_mutex);
+
+	ret = kbdlight_set_level(level);
+	if (ret)
+		return ret;
+
+	kbdlight_brightness = level;
+
+	return 0;
+}
+
 static bool kbdlight_is_supported(void)
 {
 	int status = 0;
@@ -5195,7 +5209,7 @@ static bool kbdlight_is_supported(void)
 static int kbdlight_sysfs_set(struct led_classdev *led_cdev,
 			enum led_brightness brightness)
 {
-	return kbdlight_set_level(brightness);
+	return kbdlight_set_level_and_update(brightness);
 }
 
 static enum led_brightness kbdlight_sysfs_get(struct led_classdev *led_cdev)
@@ -5253,20 +5267,6 @@ static void kbdlight_exit(void)
 	led_classdev_unregister(&tpacpi_led_kbdlight.led_classdev);
 }
 
-static int kbdlight_set_level_and_update(int level)
-{
-	int ret;
-	struct led_classdev *led_cdev;
-
-	ret = kbdlight_set_level(level);
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-
-	if (ret == 0 && !(led_cdev->flags & LED_SUSPENDED))
-		led_cdev->brightness = level;
-
-	return ret;
-}
-
 static void kbdlight_notify_level(int level)
 {
 	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
@@ -5332,7 +5332,15 @@ static int kbdlight_write(char *buf)
 	if (level >= 3 || level < 0)
 		return -EINVAL;
 
-	return kbdlight_set_level_and_update(level);
+	guard(mutex)(&kbdlight_mutex);
+
+	res = kbdlight_set_level(level);
+	if (res)
+		return res;
+
+	kbdlight_notify_level(level);
+
+	return 0;
 }
 
 static void kbdlight_suspend(void)
-- 
2.56.1

