Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962834;
	b=nxNldfv3JAFIDYlq1mX4kvXoiisNQL//Fhy36O8Pp+qyGmH2+/82ps1JKj89KARF/v4I
	 tGn3cUD3kWL2jU2h/3WMThVqrAEs4qNk4kFzFruLybOiegohXuxH2Azi5eKnOy1k3UqkA
	 e2N7w282PEJqK9GtjMHNvRO+f6lqsPo610fAvn8GuMOUIcya0CGCWbG+1UEn6NlE2lQde
	 8au2YF5QWhLlGAdeTBH7q/4Mq094es21IvD3l7+wvHSM0MMbf9gUa+1CLtdnH+wYva+MI
	 BGYXSr1Bl+unzsrdc3eMZQwbvtgko1VxYgz2AU/zy+q+bd+rS9Nz5rgDw1epu5pszYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
	b=Dgs9Jl28Qpa/3w9LHoGyEBu/CdXuWC+TxOeYgcb5HNLzLZQtdT9163q2sW/N6VWEDvlg
	 IiWBVkk1jElZ5Ct3h4RjPAnm2SvFr85nEk6t+C4gZiAhP2R6PbwJE89PwpiCVXx9mQPaB
	 CU9OGDP1oV4YMnGGq3C7g/xILkA1yYwgklZ/sVK4ChXmyEWOfC6UKiCuwE+nhVwMG+Zhw
	 52Rq962GyeziNqHglzi3oAk/k+gDp/ckkSd9P6p6aMPomfDU5v6ebLxL0JMxvAacE6LUa
	 5tFReZbBvufHcVaJpZrm4nPYeDIc4uCn9ngocmjMdgc6hBo4aYtqjIINSDT/4lRt4TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfnQ8oo8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07811606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07811606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfnQ8oo8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efb90d8790so687754f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962832; x=1798567632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
        b=mfnQ8oo8h3ZYgi1uRltbvmClmF87tZ6tJKkarqU4rhFJM6Y8BIz+Ob8uOZLW8hDPTm
         9v0fJJ4SFFmtmFOT+HDKtiuQM/GU167V3oQlfc68m6RyTedBmYL1lgjitdwcvq+/xHPt
         SFL6dN0t+D2FzaDdNPC2tRDgh0Q3wA9BW3UES1DC0/M4j1UUWPXMshA0PZ3UiCSId7oD
         yEwy0/VDcfPd86MLtN/yi4YKCjuqN7mbYqK2T1VIZHNRVX+bORRhjV4PksHJOotae9iv
         GeuLiK0NCfxZkqdUPwoSLxfy1p1wkDVKBtnKImuv72l2aHRwmBmIZDuY/a7e+KQqu2yY
         DMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962832; x=1798567632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
        b=KU2jtY6cjyF/CZnuEQ4x+FOitN7aI+HijJ9ZcbvMC7bEyCeC3gQt2UHRAlXiv7MlpK
         mLx+8J8wrNlTULOypGnrXoYulhMG+et7s462GQz+j+5vTBIJrTyNdaB0dEpIEyMJMeMv
         2VxUDIsqBa/q4yicu/gBKUQnVu2UwJRHznTn3KYBzV3GopRjDsWTaySEzQ3G17Crgm/k
         4Sw12fK75Z1STZTmvic3IhoRPI440cr7WUpiy5aw7u1xNu/O5YYFSTdjH0/rVC+hkSLM
         4BFbvWTWlU8NNuqhoBF9KSACUo+4e1VCLOkV1Ltzivj5iT77zoGJSPiexOR36TAuu1MH
         nDdA==
X-Forwarded-Encrypted: i=1; AL+hErFhIyywhvaLZjJwTFHaykDq0jYJo3syBRecSt1hBfRJllAU4tY5po1S1UDgqbvNJW7bRPqQdW+JVtt43lA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2kXcFDoym/Rdu4dkMPv/r5Ys7bL/eyKXXE8Cv37xzubs+ao0V
	S8HCtI46i0jMJjep/VxcL5rDQCgVFtixccYP5Hw8cPqIm/YOt+UaX2glNMNzlvLvSQo=
X-Gm-Gg: AZFdTZc3A2g3vGn+MZWJCBQYepZ8QrrUlX2YnhVuvbu6jBwn4OdmwCQjgQfwbMP3YV9
	Xu3fZauFAIJ8VQcQKJ/xiePU3QY2RVa0Z4oLygJMWepOVHei9ZDMUsxrKt/hDUrktGFsGSnUmfH
	2NRPrRkSFhCk9P7hNhu42xB6HLM3sGtqJJqy0z0Yyjsli3d+n/OIm6t4uNrNIbPbwIQFiyYIPn0
	YicpWk8lUM1Sjg3tjENBhcmrMLG4NfwSgHElWZAtDOysh50X4C+0FNKg5Nas9hbnmK9wYuxUHGg
	7RjqkXztpIj/a0uB80YoZdwNJzbeht1zkximSKLhM10wtSOTI+1dmmSAc6KgsYzwQoqd3SQsM+c
	Wa8AzBxJzL7p6bQrwkn/ks7N4uwbyiNF0laZbN5oglB//ckNTl+qd1l0wePClQYvi948wQ6+cqj
	6f0Vjm7gcommhdq8QBqEIgeqYojcSj0k9lQ5XlGhlpKsOll4owQCdxfTgukcLF1nOp20uU1sb4h
	gGnuLjqfjDvzKpjcrih5Lrw+02A8gkZyEqEAyHO0HamopouspkxSaH4HxBRADBEFQa0w7QxlnHv
	vNF1rRzdz6NLgTBjwQFEuMXx9FYKFj1CTK4+ibMnH+InxcJlGRPuCC8IycPUIfqvbOVa2A+dAaI
	kahGtC3TMcX4zyRZwjfdCBpZw9n6HlXIqGiJzB175J4lBNQQ=
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5065777f8f.48.1797962832307;
        Tue, 22 Dec 2026 10:07:12 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm24134810f8f.30.2026.12.22.10.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:07:12 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: intel-hid: Report power button taps on Acer Predator Atlas 8
Date: Tue, 22 Dec 2026 18:07:01 +0000
Message-ID: <20261222180701.46903-2-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222180701.46903-1-mezigore@gmail.com>
References: <20261222180701.46903-1-mezigore@gmail.com>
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
the pending press when resuming from such a suspend. The press that
woke the system stays remembered, as its release can still come after
the resume. A new press in wakeup mode ends an older one.

Tested on the Atlas 8 with 7.3.9 in Steam's Game Mode: four quick taps
each suspended the system, and four quick taps each woke it after 1.3 s
to 4.4 s of sleep, after which it stayed awake each time; holds of 1.8 s
to 2.0 s were still reported as long presses. The previous version also
woke on one tap after 24 min and 2 h 20 min of sleep. An earlier version
on 7.3.8: three quick taps each suspended the system and three quick
taps each woke it, a 0.12 s press suspended the system when the button
was let go, and touching the fingerprint reader in the power button
without pressing it sent no event.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v3:
- Clear wakeup mode and the pending press in one critical section in
  the resume handler; a press that came in between was wiped. The
  .complete callback no longer releases a second time, which left
  the press state inconsistent. (Sashiko)
- Do not forget the press that woke the system when resuming. On a
  platform that suspends to RAM its release could be taken for a tap.
  (Sashiko)
- Not changed: out-of-order 0xCE and 0xCF, see 1/2.

v2: https://lore.kernel.org/r/20261219174024.240430-2-mezigore@gmail.com
v1: https://lore.kernel.org/r/20261216184633.81278-2-mezigore@gmail.com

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

Only the Atlas 8 is listed, as it is the only machine I could test.

 drivers/platform/x86/intel/hid.c | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 59 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index bad41bdf1..63f353091 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -182,6 +182,21 @@ static const struct dmi_system_id button_array_table[] = {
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
@@ -264,6 +279,9 @@ struct intel_hid_priv {
 	struct input_dev *array;
 	struct input_dev *switches;
 	bool wakeup_mode;
+	bool power_tap;
+	bool power_down;
+	bool power_woke;
 };
 
 #define HID_EVENT_FILTER_UUID	"eeec56b3-4442-408f-a792-4edd4d758054"
@@ -510,6 +528,10 @@ static int intel_hid_pl_resume_handler(struct device *device)
 	scoped_guard(mutex, &priv->mutex) {
 		priv->wakeup_mode = false;
 		intel_hid_release_power_button(priv);
+
+		/* A release sent while the notifications were off was lost */
+		if (!pm_suspend_no_platform())
+			priv->power_down = false;
 	}
 
 	if (!pm_suspend_no_platform())
@@ -649,8 +671,23 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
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
@@ -713,9 +750,24 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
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
 
@@ -824,6 +876,9 @@ static int intel_hid_probe(struct platform_device *device)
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

