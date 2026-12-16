Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400146;
	b=IhFjPb9FPlrxT9AwgqNydi24aZ4bIrox0P8p7UKjFhul+vSSAyhZUnbDcx7wd69pyoaX
	 hoQ5vbVIPiq7E1CGFglVwY/2Tkku0PjLQ+U76WF/Ik/O3RTrQNN3KRqEoj6VuY9hBchBv
	 xIypdUCj1vVRTV39Af7p3B6HcqNGZTSeSIhi1ZVEaHLDO/8DkGUnc+JnnFKWiX3v29ch4
	 0eK3FSJoZ8faoEcXnKyWGUNz0lO3G6mGywYd9gO2oIKzS8EA0PeMp0W2eOBOkLlBu6X1+
	 zTPQkxtwbv3q1YJUPT+8aTQ96Wp3YzuaeK5i6xRulBAdC01tBL8YACc9Fpd/4arT0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
	b=RtRoi/XguFS5v99Nkz0+OhXCh1lVXgDTMie4orx0YGlmTywo81Khd0Ft639lKXXRc0LI
	 xZF6iNke3Cn8jwhwfglCGZVy1jZP8WDoZkvUtUUd1CSpIoqD+St934nRuXSSfaNwo6sau
	 FcYk5KGeKsUZAaCoscP+jvfnN3qVX1uIxoAKWTtDlDc77teWF0DpvSt+VOAYmL9sAFbiA
	 Q96Wr2u6AYdtY5g7D6QYtvQzC2AaCM/9vHqRRQC90ih1CMQcd6zHc8rUa4TyF8DipMjFp
	 oyZ50AiJV09OScG1bKnPZlVOwwo5CuuMfokfg82wQ4oESgdXIMajDQiWTF7Pw0jsMVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gZbC0cfd;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F91606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F91606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gZbC0cfd
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C6A2E3F87F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400143;
	bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=gZbC0cfdx/luSRslbMgr2ofx9fcykUQrjeqJfgY1l+PNmlYj7prN2+yFkr32l+E5N
	 AVEv0MY5KFOffRSg3TcslgittqZLz60Pw4sljrBaE6F1SIrKdHzxElrbrHmaoPUMvu
	 kCiqd3ABIHVwzMi85P8+mzoaEO6RWpVt27Iw/II+BamEl1Anx8ToX94Nqt3bhX7RFx
	 o68eMUfGaeNmgaSYd4+47nFLn9GkB3yLFOAvmWcUGnovJfLDYeqtus/vc+xxlU+p5t
	 TLAQSztibf4fXzX3EpJcZTwB9YUzEOWLqHEUzSpNQZ/PEB+ib+aaTBWjtV5E1OAIY6
	 ZVimi2DL5/Q291QO9k2AIwypVIZeT8eWcN0uuUZjQI+fhQwvgGL6bOM6XVoaB31R0P
	 lZORw1XT32eXEDdq10S5CPeO/+QPeUqUxvt9d2/E1l7gFvjO+4L9zeESRQv/pUcgwT
	 yuizryrHToyw3ZHo04tCUbN44HLS7DE8vjq+xlo+iRDGkDAIF/kEnkNawxSgfRVqPA
	 REDry9pJD+9n7l21zsN1NIqA5O0LBskiWHacsOkOneYWtlTYAwcbpIVG6RTuHezT/B
	 7OT7/cjsJflVk4mckU4dF55QQ/DIeqZ2gO/7To6KoUFjDb2VshAA4LAjkI5AOuymj0
	 g3a8kBg/6iKkwoeV6imQbXfQ=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f52adc9895so1575765ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:49:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400142; x=1798004942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUHQcMsWcghISF7URG8EZuAB4ABYHyUEytjCeQmmKNk=;
        b=qqcP/gYVV9tZ1PUzpLCRXl2M65u8MjNSQ4m3fhnUjU/5YuMF8oIehWxa0EpWhWODlC
         ZEz4fprzq/9BaCwvxCIPQFl5PZgp2waJNMrxdyuIhi7eEIZQMI8SZ+wwCI21cJbNzkJf
         noc+o32Sru5QBMahv+E//PQyqkvwjp9PoI8WMKDKrvOFYI+hLPcXsVLdqO6NPQsg26gX
         vjL/wgAgMGX1gR4k/qjuU+0+oIlj4aYx0gQDYLh41qtN9TP2cqBwBzDa66WUAhuCBHxZ
         yCKLaJ+/UFBdLlDWCHpU7MO+yPPVFgYKe5bXcFhRvK5v4mLJwbP03aVD7cgJfm3j9a2n
         aUjQ==
X-Gm-Message-State: AB4q+uEsdtPd+yEhjPIlYGIe1doxeZv8RSWt03NQT1F3Xu+wo21/A9+h
	GX692SEtyCiaOuwdc6wGowqkQ2wnxKXigobbH5wPYbiPHAxyPnxOpQgwUsmnf4sWEOnnOakmepI
	NzIVN0/Ew0pd+OhY94AwTrSOT0WCZdgkzEOpl5l/AUyhOAjwSABncTfuyLBLIQ97w7KvVMm73k7
	E4HGh5ow==
X-Gm-Gg: AZFdTZdGBm2Ka64pGyuIL8OYVRUeNAz+3vm4DTsxB13csYxYeUB2KzWiaglx/k+zjkJ
	TJyats2a0zf5UtbtHSi780xrMXF3mP7efb3k0/giLyH0DlGflXl7dD9OJJI5INw/C0/A7i8+g6w
	U9knpnfWK9q46LOAFvMSYuXqSnsXJtRxoR78aURP/Y9J3N2jfCdip7+HK0/y715JtRTP3U80gVX
	VCzTwqDsAONYe8Df7aJzAvxX/Hb6d01CeJ5wcQHsz3DlfLES+7v6H+ZJVcVu9/rRZohrOsYdjGb
	JKmPuU5PRyIpKHySUVIxYgmuZ5TbDxdXvn3I5/Syhewlb1gx1Te87Gx0YtUJcidVnrY29SpjQBB
	zN0DU4cpvlc7aM9tOURpn+5HYcWhTsqYW2fIzOU8wfA37DILkHVrhPDUzZBP5sBa2fXM2YyUSRa
	eb2UF6nge16FKwkxuT9RFj8IGzxTrA
X-Received: by 2002:a17:903:3e0a:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f52130abe8mr9027925ad.38.1797400142118;
        Tue, 15 Dec 2026 21:49:02 -0800 (PST)
X-Received: by 2002:a17:903:3e0a:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f52130abe8mr9027855ad.38.1797400141636;
        Tue, 15 Dec 2026 21:49:01 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:49:01 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 3/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 13:47:12 +0800
Message-ID: <20261216054712.178992-4-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216054712.178992-1-chris.chiu@canonical.com>
References: <20261216054712.178992-1-chris.chiu@canonical.com>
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

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. The codec already exports these pins as a gpiochip, but nothing
registers LED class devices for them.

Read the board specific LED configuration from the SDCA function
expansion node (mipi-sdca-function-expansion-subproperties) of the
codec. The DisCo and SDCA tables describe the codec functions but
cannot express this board wiring, so it comes from ACPI _DSD (or DT)
vendor properties:

  realtek,speaker-mute-led-pin    RT712 GPIO number (3 or 4)
  realtek,mic-mute-led-pin        RT712 GPIO number (3 or 4)
  realtek,mute-led-active-low     optional, the LEDs are lit by driving
                                  the GPIO low

Register a "platform::mute" and a "platform::micmute" LED class device
with the audio-mute and audio-micmute default triggers. The ALSA
control LED layer (snd-ctl-led) drives these triggers when a mixer
control with the SPK_LED/MIC_LED access flag changes state; the flag
is set by the SOF topology (led_ctl tokens) or by attaching a control
through the ctl-led sysfs interface.

An LED is only registered when its property is present, so machines
that do not describe these LEDs are not affected. A failure to register
an LED does not fail the codec probe. Both LEDs cannot share a GPIO.

The LEDs claim their GPIO lines from the codec's gpiochip with
gpiochip_request_own_desc() when they are registered, so other consumers
get -EBUSY, and are driven through gpiolib, which also handles the
active-low polarity. The requested brightness is kept by the driver. It
is applied when the codec is initialized, and the pins are configured
again from a work item after the codec was reset, or after a system
resume that could not apply a change. The LED callbacks resume the codec
before taking led_lock and are serialized with the codec initialization
and unattach by that lock. The work is cancelled before the system
suspends. The LED class devices are unregistered from the SoundWire
remove callback before runtime PM is disabled, so the LEDs are turned
off while the codec is still accessible.

Select LEDS_CLASS and SND_CTL_LED when GPIOLIB is enabled so the LED
class and the audio-mute/audio-micmute triggers are available whenever
the LEDs can be used.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v3 -> v4:
 - Claim the GPIOs when the LEDs are registered
 - Resume before taking led_lock; hold led_lock in rt712_sdca_io_init()
   and when clearing hw_init on unattach
 - Drop LED_CORE_SUSPENDRESUME; cancel the work on system suspend and
   restore pending LED changes on resume
 - Only restore the LEDs that need it, schedule the work only if LEDs
   are registered
 - Use dev_name() of the LED instead of cdev.name
 - Make the file-local helpers static

v2 -> v3:
 - Claim the GPIOs with gpiochip_request_own_desc() and use gpiod_*()
 - Non-devm LED registration, unregistered in the SoundWire remove
   callback before runtime PM is disabled; drop hw_init clearing
 - Driver side brightness under led_lock, restored from a work item
 - Parse realtek,mute-led-active-low as an integer if it has a value
 - READ_ONCE()/WRITE_ONCE() for hw_init
 - Select LEDS_CLASS/SND_CTL_LED only if GPIOLIB

v1 -> v2:
 - Check the properties with fwnode_property_present()
 - select LEDS_CLASS and SND_CTL_LED
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |  14 +-
 sound/soc/codecs/rt712-sdca.c     | 317 +++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 348 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51cf7d..a61f8f35d736 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2012,6 +2012,8 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	select LEDS_CLASS if GPIOLIB
+	select SND_CTL_LED if GPIOLIB
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index 9b445e50e9eb..9cfe482e870b 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -166,8 +166,11 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
 {
 	struct rt712_sdca_priv *rt712 = dev_get_drvdata(&slave->dev);
 
-	if (status == SDW_SLAVE_UNATTACHED)
-		rt712->hw_init = false;
+	if (status == SDW_SLAVE_UNATTACHED) {
+		/* Wait for the LED callbacks that are using the codec */
+		scoped_guard(mutex, &rt712->led_lock)
+			WRITE_ONCE(rt712->hw_init, false);
+	}
 
 	if (status == SDW_SLAVE_ATTACHED) {
 		if (rt712->hs_jack) {
@@ -389,6 +392,9 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
+	/* Turn the LEDs off while runtime PM and the codec are still usable */
+	rt712_sdca_leds_remove(rt712);
+
 	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&rt712->calibrate_mutex);
@@ -426,6 +432,8 @@ static int rt712_sdca_dev_system_suspend(struct device *dev)
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
 	int ret1, ret2;
 
+	rt712_sdca_leds_suspend(rt712_sdca);
+
 	if (!rt712_sdca->hw_init)
 		return 0;
 
@@ -494,6 +502,8 @@ static int rt712_sdca_dev_resume(struct device *dev)
 		return ret;
 	}
 
+	rt712_sdca_leds_resume(rt712);
+
 	return 0;
 }
 
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index cc96d554deb4..f7043a9a667c 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -13,10 +13,14 @@
 #include <linux/init.h>
 #include <sound/initval.h>
 #include <sound/jack.h>
+#include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/sdca.h>
@@ -261,6 +265,296 @@ static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	return ret;
 }
 
+#if IS_ENABLED(CONFIG_GPIOLIB) && IS_REACHABLE(CONFIG_LEDS_CLASS)
+/*
+ * Program the LED GPIO. Must be called with led_lock held and with a runtime
+ * PM reference, after checking that the codec is initialized.
+ */
+static int rt712_sdca_led_sync(struct rt712_sdca_led *led)
+{
+	int value = !!led->brightness;
+	int ret;
+
+	/* The pin is only an output once the codec was (re-)initialized and configured */
+	if (led->configured)
+		ret = gpiod_set_value_cansleep(led->desc, value);
+	else
+		ret = gpiod_direction_output(led->desc, value);
+
+	led->configured = !ret;
+
+	return ret;
+}
+
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	struct device *dev = &rt712->slave->dev;
+	int ret = 0, pm = -ENODEV;
+
+	/*
+	 * Resume before taking led_lock, which rt712_sdca_io_init() holds
+	 * while the resume may be waiting for it.
+	 */
+	if (READ_ONCE(rt712->hw_init))
+		pm = pm_runtime_resume_and_get(dev);
+
+	mutex_lock(&rt712->led_lock);
+
+	/* Remembered and applied once the codec is initialized */
+	led->brightness = brightness;
+
+	if (pm < 0 || !READ_ONCE(rt712->hw_init))
+		led->configured = false;
+	else
+		ret = rt712_sdca_led_sync(led);
+
+	mutex_unlock(&rt712->led_lock);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
+	return ret;
+}
+
+/* Restore the LEDs the codec lost, e.g. after a reset or a system resume */
+static void rt712_sdca_led_work(struct work_struct *work)
+{
+	struct rt712_sdca_priv *rt712 = container_of(work, struct rt712_sdca_priv, led_work);
+	struct device *dev = &rt712->slave->dev;
+	struct rt712_sdca_led *leds[] = { &rt712->mute_led, &rt712->micmute_led };
+	int i, ret, pm;
+
+	if (!READ_ONCE(rt712->hw_init))
+		return;
+
+	pm = pm_runtime_resume_and_get(dev);
+
+	mutex_lock(&rt712->led_lock);
+
+	for (i = 0; i < ARRAY_SIZE(leds); i++) {
+		if (!leds[i]->rt712 || leds[i]->configured)
+			continue;
+
+		/* The next initialization or resume restores it if the codec is gone */
+		if (pm < 0 || !READ_ONCE(rt712->hw_init))
+			break;
+
+		ret = rt712_sdca_led_sync(leds[i]);
+		if (ret)
+			dev_err(dev, "Failed to restore %s: %d\n",
+				dev_name(leds[i]->cdev.dev), ret);
+	}
+
+	mutex_unlock(&rt712->led_lock);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+}
+
+static bool rt712_sdca_led_active_low(struct fwnode_handle *fwnode)
+{
+	const char *prop = "realtek,mute-led-active-low";
+	u32 val;
+
+	if (!fwnode_property_present(fwnode, prop))
+		return false;
+
+	/* ACPI _DSD may encode false as integer 0; a valueless DT property means true */
+	if (fwnode_property_read_u32(fwnode, prop, &val))
+		return true;
+
+	return !!val;
+}
+
+static int rt712_sdca_led_register(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led,
+				   struct fwnode_handle *fwnode, const char *prop,
+				   const char *label, const char *trigger, bool active_low)
+{
+	struct rt712_sdca_led *other;
+	struct device *dev = &rt712->slave->dev;
+	struct led_init_data init_data = {
+		.devicename = "platform",
+		.default_label = label,
+	};
+	struct gpio_desc *desc;
+	unsigned int offset;
+	u32 pin;
+	int ret;
+
+	if (!fwnode_property_present(fwnode, prop))
+		return -ENOENT;
+
+	ret = fwnode_property_read_u32(fwnode, prop, &pin);
+	if (ret)
+		return ret;
+
+	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >= rt712->gpio_chip.ngpio)
+		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, pin);
+
+	offset = pin - RT712_GPIO_FIRST_PIN;
+
+	other = led == &rt712->mute_led ? &rt712->micmute_led : &rt712->mute_led;
+	if (other->rt712 && other->offset == offset)
+		return dev_err_probe(dev, -EBUSY, "%s: GPIO %u already used by the other LED\n",
+				     prop, pin);
+
+	/* Claim the line now so that no other consumer can take it */
+	desc = gpiochip_request_own_desc(&rt712->gpio_chip, offset, trigger,
+					 active_low ? GPIO_ACTIVE_LOW : GPIO_ACTIVE_HIGH,
+					 GPIOD_ASIS);
+	if (IS_ERR(desc))
+		return dev_err_probe(dev, PTR_ERR(desc), "%s: failed to request GPIO %u\n",
+				     prop, pin);
+
+	led->desc = desc;
+	led->offset = offset;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+
+	/* The work and the brightness callback only use the LED once led->rt712 is set */
+	scoped_guard(mutex, &rt712->led_lock)
+		led->rt712 = rt712;
+
+	ret = led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret) {
+		scoped_guard(mutex, &rt712->led_lock)
+			led->rt712 = NULL;
+		gpiochip_free_own_desc(desc);
+		led->desc = NULL;
+	}
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+static void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712)
+{
+	struct device *dev = &rt712->slave->dev;
+	bool mute_done = false, micmute_done = false;
+	bool active_low;
+	int ret;
+
+	device_for_each_child_node_scoped(dev, function) {
+		struct fwnode_handle *ext __free(fwnode_handle) =
+			fwnode_get_named_child_node(function,
+						    "mipi-sdca-function-expansion-subproperties");
+		if (!ext)
+			continue;
+
+		active_low = rt712_sdca_led_active_low(ext);
+
+		if (!mute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->mute_led, ext,
+						      "realtek,speaker-mute-led-pin",
+						      ":" LED_FUNCTION_MUTE, "audio-mute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register speaker mute LED: %d\n",
+						ret);
+				mute_done = true;
+			}
+		}
+
+		if (!micmute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
+						      "realtek,mic-mute-led-pin",
+						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register mic mute LED: %d\n",
+						ret);
+				micmute_done = true;
+			}
+		}
+
+		if (mute_done && micmute_done)
+			break;
+	}
+}
+
+static void rt712_sdca_led_remove(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led)
+{
+	struct gpio_desc *desc;
+
+	if (!led->rt712)
+		return;
+
+	/* This turns the LED off while the codec and runtime PM are still usable */
+	led_classdev_unregister(&led->cdev);
+
+	scoped_guard(mutex, &rt712->led_lock) {
+		desc = led->desc;
+		led->desc = NULL;
+		led->rt712 = NULL;
+	}
+
+	gpiochip_free_own_desc(desc);
+}
+
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+	INIT_WORK(&rt712->led_work, rt712_sdca_led_work);
+}
+
+/* The codec was reset: the pins need to be configured again. Called with led_lock held. */
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	bool found = false;
+
+	if (rt712->mute_led.rt712) {
+		rt712->mute_led.configured = false;
+		found = true;
+	}
+	if (rt712->micmute_led.rt712) {
+		rt712->micmute_led.configured = false;
+		found = true;
+	}
+
+	if (found)
+		schedule_work(&rt712->led_work);
+}
+
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712)
+{
+	/* The work runs runtime PM and must not run while the system suspends */
+	cancel_work_sync(&rt712->led_work);
+}
+
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712)
+{
+	/* Restore the LED changes that could not be applied during the system sleep */
+	guard(mutex)(&rt712->led_lock);
+
+	if ((rt712->mute_led.rt712 && !rt712->mute_led.configured) ||
+	    (rt712->micmute_led.rt712 && !rt712->micmute_led.configured))
+		schedule_work(&rt712->led_work);
+}
+
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712)
+{
+	rt712_sdca_led_remove(rt712, &rt712->mute_led);
+	rt712_sdca_led_remove(rt712, &rt712->micmute_led);
+	cancel_work_sync(&rt712->led_work);
+}
+#else
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712) {}
+static void rt712_sdca_leds_register(struct rt712_sdca_priv *rt712) {}
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712) {}
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712) {}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1866,6 +2160,7 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt712_sdca_priv *rt712;
+	bool gpio_ok = false;
 	int ret;
 
 	rt712 = devm_kzalloc_obj(dev, *rt712);
@@ -1886,15 +2181,20 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
+	/* initialize GPIOs and the LEDs wired to them */
+	ret = devm_mutex_init(dev, &rt712->led_lock);
+	if (ret)
+		return ret;
+	rt712_sdca_leds_init(rt712);
+
 	if (IS_ENABLED(CONFIG_GPIOLIB))
-		rt712_sdca_gpio_init(rt712);
+		gpio_ok = !rt712_sdca_gpio_init(rt712);
 
 	/*
 	 * Mark hw_init to false
 	 * HW init will be performed when device reports present
 	 */
-	rt712->hw_init = false;
+	WRITE_ONCE(rt712->hw_init, false);
 	rt712->first_hw_init = false;
 	rt712->fu0f_dapm_mute = true;
 	rt712->fu0f_mixer_l_mute = rt712->fu0f_mixer_r_mute = true;
@@ -1942,6 +2242,10 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	 * fail with -EACCESS because of race conditions between card creation and enumeration
 	 */
 
+	/* Last step: nothing after this can fail and leave the LEDs registered */
+	if (gpio_ok)
+		rt712_sdca_leds_register(rt712);
+
 	dev_dbg(dev, "%s\n", __func__);
 
 	return 0;
@@ -2102,6 +2406,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	if (rt712->hw_init)
 		return 0;
 
+	/* Keep the LED callbacks away from the codec while it is initialized */
+	guard(mutex)(&rt712->led_lock);
+
 	regcache_cache_only(rt712->regmap, false);
 	regcache_cache_only(rt712->mbq_regmap, false);
 	if (rt712->first_hw_init) {
@@ -2162,7 +2469,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		rt712->first_hw_init = true;
 
 	/* Mark Slave initialization complete */
-	rt712->hw_init = true;
+	WRITE_ONCE(rt712->hw_init, true);
+
+	rt712_sdca_leds_apply(rt712);
 
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..5969805c0d78 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,19 @@
 #include <sound/soc.h>
 #include <linux/workqueue.h>
 #include <linux/gpio/driver.h>
+#include <linux/leds.h>
+
+struct rt712_sdca_priv;
+
+struct rt712_sdca_led {
+	struct led_classdev cdev;
+	struct rt712_sdca_priv *rt712;
+	struct gpio_desc *desc;
+	enum led_brightness brightness;
+	unsigned int offset;
+	bool active_low;
+	bool configured;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +61,10 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
+	struct mutex led_lock; /* LED GPIO access vs codec (re-)init */
+	struct work_struct led_work;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +134,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
@@ -279,6 +297,9 @@ enum {
 
 
 int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave);
+void rt712_sdca_leds_suspend(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_resume(struct rt712_sdca_priv *rt712);
+void rt712_sdca_leds_remove(struct rt712_sdca_priv *rt712);
 int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave);
 
-- 
2.43.0

