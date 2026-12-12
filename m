Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042006;
	b=4e2xLtEa8pC0B7H6bqB35zXrR/kUZG09HqSgZ0Uj+hJGTYvvQy7ehk8BINAJeb22cfhv
	 akGnk2LXRA2VnwLWZIQYCV8VFHV56ZcvMXqk3x3uih2bOiLCiCViWfktvzYLOQE2bfQHK
	 YFhZyp1N+w8GS0lLeZYTuqZzyCk9RNZyHqbOxzrwMXdkUhrDcKpTZY6mrMDDPXJN9a6Xm
	 hAo29QYgofTc+zsRTxGHrk9jqXsMtgVad5hHo/bqUKSqG7jEUEgMQrF/WuJvtoG0n61xL
	 SHmRBE+wyYtjRHAhEUUgFZ6mgGq5VbH846Qbn0jxc/sOtps2/oq/zqzeiiELxfHZ4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
	b=1flTyqmfCPQgA/FhLcaNnyrN+LVwYOJ5sB7DnxuLUU2qBFMhEUuShoh8/NaEPWSWskW6
	 2YJ/FC2VuKKTncw4T4IcCAjsXoE8RVVq2x5ilDx3BJmydb3hu8tJoIiffSqq+nIuVVW5E
	 yinxGxQ2/zDNk+SHAq1TL0WKod/RSd8JWRuDglQ1iRYMknr0dWz2Ni/35wJwzIc3efajU
	 UXOmCPA0/KisHOv5Eev3MyIUh79rqzcey3v+xZK/kWpyrytCwty2RqSB7TzwUfzl5i0YO
	 caXhEKQ3NjmNj/we539lU85WBgGV84ttMmdOCu1fbrxDTHNvRufDgpsBkbO8Gf4/l6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkTAFF9h;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2F6606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkTAFF9h
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so6572575e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042004; x=1797646804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
        b=JkTAFF9hrY6ioS5OpZTAf0xxEWFyBcuzmsmhdkWNmHBi8Ok0MGuI70Cf59X80lZq3I
         wxB9DnCLknReyhmmZf5GEcicWFYVlkz4Ly2tWj9GjWRKlhsAT8Wawqt7vIvkJH3R8t9c
         FFgdX/CdfctJRf5vhVyFGjQIZh/0fbYiZ0vK9jap8chixAF4kuc8q2qrOeNBJAgJJCAq
         HbemveRIRmhX+8C5lgJqZdYUOU/gcXde0greFHAPugk2QmQfqLy0epF0o9GGo7HG22d/
         k7WH9JAY1FrwuDze8Pcqu5tcSDWqa0iovSaiOCF2B96/wFxTKzi4VkXY4WyIYtddQtbX
         tzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042004; x=1797646804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
        b=OZjBV2tSva6gmWRAfkhbdDnSRD4P5q5ibX2dP9ikJkEzH1g/xghE5wbYlAey4qPtF2
         Xn1JpskAh3SoAeHbGcyjuWWfwC0yMvhwCbtnh2BP6cbNXQ5j2BVUdy051gGai4iXY0+E
         GFiBfL6szX0utiKnVvfhABJZF9g7y0J2hHDDFlaHhnK3jfnEbRk6MEmtWu/b5YB8/Kyc
         iwMU9uUHHximZo1i5PLNQEHrYoj+OtBrfuEreGLcppbludNUpsZGyZ27+d/GRppazzWE
         hkU6k50aL8CBtwWkoCIYwznpAWA8a9LlKwfQQwBa/omDTZuiIBDkuJC6pairtUeuMvKW
         9pTQ==
X-Forwarded-Encrypted: i=1; AL+hErGvcT74mFMTNxSli4cBBRAZRTvyKGVTn9cVgobBwMcq5eKNujljNVH2yDkmsP0cFTOMC90Ii1TpLwqzOB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oY/oX3tWdvhB0KjjGnjvroHv2bqjqzPSszsVqliZgqjBnGoUq
	aejQLuN84ezcmRhHfa5NkzGwR0HJMx7sGfRMmqI6rGvSJ4YeyR4CbQhq
X-Gm-Gg: AZFdTZdURDbeio0RGH/8bzaULYDhckuLwcYsjgXjLrHTMc/+/faggeIg5HFz8Fb6YkX
	bg0eEp/d+nAwTGf9N+zHlR/SnP1JoXmOB6PRIP3MHlrq5gqVgptcWBnm6wOnaUhgPKEWtU9zArN
	6dARGhzu0rYmIegCj+Zt8aBoMPZI+1VHZbStm9n7/dJsPOR5z2g0iIRFNlJMSeVnPe7+jbZkery
	YqdLCaToX1Zjlic2Nu+e1bxtUTvRBz7F+Xz4N8QWhhnqRUeIuMA3WnZlN9nJLw3xirUV+x6OHAr
	GGVEac/UGggvMgopahQKREThYjb6w/QRKLKJjPBBI2CMi/v0mlwdDIOpgiNjblYBVMmFUZLAQn0
	93Oc14aZXm2EFAmhQKpZHB4Opx7n3GZHPoo4iL0/WY2BL/bEeEWqYlxuXwDAJzzjlpZNmeZVV2J
	edRqp3VfAkLFoXTGfWX0K6i/bCkuRGXz2CD+Vr/YMDHE7xZu8p71LEg4SU+voP4FQYr7F5sRKj6
	Nk6k8+2vKdmRPErwRVWOHNq+IDq8F5CuUFFf+iJzSAe5MLtSGY6sW5cAD5kqEOhxZQAwEQDinjE
	+BZuv/gkQFBj8/DjACjnjvjNQ9T711mj9fWkOG11XHPjiqunXw==
X-Received: by 2002:a05:600c:5307:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bc34d695a7mr2937735e9.33.1797042004255;
        Fri, 11 Dec 2026 18:20:04 -0800 (PST)
Received: from asusbook.tailf73661.ts.net ([103.167.163.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm9856657f8f.49.2026.12.11.18.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:20:03 -0800 (PST)
From: Abdullah Aamir <abu378072@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abdullah Aamir <abu378072@gmail.com>
Subject: [RFC PATCH] platform/x86: asus-wmi: Support 256-level EC PWM kbd backlight on P5440FA
Date: Sat, 12 Dec 2026 07:19:50 +0500
Message-ID: <20261212021950.54526-1-abu378072@gmail.com>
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

On the ASUS ExpertBook P5440FA (BIOS P5440FA.317), the WMI keyboard
backlight method (0x00050021 -> \_SB.PCI0.LPCB.EC0.SLKB) indexes a
4-byte lookup table (PWKB = {0x00, 0x55, 0xAA, 0xFF}) before writing
the resulting 8-bit duty cycle to the Embedded Controller:

    Method (SLKB, 1, NotSerialized) {
        KBLV = (Arg0 & 0x7F)
        If ((Arg0 & 0x80)) { Local0 = DerefOf (PWKB [KBLV]) }
        Else { Local0 = Zero }
        ST9E (0x1F, 0xFF, Local0)
        Return (One)
    }

The EC also exposes \_SB.PCI0.LPCB.EC0.ST8E(0x1F, 0x00) (used by _Q80
on lid close/open) to read back the exact 0..255 PWM duty cycle.

Because PWKB[1] is already 0x55 (33% duty cycle), the dimmest WMI
level is overly bright in dark environments and userspace cannot use
the full 8-bit PWM range supported by the hardware.

Add a kbd_led_ec_pwm quirk flag in struct quirk_entry and enable it
for the ASUS ExpertBook P5440FA in asus-nb-wmi. When standard WMI
keyboard backlight presence is detected and both ST9E/ST8E methods
resolve and read cleanly:
- Expose max_brightness = 255 on asus::kbd_backlight.
- Read/write EC PWM directly via ST8E/ST9E serialized under
  asus_wmi_eval_lock.
- Clamp brightness writes to asus->kbd_led.max_brightness instead of
  the fixed 3-level ASUS_EV_MAX_BRIGHTNESS.
- Step Fn+F3 / Fn+F4 along a 16-level perceptual curve (gamma ~1.8):
  because asus-wmi handles keyboard brightness hotkeys in-kernel
  rather than emitting KEY_KBDILLUM* events, stepping by +/-1 over
  0..255 would require 255 presses to span the range.

Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): verified sysfs
0..255 read/write, Fn+F3/Fn+F4 hotkey stepping, and
brightness_hw_changed notifications (backported to the running 7.3
kernel; compile-tested against pdx86/for-next).

Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
---
 drivers/platform/asus/asus-nb-wmi.c |  15 +++
 drivers/platform/asus/asus-wmi.c    | 165 ++++++++++++++++++++++++++--
 drivers/platform/asus/asus-wmi.h    |   1 +
 3 files changed, 171 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index ef8d6bca5..cfc731cd6 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -103,6 +103,12 @@ static struct quirk_entry quirk_asus_b9406caa = {
 	.kbd_led_no_readback = true,
 };
 
+/* P5440FA: EC supports 256-level keyboard backlight PWM via ST9E/ST8E */
+static struct quirk_entry quirk_asus_p5440fa = {
+	.wmi_backlight_set_devstate = true,
+	.kbd_led_ec_pwm = true,
+};
+
 static struct quirk_entry quirk_asus_q500a = {
 	.filter_i8042_e1_extended_codes = true,
 	.wmi_backlight_set_devstate = true,
@@ -195,6 +201,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_b9406caa,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ExpertBook P5440FA",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_BOARD_NAME, "P5440FA"),
+		},
+		.driver_data = &quirk_asus_p5440fa,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "ASUSTeK COMPUTER INC. Q500A",
diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..f3c386de5 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -150,6 +150,12 @@ module_param(fnlock_default, bool, 0444);
 #define ASUS_USB0_PWR_EC0_CSEE_OFF	0xB7
 #define ASUS_USB0_PWR_EC0_CSEE_ON	0xB8
 
+#define ASUS_KBD_PWM_MAX_BRIGHTNESS	255
+#define ASUS_EC_METHOD_SET_PWM		"\\_SB.PCI0.LPCB.EC0.ST9E"
+#define ASUS_EC_METHOD_GET_PWM		"\\_SB.PCI0.LPCB.EC0.ST8E"
+#define ASUS_EC_REG_KBD_PWM		0x1F
+#define ASUS_EC_KBD_PWM_MASK		0xFF
+
 static const char * const ashs_ids[] = { "ATK4001", "ATK4002", NULL };
 
 static int throttle_thermal_policy_write(struct asus_wmi *);
@@ -259,7 +265,10 @@ struct asus_wmi {
 	int kbd_led_wk;
 	bool kbd_led_notify;
 	bool kbd_led_avail;
+	bool kbd_led_pwm;
 	bool kbd_led_registered;
+	acpi_handle kbd_pwm_set_handle;
+	acpi_handle kbd_pwm_get_handle;
 	struct led_classdev lightbar_led;
 	int lightbar_led_wk;
 	struct led_classdev micmute_led;
@@ -1894,19 +1903,141 @@ static enum led_brightness tpd_led_get(struct led_classdev *led_cdev)
 	return read_tpd_led_state(asus);
 }
 
+/* Perceptual 16-step curve (gamma ~1.8) for EC PWM hotkey stepping */
+static const u8 asus_kbd_pwm_steps[] = {
+	0, 6, 10, 16, 25, 36, 49, 63, 76, 94, 113, 134, 156, 179, 204, 229, 255
+};
+
+static void asus_kbd_pwm_set(struct asus_wmi *asus, int value)
+{
+	u8 pwm = clamp_val(value, 0, ASUS_KBD_PWM_MAX_BRIGHTNESS);
+	union acpi_object args[3] = {
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_REG_KBD_PWM } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_KBD_PWM_MASK } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = pwm } },
+	};
+	struct acpi_object_list arg_list = {
+		.count = ARRAY_SIZE(args),
+		.pointer = args,
+	};
+	acpi_status status;
+
+	guard(mutex)(&asus_wmi_eval_lock);
+	status = acpi_evaluate_object(asus->kbd_pwm_set_handle, NULL,
+				      &arg_list, NULL);
+	if (ACPI_FAILURE(status))
+		dev_dbg(&asus->platform_device->dev,
+			"Failed to set keyboard backlight PWM: %#x\n", status);
+}
+
+static int asus_kbd_pwm_get(struct asus_wmi *asus, int *level)
+{
+	union acpi_object args[2] = {
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_REG_KBD_PWM } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = 0x00 } },
+	};
+	struct acpi_object_list arg_list = {
+		.count = ARRAY_SIZE(args),
+		.pointer = args,
+	};
+	unsigned long long res;
+	acpi_status status;
+
+	scoped_guard(mutex, &asus_wmi_eval_lock)
+		status = acpi_evaluate_integer(asus->kbd_pwm_get_handle, NULL,
+					       &arg_list, &res);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	if (level)
+		*level = min_t(unsigned long long, res,
+			       ASUS_KBD_PWM_MAX_BRIGHTNESS);
+	return 0;
+}
+
+static int asus_kbd_pwm_step_up(int current_val)
+{
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(asus_kbd_pwm_steps); i++) {
+		if (asus_kbd_pwm_steps[i] > current_val)
+			return asus_kbd_pwm_steps[i];
+	}
+	return ASUS_KBD_PWM_MAX_BRIGHTNESS;
+}
+
+static int asus_kbd_pwm_step_down(int current_val)
+{
+	int i;
+
+	for (i = ARRAY_SIZE(asus_kbd_pwm_steps) - 1; i >= 0; i--) {
+		if (asus_kbd_pwm_steps[i] < current_val)
+			return asus_kbd_pwm_steps[i];
+	}
+	return 0;
+}
+
+static void asus_kbd_pwm_init(struct asus_wmi *asus, int *led_val)
+{
+	acpi_handle set_handle, get_handle;
+	int val;
+
+	if (!asus->kbd_led_avail || !asus->driver->quirks->kbd_led_ec_pwm)
+		return;
+
+	if (!acpi_has_method(NULL, ASUS_EC_METHOD_SET_PWM) ||
+	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_SET_PWM,
+					 &set_handle)) ||
+	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_GET_PWM,
+					 &get_handle)))
+		return;
+
+	asus->kbd_pwm_set_handle = set_handle;
+	asus->kbd_pwm_get_handle = get_handle;
+	if (asus_kbd_pwm_get(asus, &val)) {
+		asus->kbd_pwm_set_handle = NULL;
+		asus->kbd_pwm_get_handle = NULL;
+		return;
+	}
+
+	asus->kbd_led_pwm = true;
+	asus->kbd_led.max_brightness = ASUS_KBD_PWM_MAX_BRIGHTNESS;
+	*led_val = val;
+	dev_dbg(&asus->platform_device->dev,
+		"Using 256-level EC PWM keyboard backlight control\n");
+}
+
 static void kbd_led_update(struct asus_wmi *asus)
 {
-	int ctrl_param = 0;
+	int value;
 
 	scoped_guard(spinlock_irqsave, &asus_ref.lock)
-		ctrl_param = 0x80 | (asus->kbd_led_wk & 0x7F);
-	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT, ctrl_param, NULL);
+		value = asus->kbd_led_wk;
+
+	if (asus->kbd_led_pwm) {
+		asus_kbd_pwm_set(asus, value);
+		return;
+	}
+
+	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT,
+			      0x80 | (value & 0x7F), NULL);
 }
 
 static int kbd_led_read(struct asus_wmi *asus, int *level, int *env)
 {
 	int retval;
 
+	if (asus->kbd_led_pwm) {
+		if (env)
+			*env = 0;
+		return asus_kbd_pwm_get(asus, level);
+	}
+
 	/*
 	 * bits 0-2: level
 	 * bit 7: light on/off
@@ -1938,7 +2069,8 @@ static void do_kbd_led_set(struct led_classdev *led_cdev, int value)
 	asus = container_of(led_cdev, struct asus_wmi, kbd_led);
 
 	scoped_guard(spinlock_irqsave, &asus_ref.lock)
-		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
+		asus->kbd_led_wk = clamp_val(value, 0,
+					     asus->kbd_led.max_brightness);
 
 	if (asus->kbd_led_avail)
 		kbd_led_update(asus);
@@ -1962,7 +2094,8 @@ static int kbd_led_set(struct led_classdev *led_cdev, enum led_brightness value)
 static void kbd_led_set_by_kbd(struct asus_wmi *asus, int value)
 {
 	scoped_guard(spinlock_irqsave, &asus_ref.lock) {
-		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
+		asus->kbd_led_wk = clamp_val(value, 0,
+					     asus->kbd_led.max_brightness);
 		asus->kbd_led_notify = true;
 	}
 	queue_work(asus->led_workqueue, &asus->kbd_led_work);
@@ -2188,6 +2321,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
 	asus->kbd_led.max_brightness = ASUS_EV_MAX_BRIGHTNESS;
 	asus->kbd_led_avail = !asus->driver->quirks->kbd_led_no_wmi &&
 			      !kbd_led_read(asus, &led_val, NULL);
+	asus_kbd_pwm_init(asus, &led_val);
 	INIT_WORK(&asus->kbd_led_work, kbd_led_update_all);
 
 	if (asus->kbd_led_avail) {
@@ -4737,18 +4871,29 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
 		led_value = asus->kbd_led_wk;
 
 	if (code == NOTIFY_KBD_BRTUP) {
-		kbd_led_set_by_kbd(asus, led_value + 1);
+		int next = asus->kbd_led_pwm ?
+			   asus_kbd_pwm_step_up(led_value) : led_value + 1;
+
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTDWN) {
-		kbd_led_set_by_kbd(asus, led_value - 1);
+		int next = asus->kbd_led_pwm ?
+			   asus_kbd_pwm_step_down(led_value) : led_value - 1;
+
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTTOGGLE) {
-		if (led_value >= ASUS_EV_MAX_BRIGHTNESS)
-			kbd_led_set_by_kbd(asus, 0);
+		int next;
+
+		if (led_value >= (int)asus->kbd_led.max_brightness)
+			next = 0;
+		else if (asus->kbd_led_pwm)
+			next = asus_kbd_pwm_step_up(led_value);
 		else
-			kbd_led_set_by_kbd(asus, led_value + 1);
+			next = led_value + 1;
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 
diff --git a/drivers/platform/asus/asus-wmi.h b/drivers/platform/asus/asus-wmi.h
index 14f2c6c8b..ea84733dc 100644
--- a/drivers/platform/asus/asus-wmi.h
+++ b/drivers/platform/asus/asus-wmi.h
@@ -42,6 +42,7 @@ struct quirk_entry {
 	bool wmi_ignore_fan;
 	bool filter_i8042_e1_extended_codes;
 	bool kbd_led_no_wmi;
+	bool kbd_led_ec_pwm;
 	int key_wlan_event;
 	enum asus_wmi_tablet_switch_mode tablet_switch_mode;
 	int wapf;
-- 
2.55.0

