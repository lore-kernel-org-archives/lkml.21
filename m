Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771592;
	b=OQHA6yeONiaAIhT7djSSvd0YvWUFMinSdMGiPEKoeWxXICQ2A0o4tzEolEEmmcLZg5Vs
	 VbeDt+xT4vqFGzsJqWDu97ffiWIMso/+ndmsa6eyi90G1/cWMgTBAE6vwHJlZcRllBwEo
	 DcpMx9MSSwTcZzPP6XhPZ4gyJjT999Z9dgx0s4X6LQpE48BsBdscnf48yNXowPC19yrkk
	 YC7JvtTmc0KQn2THU/zLbe9HY9Egi1JbbszVMmdcVE8Aw/L/F84BmA0SWKEfBZrX1bmjK
	 5QvwZQJFQy9ZfgiNvM0JwHxb9sz/ZASc+oPEjA/Nn8mJS9w1xi5LJooL7TQsI0mlkRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
	b=4rFBg8XgySEhJU9crURQlJ9SjE2tq27+c0IlGV8hwYBQSejhSp1Wau6kvjTLraUBmC/b
	 /VzuzmnYRgjLhVIVa/Gmh0W4NSXzajz65OMd8YW14xW8iTcSKKuM3BTNjuBdaWzn7Z24K
	 biK3havUIOHFpTXuTxJ5HQB6M57GCFyKdbmAr+xAk8Q+iMr/RXhNlMm06Zzx5JZvwkk0v
	 oz+/Pr61hMeYr7zm8Hobn1IG9QZ3sOoAi0g76Nv3blp3w/v9wCGe9avjxU3t38WF4Zrn8
	 PkoFJPTamHeOWBojykNXRV6hCYqMP/JzzmuS8Xb6d6FfHh78cJAqj55311iIduTZTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azmX3z0O;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350DA606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350DA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azmX3z0O
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso598275f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771590; x=1798376390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
        b=azmX3z0O6T4dI0ZreV+B0kFf8ODE/HBKnJR+BaRCw2JGCLpi1dr6rUdERO2QJUf3wh
         GZaJ0XMa/TN9w0coAgfcXO9Kx4X1wWNHv2PtYpBklB1fmhrGxygK417DinzCE7B5LB8H
         QZ7WcVlUVnj+ef6X0Qtffx3esjdxtTLOSbDqK2aHQM6Nc4fVpV1Ys6zC8y20q6URnpTA
         I64ucvRau1TDdfplQcTc4wd1csCNxiYurKSzaTY4slgux7pq27wDuBDivF6UrVq67+1W
         SVPsPooJlB26Zloivo+UqmVpgBBvO7tIf0zST0CkbcS3VyS+qjpQYWe5GCazO+oLQYLU
         I+5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771590; x=1798376390;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
        b=n8YfxvyTmUfOI1A+WfpTUrGQZV5IwbBV25pK+22QsBcM3SHheVYPjEpzizb9sAviMb
         +3P9JyKhxwije8df/u9IdBwGqhfDpwVonDW0mm1BEuARf16Y2hPmbhfnPSGxpBSDFnAv
         WmBSchYXbpUbETNJfv84nPDShi9nxjh9iKIrX3PZwzgiRZPiIfodgGsw+hEuQGiigL0E
         8/RvuX/BpD7RkXda1LYIjVffsIGnE83dUxKb0JOux23wVumQfenblOzS/NCBqo4mQO3d
         b60hwAXOilzfZt94zc2EjX/zmE25Kc5/YZbB78FsNZgxHJtqkB1lfMWCgPY9G4vEWsBX
         YwTg==
X-Forwarded-Encrypted: i=1; AL+hErGiQv4keQ7bg9UxHS59iGp41czZ1UBlHD+kMKpntH3lQQAq+Rh+qDPJf8dFTs4SQ1BaPpRh4UsYJLC+OE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+b+4FqGoqOUOSoT0eCUWTzCO6DxXYbFq2vWzVo+rxnp/LHtjZ
	M6gohLvjrex1yOynIsvZ65AnAuQsMFockHvngrcjm1+ddFYjwUI4wZ48
X-Gm-Gg: AZFdTZeou7lxf9h7y3fL6TFf7gFos9EoUWnZ7fZemYDxCAVrsNea+ar2+jtoLWwVLSG
	wKcahcNy4oaidRUYwSPmOuQfY0M8nrr0iZMLpHDgTaBGILBFdpO0LKbyxcIDXP1drX4TuNqNyu9
	PeQmH495j0ldGJg0QiZU+E2VjI9K0CWbU5c9xFti3iuyMDhp5aHWBC3BfnmXOx0rRMHNW27c9aC
	avOt5Qdr02G1dkfwIR7Qa/l8xnDPvjtXpx6DQ/FyZPFDHkrxn5V/2cHpD15NJpT0uUcNWSWBNtO
	JYa9PBDb5hjAJWa3DHdGPm2ThiHUzxSiUhkTWSySwEqPdVC3BDOxj09xIiIRSvSiOJ/3GpRt1yZ
	e81LSLCXmudnLBnH2Gg3HlrGnAdD2jc1/No7Xy2avq81QDOitlYBwfEBev5qaJh/8j6+4pJluL2
	aFsJ29KnRGA2TYNhuY+3mkzJ/JlVHPrrT5EMuTk3k20VJDboN1g9OqpkdcaNnGnzbq5/ZnJxKex
	GG9L8fTtPwfQN9QAJQj4jdtdivjcGGYxYVbG7QgIipX+T1iCBh12o7dn7HFfESSSeXnO427N8IG
	ANbEa5zCsA77gxWqgJ9O05l7L8szM9Tuvm+TNbGuEupWqnUlWNvQiK7HLZ5p+2wHZF03yRu6G8k
	YWBsl486DkutBpObFqSqDv8xqWA0dbBdxThJleMGwuw6Faw9Ikk7Wj3NQ1o0p0kPXgOwyfQvJWL
	50Tsve
X-Received: by 2002:a05:6000:2307:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4eee310520amr6935090f8f.17.1797771590423;
        Sun, 20 Dec 2026 04:59:50 -0800 (PST)
Received: from fw13.fritz.box ([2001:871:21f:99f0:7b87:f321:ebc0:a36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm6317713f8f.38.2026.12.20.04.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:59:49 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2] platform/x86: uniwill-laptop: Enable more SLIMBOOK Executive features
Date: Sun, 20 Dec 2026 13:59:47 +0100
Message-ID: <20261220125947.711333-1-christophm30@gmail.com>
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
- Fn lock: with the attribute set, F1 to F12 give their media functions
  without Fn and the F-keys with Fn; the state is kept over suspend.
  There is no hotkey for it (Fn+Esc sends a plain Esc and no event), and
  the firmware sets the state at every start from the BIOS setup option
  "Fn Lock for F1 to F12", so a value written through sysfs lasts until
  the next restart or power-off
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

Touchpad toggle (no touchpad toggle gesture), USB-C power priority
(0x07CC has a different layout on this EC: it reports the power source)
and the charging profiles (the BIOS uses the charge limit register) are
not enabled. The machine has no lightbar and no discrete GPU.

Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Enable Fn lock: the attribute works, only the hotkey is missing (Armin)
- Rebase on review-ilpo-next

v1: https://lore.kernel.org/r/20261208023702.3995197-1-christophm30@gmail.com/

 drivers/platform/x86/uniwill/uniwill-acpi.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index a72155ff0f48..6504294358fc 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3164,7 +3164,17 @@ static struct uniwill_device_descriptor x4sp4nal_descriptor __initdata = {
 };
 
 static struct uniwill_device_descriptor slimbook_executive_rpl_descriptor __initdata = {
-	.features = UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
+	.features = UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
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

base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

