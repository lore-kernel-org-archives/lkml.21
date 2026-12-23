Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067998;
	b=kXCRJPnueUwLnkFzWA3S3JamyJOFRPMSW7ffgWZjyfmNVfUeXXCbD9KBgIOapHp74uAb
	 a0tHBcITZxbP7I35gEhGGDUpideVqKcusZ6Udb+gQCww7k85UnavBt/SLI4opKlobibpj
	 9t8I0sRqqOJ9W12cULfxJsGvJqp9UFBf130lfic1QXUyFG2USN+oz+QVrQt3WbA0GU/e5
	 DdIhM8HJ3DlYvma+VPaUw9fLCdCuL0+tqEPIXVTX6PJ5CEtv1hEcUUjxWaLpBvrPE+xrt
	 ss63i0e/E664+S7zgQHAbN0H3yUew8M2kOiIeSQeH9KjL/3d6GJMiPiedpy8aX7nmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
	b=ighWT3n6yluQzD3ZMST2sgrIEH1voJHYzkcjB8Qee7QwL/hATHTW6ot/jN9EJDPh6qgm
	 lih7Vp9lpKNUfNoYyDEzRE6ng7ponB+mgspubCZ43IFA53IO52T6fIfPhdn/Y3PqPTQBV
	 kjKM92l6EVlJ42rnte2msWF8ldvOp9UfpxJrIk+TV01qUxBxAeBB7QVPUnnDBZDHaEmhL
	 reH6SaXHdRPBL6anHRUFZBK1TdOGa2+Ld1uYwZ9zMT5+zcEacHPXpyRFHK8qcpxRHezry
	 K/QMCIQKwbognibtCuPBQtWXXgMjyDJwqsxFv9FIi+XTJ42Z+yj5Ct+atqBRFmGXRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfq4bBjW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4964606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4964606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfq4bBjW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18813175e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067995; x=1798672795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
        b=xfq4bBjWERXt34PARVBNeUZFquLfTpjRhAIytyS0rUvVwK9/6Y6lIEB6P58Idc3J4x
         nX0SuCI5dqJBAkfxv9X4B3ckaX2ybm/+OG8NNcox7nb9RyRCOXzDeJzX4ICeWcklUBqe
         L03KJgtR8Frn0wMr+qi0ta7seuiyTKPpZdHkCdPGtMFw6tdKFKJsgZsh5fxU685C+OCM
         jDCd53O2P4TaFqm4iQiYBWIkgtlvsxBN/E5UJ0AT3gAjvHmwl792x8qV+kmroGPc9N9v
         EFYgvEVJhBBE/djtGW1f5kP6ikvfps/ohdsJkeCujh26Cvfsx/p4u1KCy64DeWGmjf3c
         OLKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067995; x=1798672795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
        b=O8mJTFkEVhh5oroef3/n3u1F1ZWke+jHyaVYFWmbEvyvEP3LtetGYisJ/Y/VbbPVR8
         RqWxFqvk1IcCsW4BmvqmsKmZC9ReW0605qIo63Pg7P3S5cQa7w3t7m05S5o0dvUW+nGg
         aQkfKorZkQSwastSKzt4ZpHGTFWzPd7VkkV/tHSny+rJAdB3KlS+Lzksz+XK6SjMT/o6
         OkZdws447Ve54W/nSKfQqhvfpH0ifkTiwt/pby2beHK3FPyJnJJVy04WAWwBaFZo8i6F
         aqQsJB7VfzALWzbRI/GvutWvW149CMvUoufbkEbIlMEFXIgVNNbjVDE9H3Ns/uwJJJMf
         iK2Q==
X-Forwarded-Encrypted: i=1; AL+hErHx9L0p26uL6MM9oW6EGHuTcGl4vepvsxTD3orf/GrCUvDLZL4NNe9XlW8tWCz1Z1ULuKtm3pmzqHW9Tkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEizFiJocC+PDKgMnfLyTwHb9nwqczCOyLUw9zyhspvYyFj625Y
	JSOCDGIA01oK9Kf0lxpSh56M40kiNo3BlvbXDLSdmYjBpn9jmekHzIdW
X-Gm-Gg: AZFdTZeJx5HQIvh4CpH5MYorpyWhanUMdmN97MKzuqktbzdYN/jLl9yF+2lypppZdYf
	8VNc6oDm9A3GurDEQER78H3O0GHpNSPAPdt12nt9x3Gx9R3JRfyyA2VcACFj4vL98ufR+L+os+t
	Edj4cSdNDpiZC0Q36VxRrpJaLasVh+af72rAF9P8zHfSD8AqyROPzwvJjcQ7JQTkT3EH3BMdubG
	QABC+PgEEwLw11PzRdQveXZOWmape0hYdc+Fvhs0NjxuYBMQVUPa7PogjUFs7ZkNmoa5+9aDyuH
	tY57cv3p4nHXVP3mmSk/ieZRx9foNeYeTiZvizYH7n4d0PbZhss+ojt89A9BNdr+CAWn6N62Ksr
	u2fAaJQcB7QlM+tX+tGk2Ky+pe1xgxKvuUvl36d2O1SSuC6V0Yf6tEvcyYBdtHrEYCIZ18AMd3q
	zKAbir0CnftvhParKyrdSxNB0LLOovhBAUsL8St5PqttY/ywJVGo6WmMd+zvYHYMAdQ30DUyfI9
	bdxFuOrnEBCDYtiB9xNqgu00DLrC9lThuArPWfc4iKfGhGYPBZXLUoZECy0m8Wumq5bIVZejovB
	R6Qyy0mV62M7C7ilbKdKNmO1jmUFeD/09U0M/ZZ74Feb6DSmmp3slXN6td/e0hXE4P+dwceaFYP
	0nZLXRBtIS9Z57JvNPMFYAqMiuoisl4sUX1w=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr122440545e9.1.1798067995120;
        Wed, 23 Dec 2026 15:19:55 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:54 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] platform/x86: x86-android-tablets: Describe Yoga Book haptics
Date: Thu, 24 Dec 2026 00:19:43 +0100
Message-ID: <20261223231945.1332841-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
References: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

ACPI enumerates the Yoga Book YB1-X91F/L haptic controllers as
DRV2604:00 and DRV2604:01, but omits the properties used by drv260x to
identify their mode, waveform library and enable GPIO.

Register board software nodes and attach them to the existing I2C
devices. Describe the enable signals using their Cherryview GPIO
providers and pins from the firmware resource tables, keeping this
board-specific mapping out of the generic input driver. Hold device
references until removal, reprobe after adding properties to cover an
earlier built-in probe, and detach the nodes in reverse order.


OpenAI Codex assisted with the original patch.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e451880..99b03d7 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -107,6 +107,41 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
 	.properties = lenovo_yb1_x90_hideep_ts_props,
 };
 
+static const struct property_entry lenovo_yb1_x91_drv2604_0_props[] = {
+	PROPERTY_ENTRY_U32("mode", 0), /* DRV260X_LRA_MODE */
+	PROPERTY_ENTRY_U32("library-sel", 0), /* DRV260X_LIB_EMPTY */
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79,
+			    GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct property_entry lenovo_yb1_x91_drv2604_1_props[] = {
+	PROPERTY_ENTRY_U32("mode", 0), /* DRV260X_LRA_MODE */
+	PROPERTY_ENTRY_U32("library-sel", 0), /* DRV260X_LIB_EMPTY */
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47,
+			    GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_x91_drv2604_0_node = {
+	.properties = lenovo_yb1_x91_drv2604_0_props,
+};
+
+static const struct software_node lenovo_yb1_x91_drv2604_1_node = {
+	.properties = lenovo_yb1_x91_drv2604_1_props,
+};
+
+static const struct software_node *lenovo_yb1_x91_swnodes[] = {
+	&lenovo_yb1_x91_drv2604_0_node,
+	&lenovo_yb1_x91_drv2604_1_node,
+	NULL
+};
+
+static const struct software_node * const lenovo_yb1_x91_drv2604_nodes[] = {
+	&lenovo_yb1_x91_drv2604_0_node,
+	&lenovo_yb1_x91_drv2604_1_node,
+};
+
 static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -276,9 +311,72 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 	},
 };
 
+#define YB1_X91_DRV2604_0_DEVICE "i2c-DRV2604:00"
+#define YB1_X91_DRV2604_1_DEVICE "i2c-DRV2604:01"
+
+static struct device *lenovo_yb1_x91_drv2604_devs[2];
+
+static void lenovo_yb1_x91_add_haptics_props(struct device *dev, int index,
+					     const char *name)
+{
+	struct device *haptics_dev;
+	int ret;
+
+	haptics_dev = bus_find_device_by_name(&i2c_bus_type, NULL, name);
+	if (!haptics_dev) {
+		dev_warn(dev, "cannot find %s, haptics will be unavailable\n", name);
+		return;
+	}
+
+	ret = device_add_software_node(haptics_dev,
+				       lenovo_yb1_x91_drv2604_nodes[index]);
+	if (ret) {
+		put_device(haptics_dev);
+		dev_warn(dev, "failed to add properties to %s: %d\n", name, ret);
+		return;
+	}
+
+	/* Apply the properties if a built-in driver already attempted to probe. */
+	ret = device_reprobe(haptics_dev);
+	if (ret)
+		dev_warn(dev, "failed to reprobe %s: %d\n", name, ret);
+
+	lenovo_yb1_x91_drv2604_devs[index] = haptics_dev;
+}
+
+static void lenovo_yb1_x91_remove_haptics_props(int index)
+{
+	struct device *haptics_dev = lenovo_yb1_x91_drv2604_devs[index];
+
+	if (!haptics_dev)
+		return;
+
+	device_remove_software_node(haptics_dev);
+	put_device(haptics_dev);
+	lenovo_yb1_x91_drv2604_devs[index] = NULL;
+}
+
+static int __init lenovo_yb1_x91_init(struct device *dev)
+{
+	lenovo_yb1_x91_add_haptics_props(dev, 0, YB1_X91_DRV2604_0_DEVICE);
+	lenovo_yb1_x91_add_haptics_props(dev, 1, YB1_X91_DRV2604_1_DEVICE);
+
+	return 0;
+}
+
+static void lenovo_yb1_x91_exit(void)
+{
+	lenovo_yb1_x91_remove_haptics_props(1);
+	lenovo_yb1_x91_remove_haptics_props(0);
+}
+
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
+	.swnode_group = lenovo_yb1_x91_swnodes,
+	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW,
+	.init = lenovo_yb1_x91_init,
+	.exit = lenovo_yb1_x91_exit,
 };
 
 /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
