Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697428;
	b=JmgBsavYzVHy2H0EVJ3NLpGw//2ESURDDSEvRb/LBRm5TK+DdB5XZ3yRe2arwIkE94j7
	 K/jdkwd1Gz8zPn3qbcc+f3B8C/3I5PtNmzBJWt5mVamtZi+9jicyqnJpU0ozm4efUI7I2
	 ywcZnBi1hugMyJFuFvMrLfWy1IBPOT4WSVN4gIjNSdSVkR5nPZupIBrK0LIeIyUV765Ir
	 XHaAahCP9YC2yn2FGV4if92lwULYn8cd1lY4e8nqAWky0P+GkWJgJPCbx1g6NEcGqi2a8
	 /yjGahvIB3EKZoRYVzYiSjH5KqzGKCf6KV8ypKl6EY1pHB1pQouTBU9dV46PkyO8kpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
	b=GoMCIngKo9FqeyyewynYc3POW0/SQ58SbLaTCt6GrbkekiRzU2pG5CHR790z46HoR76V
	 0uX1XtgLByyIFxrwpzxcTK7/MZeSEDa1EdesPeM1otaXjdk5QKNsoQRD8JHao1laBFz83
	 Y1qibrkV2m4cYaYsrJQGffL+zRxX5/kqLRFJ9i1sTnvJBEF3jNRCV+Fsn6WPCUahaRb6b
	 VHJX4Gv+khGIOU7aOmDnnSCjKnzaLArbEEczg1a40oXJtQg9XrO/c+LgIJTseiuSqYpxU
	 CLCQExI3u+yM/U2djp6xru/bu+r8wYi6Jbqk2kXtZuMlk7a8DRfTjpUpdv2RFJDWd2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrz3iyrA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DBC606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DBC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrz3iyrA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so3497246f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697426; x=1797302226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
        b=yrz3iyrAPhV7IvAKJxAJ9p9hYn8Ubi+EKFVgSTBYoZ7rwZVN6vtbM253BKUs2qUVXO
         FDLNUOd2+LoWMQaVrv8szwhomEGWLv0y5jS2ehAPwmui/kWZ3AgQnGICFTyjh9HeqaIo
         n3S1qmzVxzycekZp/yoztoKqyRIbDqb+tVHEFYBqOJal6+7mHpvW21BUCSiPfK9p+awL
         IVOYJlm8vY3p40Z/Rc8VEnzsccX0BB+OG1tbTZtEs4X/3KD2zrtLosTTy2lCJAEOBHLn
         F7SL40V9hqDWe7xDPePE+W/HJ+rktN2CytABssSZWZC/C6scConjxDNBlLztifldQcBK
         r2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697426; x=1797302226;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
        b=S0yA4RTWnyDaC/vUM57B03asdxFYijxzBZ1WVjcoD63GCIjH//Uqg13jLNfBJK4gt1
         znZQsrs6Xku0VUI3q+Mi2kKpqdv4cgfqX20Dqh1rxe4g/pjDcRT9lDInMEDD1siO1N3l
         nKGbnz1/7Apryt7QqPanHqh1FEj1Kwq1jNImnvNzXcFxnvUqoStVqZzV9CePsLyPZWty
         mkC19LlMT7ycpOlUtSWhIVrQpY7P3AYRph4qK+7IyNo6/t3sDKPLo3ddLtfZCYjXWjRL
         ZaVH6AFE6NoYwXx6WwBoHBmQUvacFikZ7vWx/dGZUOip99UrhOnh9P6H/dBUZvG22plK
         tqKA==
X-Forwarded-Encrypted: i=1; AL+hErHp9L083CcrfbJl6wrgdC5DnJlkfgDrVcxJgtF9cYjTFP+ucCDcs2m7fJJHssCyyA7F1OiD68hgjityZLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFULl4KldOkNQw1rxYz1Dv6nfwMOwp9s2dFQ+0ARyDsJ6Lv+Ih
	5JYFbjxT5AMP5Nb8LaPirsw0wbZ9CUi1PPp84FFk1PLYH127HfqnHa805qcFa0kXFhY=
X-Gm-Gg: AZFdTZfca9MPNPQg9RqrVk+TSPLed3HG0cBeyGht3kKTuZVjLjFIXB6k05zK1OrNQ4f
	szSa5mVbGUAYtj7E0gwZX08gOF6bYlS5WJYwfuOWZO80LMWEKK/Il45aiIlfk8gxhYTBqnP2nAA
	99hApI3i+cZIrcvuPVHFs1yaMliNJRGOoTQK/eJ3bBhsbYl6F+cnIf3PGhhA6+JzFOWFjYknZ8+
	ksjFwQ2LvWG8AmtVVlOl4rBPobOwmeGubL4IpjKXZz6nX0zJKFe+a146WYjAK38scqn3ZERchLg
	Y1QFVskNK7JHhT28td/JJvIqmfk/QTGZ5TU9kcry5/glNKue/NDgsNPy6DDBZzDSowJ1CE+utjo
	y4a7/j6wIaf0bkzPuRbdBXe3abjijLQMYWwea6btzp2oBKXYn0wXLPZJe5FAIjL2n9OBt9Ne6oc
	DJ7W6z7vgapPP3mNgbObC6P3z8oO6kxPOL/Bngo1qmPRps56joLdHZR13KEq3w8aBO9BuqzDh3D
	hd4o12MZrc6YnvscTyO/FqD6zDK4IdWTAT3Oz/9zergCLCu/AG+sPSnzgueensJuFhY15xZt6kd
	drPOUioKVReJva/ao1b5+gvSvzByoCK3YE/XRD6vNvZe4x7KBHgjLDStytgDjXKLXHqz/PPgASV
	/9ESyefGFxjby9SI+5/4ux4BXj4ZV+dQvOghsu2WrXOBjwAvkYSD9Xez27Vyz/rCJ7e42MrG+13
	X52T0oZmhU6Lyu/Qv2Kbl+XEZl
X-Received: by 2002:a05:6000:2286:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4d1e291c30cmr24320610f8f.5.1796697425845;
        Mon, 07 Dec 2026 18:37:05 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm29384531f8f.47.2026.12.07.18.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:37:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK Executive features
Date: Tue,  8 Dec 2026 03:37:02 +0100
Message-ID: <20261208023702.3995197-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The initial support for the SLIMBOOK Executive (13th Gen Intel) only
enabled the battery charge limit. Enable the following features as well,
which have now been verified on this machine:

- CPU temperature and both fans (hwmon): the values match the EC
  registers and follow coretemp under load; the machine has two fans
- keyboard backlight: white only, three levels (off/dim/bright) cycled
  by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings as on
  the PHxPxxx devices are used (single color, maximum brightness 2);
  sysfs writes, brightness_hw_changed, suspend/resume and the UPower /
  GNOME idle dimming work
- super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
  the state is restored on resume
- AC auto boot: with the option enabled the machine powers on when the
  DC adapter is plugged in, with the option disabled it does not; the
  setting is retained while powered off
- USB power share: with the option enabled before power off, the left
  USB-C port charges a phone while the machine is off and the USB-A
  ports supply a small amount of power (the phone reports a charging
  problem); the right USB-C port supplies no power. With the option
  disabled, no port supplies power. The EC clears the setting when the
  machine is powered on again.

Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
toggle gesture), USB-C power priority (0x07CC has a different layout on
this EC: it reports the power source) and the charging profiles (the
BIOS uses the charge limit register) are not enabled. The machine has
no lightbar and no discrete GPU.

Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 6403621ae899..c250794fb902 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4nal_descriptor __initdata = {
 };
 
 static struct uniwill_device_descriptor slimbook_executive_rpl_descriptor __initdata = {
-	.features = UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
+	.features = UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color = true,
+	.kbd_led_max_brightness = 2,
 };
 
 static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
-- 
2.56.1

