Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702031;
	b=u/t7fZuzOG0Dc7gA4Hal5j4wwctpoykKon3kRVql+bX+rz5pCEin3k8I7qNzgwhboj5W
	 7HrH+xmlx8yOqCODqbxp7zuO8P4zAwgVQXwV+/p/AQqoHAPJycgpETPLmMUJHzEgaaHeG
	 rIJxztI/x7PwwY11YxoKrFueMEjkhFN6OvgirI9GceuxGWsvfTVlscb2o6VzEE7MfSg4a
	 LvKHWvcuEpdCLj/JOUG/ZUe6qCFm0f58YgIFp0lYdOYiJ9Phtjqm1+Fr9FcNVvkQ+jLxT
	 N79NFjF5k3VVMUGd3V/qaTqE8ExDJ0Z7kp4Rap3ZQkJWNm9aVZ/StKImUvSNhzbuZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DPNcvVWss9YebWS8gtbEXFmuEBgJ9UTdwm74U0e5Svk=;
	b=gIgn7MlF/DsaTKLxbkKhM5393Qu7JJhFTbXYeF7yIdRITSCcDCp67Dpv0pp/Lg+D1pfv
	 CEDpLjW14DjWmXkjvF0MIelrFu0m/lWjZCj+BSGphO1mtMKhvt8/T1VHg5J+q0npl2BTS
	 QF/Su8r/sA1U7LXabUssAofCi4CcMVh2lebqBP7PIi6Vx6O48nP5p3BDNzdJcinvkVRRI
	 ygj+d1M+VWcRch3DLuwaj22PzJXcN+Irh+1BtAJ41NzVjXlrr5WYtrzYSneBBFCwN+N0P
	 mAut7xLIN57arNKpEeWCXlDC9005rIH9iStKwkxWF9MXua1BbfQ8aJosG91kC979YLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjyd8CfE;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C49D606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C49D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjyd8CfE
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1776460f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702029; x=1798306829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPNcvVWss9YebWS8gtbEXFmuEBgJ9UTdwm74U0e5Svk=;
        b=Zjyd8CfEqLPSagmdg5y0oUkt5gLF/rX+wkX4CN52PaZ3HcbcJBom5RVPeSv8oec3e6
         gC2Sk6KpDmeiE2Sy2zM7oqZ84K3DRpYOaS4iB16vrV+qRGeCu020qGglykeA9MqSLN/7
         nt3s1Q63VzdMGfE1SI24g0r5YzEFpAOUyPGalpAISTnCvk/4JBj/YJLfNoPm8PCLnvrd
         MHqRkXYZvy1GGMRuV8NRhiUogJ/rtqJh0ozyCAVI75fA9jM5DxD5fUaL9cdlhZyx6iZp
         G3QbP+w+xmHF0aqLGvjMwvKBG38S46Tuv6mHC5w7BqKKEGIs8yTPlFrVq72o8fYVY4dE
         h0fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702029; x=1798306829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DPNcvVWss9YebWS8gtbEXFmuEBgJ9UTdwm74U0e5Svk=;
        b=x4tzHJRrInRnhxFup0OPalE/KUfbnZlHw8452LHk/4C71/8Y87hwbqguH6f+CRjC82
         3xIIe75ToELSyjBFsM/XKCmfZVz8StvaMMJOnQEe9lQhuJuQo76UFvP7XWPAT/SaaGLo
         N5H6Ln9NpFm7nG5GhtGlE0hkZLJIvea4ZyaQIjrWpE4jgDtJ/cwRL83mZlkb276rsIM0
         COHAkL8ywi/MPn1YKn9odgUc0RGpv0hs5OHWMSrFkX2GpfBPSxGTwinW61mkpbSZ+hsC
         RXIENf8BS8C0lTxSyjdmmqt/03Ep89UBICWuPfNLaUAZqdEYXOSk5PS5kpsc/dhljrmm
         qhZg==
X-Forwarded-Encrypted: i=1; AL+hErF4DYn1TEUMRUnIDxmM8e90ZRb8ivTSK9Z0aQ0mQxqvXhKCV3PxyAb1QlIBDPFIZSWWYtx1NNKC9Jyoud8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaIvsuOSdO4NF/ZmLcqoXKMZRzLo9zNFuMHJNWEWOnMwiW2beK
	m82XlsdGMeP1f6K5lGn2OhQilBSbaRTSOnax8ToAIL/rjPz7kb0n3W9e
X-Gm-Gg: AZFdTZe+AvEJZZUlNU7ywSFuNVAmIB/wdPUvq8IV+qUHP7uuryB/3tPX/AQJUSnRLDP
	6ulkfmpYzeg2BAg4oc13ICXUjIAAB6C5bqI/Sbr8JAUH0HZvIOvvd4lX27NO/LR1T/xxUwMsr/8
	IIErr2Q+Bd+7kOhLSKz8QZn6hr8tmIVb/b2+P0kMtFjePFQm0uhTMFBeiwCDYAnisdOcSuho/V0
	If9SJid8QGLnXkuJ9d9I5lCcX21yh5EM2E/ILnokbUmufzfAx3KK0X3Br8nigEpH2xW/Lpg9Rhb
	y/egKUX5UrMq4WMl6FLkCbbKH+NpGO6OzMzMnMNTZLi2eHBytT+noAxHX4JS+whm0nnP3dGUtsa
	tVkeZXDlwZlObdUIXc0gEVTDKLoSEelbUpAZVpkZRdA1ggAURRgnP96y2URaZDHZpUEO7dQ7AXk
	Vq0KlmtWmooevaZAS1sAvpNDo6UzSBVREco/Tw0FhXFS5KQ5hnw45feZjoyI9DCzDkECrYDJnHR
	ARgH7phcE86SIMY5s5qbS02DLooo3hBKBD6AGU2SGGmb5iBRrhEnHmgy4VE3ILqGkfcyJ26ynTB
	xrGT02aAWv2SQJKaSw6NYh8ZvMwCz0hGubrfT2rwU+tV/NWCbfYLqwRuHm8QDn2E3d+5ZlTzjbP
	6hFajN6xOJ18tewmPKVfqw0lW0/fzri2p9wuOE6OcHFPIUeQ=
X-Received: by 2002:a05:6000:40da:b0:4ed:5ab3:b04f with SMTP id ffacd0b85a97d-4eef7b792damr3543003f8f.56.1797702029376;
        Sat, 19 Dec 2026 09:40:29 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdd1dsm4610878f8f.54.2026.12.19.09.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:40:29 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: intel-hid: Report power button taps on Acer Predator Atlas 8
Date: Sat, 19 Dec 2026 17:40:24 +0000
Message-ID: <20261219174024.240430-2-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219174024.240430-1-mezigore@gmail.com>
References: <20261219174024.240430-1-mezigore@gmail.com>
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

On the Acer Predator Atlas 8 the firmware sends no power button press
(0xCE) when the button is only tapped, just the release (0xCF): five
quick taps in a row gave five 0xCF and no 0xCE, and a tap while
suspended gives a lone 0xCF too. Such a release is ignored, so a quick
tap neither suspends nor wakes the system; the button has to be held
for a moment instead.

On this machine, report a release that follows no press as a tap, a
press immediately followed by a release, and wake the system on it in
suspend-to-idle. The release of a press that began before the system
suspended, or of the press that woke it, is not a tap, so the system
does not wake up or suspend again on its own. On other platforms the
key events and wakeups stay as they are.

A release lost while the notifications were off (S3, hibernation) would
leave a press pending after resume and swallow the next tap, so forget
the pending press and wake on resume from such a suspend. A new press
in wakeup mode ends an older one.

Tested on the Atlas 8 with 7.3.9 in Steam's Game Mode: a quick tap
suspended the system, and one quick tap woke it after 12 s, 28 s,
24 min and 2 h 20 min of sleep, after which it stayed awake each time;
a 1.73 s hold still opened Steam's power menu. An earlier version on
7.3.8: three quick taps each suspended the system and three quick taps
each woke it, a 0.12 s press suspended the system when the button was
let go, and touching the fingerprint reader in the power button without
pressing it sent no event.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v2:
- A press (0xCE) in wakeup mode also ends a pending press, so the
  release of the waking press is not mistaken for a tap after a missed
  release. (Sashiko)
- Forget the pending press and wake when the system resumes from a
  suspend that turned the notifications off (S3, hibernation): a release
  sent meanwhile is lost, and the next tap would have been swallowed.
  (Sashiko)
- A power button stuck pressed after an aborted suspend is released by
  1/2 now. (Sashiko)
- Not changed: the out-of-order notification case Sashiko describes, see
  1/2.

v1: https://lore.kernel.org/r/20261216184633.81278-2-mezigore@gmail.com

Only the Atlas 8 is listed, as it is the only machine I could test.

 drivers/platform/x86/intel/hid.c | 70 +++++++++++++++++++++++++++++---
 1 file changed, 65 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index 7e0b507394..fb7e3da0da 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -175,6 +175,21 @@ static const struct dmi_system_id button_array_table[] = {
 	{ }
 };
 
+/*
+ * On these platforms the firmware sends no power button press (0xCE) for a
+ * short tap, only the release (0xCF).
+ */
+static const struct dmi_system_id power_button_tap_table[] = {
+	{
+		.ident = "Acer Predator Atlas 8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+	},
+	{ }
+};
+
 /*
  * Some convertible use the intel-hid ACPI interface to report SW_TABLET_MODE,
  * these need to be compared via a DMI based authorization list because some
@@ -257,6 +272,9 @@ struct intel_hid_priv {
 	struct input_dev *array;
 	struct input_dev *switches;
 	bool wakeup_mode;
+	bool power_tap;
+	bool power_down;
+	bool power_woke;
 };
 
 #define HID_EVENT_FILTER_UUID	"eeec56b3-4442-408f-a792-4edd4d758054"
@@ -484,10 +502,19 @@ static int intel_hid_pl_freeze_handler(struct device *device)
 
 static int intel_hid_pl_resume_handler(struct device *device)
 {
+	struct intel_hid_priv *priv = dev_get_drvdata(device);
+
 	intel_hid_pm_complete(device);
 
-	if (!pm_suspend_no_platform())
+	if (!pm_suspend_no_platform()) {
+		/* Releases sent while the notifications were off were lost */
+		scoped_guard(mutex, &priv->mutex) {
+			priv->power_down = false;
+			priv->power_woke = false;
+		}
+
 		intel_hid_set_enable(device, true);
+	}
 
 	intel_button_array_enable(device, true);
 	return 0;
@@ -623,8 +650,23 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 		 * send notifies with the power button event code to this
 		 * device object on power button actions while suspended.
 		 */
-		if (event == 0xce)
+		if (event == 0xce) {
+			/* A new press; its release (0xCF) is not a tap */
+			priv->power_down = false;
+			priv->power_woke = true;
 			goto wakeup;
+		}
+
+		if (event == 0xcf) {
+			/* A tap too short for the firmware to send 0xCE */
+			bool tap = priv->power_tap && !priv->power_down &&
+				   !priv->power_woke;
+
+			priv->power_down = false;
+			priv->power_woke = false;
+			if (tap)
+				goto wakeup;
+		}
 
 		/*
 		 * Some devices send (duplicate) tablet-mode events when moved
@@ -687,9 +729,24 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 	 * press (0xCE), so that user space can tell a long press from a short
 	 * one.
 	 */
-	if (priv->array && (event == 0xce || event == 0xcf)) {
-		sparse_keymap_report_event(priv->array, 0xce, event == 0xce,
-					   false);
+	if (priv->array && event == 0xce) {
+		priv->power_down = true;
+		priv->power_woke = false;
+		sparse_keymap_report_event(priv->array, 0xce, 1, false);
+		return;
+	}
+
+	if (priv->array && event == 0xcf) {
+		if (priv->power_down) {
+			priv->power_down = false;
+			sparse_keymap_report_event(priv->array, 0xce, 0, false);
+		} else if (priv->power_woke) {
+			/* The release of the press that woke the system */
+			priv->power_woke = false;
+		} else if (priv->power_tap) {
+			/* A tap too short for the firmware to send 0xCE */
+			sparse_keymap_report_event(priv->array, 0xce, 1, true);
+		}
 		return;
 	}
 
@@ -798,6 +855,9 @@ static int intel_hid_probe(struct platform_device *device)
 			pr_err("Failed to setup Intel 5 button array hotkeys\n");
 	}
 
+	priv->power_tap = priv->array &&
+			  dmi_check_system(power_button_tap_table);
+
 	/* Setup switches for devices that we know VGBS return correctly */
 	if (enable_sw_tablet_mode == TABLET_SW_AT_PROBE) {
 		dev_info(&device->dev, "platform supports switches\n");
-- 
2.56.1

