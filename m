Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270744;
	b=OpgUUDai3bGKndpXv9HZtU3GWXqm759y+PkUmwQzYKgjWAbf5RLi85PVVtbruKjyXAKw
	 b7uNP+L+hcHd/jHTmPC+t6KSVGRjd0gaUaqh+Ii/hXtWPAqF9Gxq4w/qhnTQm1hKsU3mP
	 EqBsIMpRLzDW5hNCQpj6bnAfZ9M40gIIV3OUItMmcaGqwVyqqc22Y02EaNXOTxR9UfGiw
	 uFSGvbyHHTXNyvgtdHB4qTzPJcE9gwKgsD8BfxROWhS8fX6D/oL50hI0kLDP19Hz1N+fe
	 UjEhYuq4ixvK/g7q0mSOtIXxyJOTXI46vqa4PPUETRbzfCkGZMWazwwoLGDEWoS/7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCW1V+BOHZtd1e/Oys3uHJW0/tgttKkZmK77x+C9PAs=;
	b=ZHKHCI8s8fEyxk8ZiXxXh9IyH2nGj9Ci8l5iaq3vvBTh+TRRlzO1U5IGXFL8jtq8GaA9
	 eIcQFrUSMT/i3IxZ3VVTzRzjdMjpq4u7JlnJCSm9r7VsqQUrA/R8u+q2xDIyhTWVMG6gd
	 RbSVdCQuUKE9fyloT2Z07+zLXnFOUaOYKUyBYKW4AbIW90VNvNdDACAkwy5CE5YFdXfHi
	 O42Aaf3kx3fpIJzRpC+kqr6QkS38wcUHd77/1VBF7cpB05unsHZhLG5HRrw37PVqi+7ji
	 JzerJM6V0xOUjVymeBmw9PV6PI/KJa5Yk4PjahcmW1zeCFKTHzK9/5HYkYwlC14x/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/UmjDJY";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E3F606A322
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/UmjDJY
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso28477121fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270742; x=1798875542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCW1V+BOHZtd1e/Oys3uHJW0/tgttKkZmK77x+C9PAs=;
        b=J/UmjDJYHUjHnuE4l3FCJbvqQxe6VHSQXlnMoExbkKCGcKQ+T3181ytlg4l95NCY3o
         HHp/4vSR/MkdjzRV49yPs5cwutN7bwR0drhlhArx+N81Gxt1KHKcJuUlTLX85w0F6BG2
         B3djK79JHWkFsaxOwxe8d44D1M9R0ujRJgtvllEuP+OVY4NIXygi3Nfi8/0bPpWwEkbf
         /xU7HEGO/Hg0nELPay5KD6QNXvn0x8Lg6vRxQaNSgVc8wPvyVttFdLwY+9B7EsMlPgxd
         dsNiQcxl9wn42apuBdenXR5HGu+Sk43HwzRhP7RZtfmdTvIof8giNMR5J5x6pYKfikB2
         sccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270742; x=1798875542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCW1V+BOHZtd1e/Oys3uHJW0/tgttKkZmK77x+C9PAs=;
        b=axwjEdArtNugWVfemITXo8DjTIfl9BNZ7oWdMHSH3JNhigVdU83dlevrxkjFK2lBoc
         Wz3uhuke6Rg0ThQBnfrycXX51ZpJh5NGMd2x5azBUPuSB0Ytqk+xjbQT34lDED1FWYi2
         6o5BMa0LATLyXOvC8irGGKcaFPc9XCSn9UAJLpJy0YRq4NCDhDtL0JOgD2IyAR8/+bUF
         ml+4salnHGR/abw76MBz2xIsmYds5hTSdySCs8Abrr2OpLj7hTUJ+vpqMBOgfYo8yBV7
         p+vPVTOCcwU870/Mjxt0oih108z4vDIUDEKqEDVg6Tyn44ug/Izqvb3PnhwSV085+4Fv
         5O2g==
X-Forwarded-Encrypted: i=1; AL+hErGmkzfQdaU93AT4LmoYtOBdIiwwNfx7WB1z67vmc2hgf57gUUuic1kzhQ63yTlfmwoEEvsyCs+56sfesAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6D0tZViWLTl9Xc2CziPGhpadc1KnJuGcECzKcbABOKkhnP8jb
	LWXD3nqyLCk+TuM43DNAOHRPjvHyVtcm3fNFX657ARJrMJgEn0C+8Qbz9d5ilGFGh7o=
X-Gm-Gg: AZFdTZfKkPqo1N0Oqo8HOwQl6UMdaBB+bDpPgNB5bswSl8RUYH3AdNquKvjgaHdjgKM
	tsEXbv3EOceO4ovVMwrjN924JV4srm59JbokTq2V6Bn3j+Tw1QoRW1JUWGLH+07x9rhO2khlRlH
	WMMqCOrVQIJdojkL/wkDwWwPcFArKbWUqzmwV35pxLIs2L7g8jVKG+Qq5C/Ua8x+TN8WMVx9oZw
	xLmjejwMNKW8G3ZUvdbojsUBgiVIDpig5MlZ2LMyzrIu8eKSzP+QbYMfgsmBv39heJCOXSlajHm
	fW5Zfg4w9g/OzjxLZKfbLIF7qBW2Tb0ybnFgFCYtvZBAsikAm8QCREzhPy+dAvq+8wumsN8VZtQ
	hP+JHQ0tmS3BTDRJvz5GpXd0Q2MfQMjs7+rzaB9bcqYbgAR7JugNBLj17/O2H0zv2T64+RIdIVO
	3GxgxBJKk2grGRtBki/eVEcGdXymzaCadcjTX2jC/m9OiT0npsCGoPPlqZQ3Npc5zXDZCIBfOLo
	YxF5NXUIXw2VOObXjl2WjP73YYk6ADejXS5hRyuwKQN5PtTF5+yhnVmxLZIjntEhiUh3AlnqYQ7
	TfuHbhg595LyYEvSj+pqxd6uQwR+YcR9hKV/2zg1o3p4ekIbkGE=
X-Received: by 2002:a05:6512:39d6:b0:5c5:c6e3:c99b with SMTP id 2adb3069b0e04-5c5c6e3cbe4mr2049462e87.44.1798270741595;
        Fri, 25 Dec 2026 23:39:01 -0800 (PST)
Received: from ice-home-ai ([92.253.236.56])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm754701e87.53.2026.12.25.23.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:39:01 -0800 (PST)
From: Serhii Ivanov <icegood1980@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: safinaskar@gmail.com,
	westeri@kernel.org,
	andriy.shevchenko@linux.intel.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-input@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Serhii Ivanov <icegood1980@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] HID: i2c-hid: Skip SET_POWER SLEEP for Cirque touchpad 0488:1036
Date: Sat, 26 Dec 2026 09:38:59 +0200
Message-ID: <20261226073900.106607-1-icegood1980@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Cirque touchpad 0488:1036 of the Dell Precision 7770 raises an
interrupt when it receives SET_POWER SLEEP on system suspend, without
being touched. As the touchpad is a wakeup source, this can abort the
suspend:

  PM: Triggering wakeup from IRQ 14
  ...
  PM: resume from suspend-to-idle

As an early wakeup also cancels systemd's suspend-then-hibernate, the
laptop then stays on until the battery is low.

Commit 26dd6a5667f5 ("HID: i2c-hid: Skip SET_POWER SLEEP for Cirque
touchpad on system suspend") fixed the same problem for 0488:1063. Use
the same quirk for 0488:1036. With it, the interrupt count of the
touchpad no longer increases during suspend.

The cause was tracked down, and this patch and its changelog were
written, with the help of an AI coding assistant (Claude Opus 5.6).

Cc: stable@vger.kernel.org
Signed-off-by: Serhii Ivanov <icegood1980@gmail.com>
---

Notes:
    Tested on a Dell Precision 7770 (BIOS 1.43.0) with the patched i2c-hid
    module on 7.3.0-23-generic (Ubuntu), touchpad wakeup enabled: suspends
    last until the RTC alarm, with no touchpad interrupt, and touching the
    touchpad wakes the system up. Without the patch, one of two suspends was
    aborted after 4 seconds.
    
    Proposal: this may also make the gpiolib quirk for the Precision 7780
    unnecessary, commit 2d967310c49e ("gpiolib: acpi: Add quirk for Dell
    Precision 7780"), https://lkml.iu.edu/2512.0/04377.html
    That quirk ignores the wakeups of a touchpad with the same ACPI ID and
    GPIO pin (VEN_0488:00@355), so touching it cannot wake the system at all.
    If the cause is the same, it could be removed, and the 7780 would get
    wakeup by touchpad back.
    
    I have no 7780, so I cannot test this and do not include the removal.
    Askar, could you check the product ID of your touchpad (0488:xxxx in
    dmesg), and whether the wakeups are gone with this patch and with
    gpiolib_acpi.ignore_wake=none@0 on the kernel command line? If the ID is
    not 1036, it needs its own entry in i2c_hid_quirks[]. You also reported
    wakeups after about 30 minutes, which may have another cause.

 drivers/hid/hid-ids.h              | 1 +
 drivers/hid/i2c-hid/i2c-hid-core.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9ff3b4fa5..b3715c94f 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -359,6 +359,7 @@
 #define USB_VENDOR_ID_CIDC		0x1677
 
 #define I2C_VENDOR_ID_CIRQUE           0x0488
+#define I2C_PRODUCT_ID_CIRQUE_1036     0x1036
 #define I2C_PRODUCT_ID_CIRQUE_1063     0x1063
 #define I2C_PRODUCT_ID_CIRQUE_D0C1     0xD0C1
 
diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c-hid-core.c
index bf54c6102..dbed38e5d 100644
--- a/drivers/hid/i2c-hid/i2c-hid-core.c
+++ b/drivers/hid/i2c-hid/i2c-hid-core.c
@@ -138,6 +138,8 @@ static const struct i2c_hid_quirks {
 		 I2C_HID_QUIRK_RESET_ON_RESUME },
 	{ USB_VENDOR_ID_ITE, I2C_DEVICE_ID_ITE_LENOVO_LEGION_Y720,
 		I2C_HID_QUIRK_BAD_INPUT_SIZE },
+	{ I2C_VENDOR_ID_CIRQUE, I2C_PRODUCT_ID_CIRQUE_1036,
+		I2C_HID_QUIRK_NO_SLEEP_ON_SUSPEND },
 	{ I2C_VENDOR_ID_CIRQUE, I2C_PRODUCT_ID_CIRQUE_1063,
 		I2C_HID_QUIRK_NO_SLEEP_ON_SUSPEND },
 	{ I2C_VENDOR_ID_CIRQUE, I2C_PRODUCT_ID_CIRQUE_D0C1,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.55.0

