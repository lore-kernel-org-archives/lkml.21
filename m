Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702030;
	b=qMC32nIPhBPL8jO2ZtSH2ri2Sgt/ZJpnvb/ZemypWkeVx4u3rOs3SZ3CQpsoBRPc/V9a
	 V3jm4FZ/KXjLRXxdZAuzrniPSIuO4xx9kz7TAw7M8RLKCCaEYdArwc7DPMaoxgvgPUuSV
	 rNh/lyh3urh5/uWQEXK3ZDffxA4ApWQE95lsWkLi7z9uPqujsezjesDnYbxD7x0LZd0hm
	 5dQAgM2Dn2Do6aVBkD0WDTIrEhR6kX1REEFGlSlANFXGYx1/xCODmeBnwFwJueHsRSvmp
	 gFiF6fym3217zClWdwUXIpW8oO31pEwlK5mLiir4JXlQXVBkToz2JWwZR8KW+Rpe6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1rJb2B+1T5rDbjrsIr8NMLE5DaeCZ9I5aRAIU/bkjUQ=;
	b=VUQSA5CSXCtGsUNDc2oJ5BTkIfEONGF1Y2mo0wMacdc+jqSFKZBvSGtz9r2tP3cgHv8R
	 IS1Pl3iYyuf8mhDoDmaGU8GmKBeGzberuTLDpZXL/r1J3kFPVvFrFNg79LepCR31jRi4b
	 B6JUP7f7y87MSwhbJZ44AeMIpZb8ROTQ2lTGk0Z2HJ6FBCFKIqvFmTnQ8J6rpda6y9f8S
	 n56lhZLb+nBqF4vsBC0NmtaNrouVlhn2PzwYZTOdQKq5LqYkZSkwyo2S7bPvlbyhxijfj
	 DuyX1iUgShZ25TRtcuYa2/WOQdyWuzjRcBBRqbu9uFgwY5mzWS9DXKJw2yrM2Apk6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDCrm1e5;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F2606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDCrm1e5
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso315536f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702029; x=1798306829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rJb2B+1T5rDbjrsIr8NMLE5DaeCZ9I5aRAIU/bkjUQ=;
        b=IDCrm1e5OaqKdriW9KIbU9Yp1kOoXt3WRKgEqqj9FpO8A+Jir72LoWvSOgcKy+v+9u
         6u5XD34oJo1p+YjX98XfgaXOeLllWurTzZsNMKJcY4UWVXOW5IvrtdbhkbMf9c911JGw
         SqzOmsYWhEELBDAk+D0VTFC6SxmTdlKAwv50DmXowZcWHatOLgBAa4AbgkwTWPTw5NzY
         g4stdcyFbCkg2fdNg1EKZA1fUgZDk/aXusatv7nSC103XGIqnc/wXYiKEgOxo+dVn+3T
         AaXcocCDvIOdYwSdt0dEkNWl8ys/6G2KVcMeMwJaznaQ/qX2Rq96xujBj6toLPqaEUE1
         RKEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702029; x=1798306829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rJb2B+1T5rDbjrsIr8NMLE5DaeCZ9I5aRAIU/bkjUQ=;
        b=z2EZN1EBqjOkAtZG0X7+UuqCUFAMBJojjf0mSqVuaVkI+rPWSKXvDTD2Fp2Iouku/+
         a4QWX4Y9mcUX0z1lkMyig2sMUmCsuqqBihlK3JrZmyFlnKUb+iIP6RqodLCvsOXdEva6
         35jYxpupXX5BXKyIlGZbVqfJBFZpr4rJyhUKQ2FxsngZEZ2ymzB5XfxeU9gjEtcxvRPh
         WiHg1xplHmOut/RX0tvLf23WWWrJQezFO5E5Y51LCL2Ehg70Llo5jouNh2UdWv6mgTLD
         wvhsQgee65knL9ysVwa5n2PvDYmyC0mxWc3vQCxy3+JpZWzNALcGHaLJLNv8K9dz/cHn
         yFyg==
X-Forwarded-Encrypted: i=1; AL+hErFCbct3aIaxreq7pscr9qKq354vnh2Fz6Ev/lHprteuXDXX1yw2Ptn07AAXf55Afzf4NeYaelIZfNehVI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYPEEzD1ISYDGEmL9YUDKTl6rfYwDUmhcXCQKuzKD1slEqye5g
	GsWFA1dFm5pB4PjSmkQqo36UBhr2RCyPPkk2dt/7wygsLB4xJ5UfyO3r
X-Gm-Gg: AZFdTZeb4mPFbRQTUQcbkE7AXmFSAFNRr9g2knsiSp2B1n0mMQzbj1gJWXRMjOaRbi4
	/TOdwYdqfxsMww1sjgubGlmHq/lKkZAK/8KF1veGEBPJk9do7zP+j5/IVs7z3aUaRQGzjJI/AjT
	5Y/AnYtyCExhJ0vWyzn3jece41E7sE+Sg88dBuzNIZWJdJmyJmnDFGcWQnZhJh5jybLyOn8Jcwx
	bKYD0O/JxigLw6ih0I2PQCr317g2KyPu0zsj8oTmIqlH2Rq/7MJZ513QvH7nQLCtPaDotz6HUJb
	k+NyqZYNypEAIKbXJJl3QgkzB/jWYJy5IGmOX1t5T8AdiIp7C5q9SE6Ba3nk43abj6/W6wl621y
	7fidmt32fw9MkEoqqP94t+/MJtpBXEiswRF5/UtrrVhh7ntOwAz+mFhfmYJyHVDJuWG1ghkrcgi
	gNFASPgG9O4v0upx7rYFRp9YgFFOiw5h+ApuGFJTf6SWKx3afI8tc6W/3f2x0PGtLM5SOGJETrQ
	Y/g8PL90NgHgzbeS0STJMbwcEPQbWjLqQfHNDomLae3sIYg2Sutfr9wgVKnR2NwOAGHV/NLOLgp
	nykJDcmY3CP5Qs6ASerQUbhGbowJD5/5MVS/DQ4QbOSZJp8O33s/MjUOVFhtE/jI+5ONE0KzUV9
	ep0WlcQ/B05dqT2sk1FdZZqU4g0QqIsG0qQ5LmoSKyVfrHFY=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr4165760f8f.29.1797702028722;
        Sat, 19 Dec 2026 09:40:28 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdd1dsm4610878f8f.54.2026.12.19.09.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:40:28 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: intel-hid: Report 5-button array power button releases
Date: Sat, 19 Dec 2026 17:40:23 +0000
Message-ID: <20261219174024.240430-1-mezigore@gmail.com>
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
Content-Transfer-Encoding: 8bit

On platforms with the 5-button array, intel-hid reports KEY_POWER as a
press immediately followed by a release when the firmware sends 0xCE,
and ignores the 0xCF that the firmware sends when the button is let go.
User space cannot tell how long the button was held, so a long press
never happens: systemd-logind's HandlePowerKeyLongPress= does not
trigger, and Steam's power button daemon, which asks Steam for its
power menu when the button is held for a second, always sees a short
press, so the system suspends instead.

The firmware sends the release with the real timing. On an Acer
Predator Atlas 8 (PA08-I51, BIOS V1.05) a kprobe on notify_handler()
showed 0xCF 0.20 s and 1.17 s after 0xCE for two presses while awake,
and 0.55 s and 1.94 s after it for two presses that woke the system
from s2idle.

Report the power button as pressed on 0xCE and released on 0xCF, as
the driver already does on platforms without the 5-button array. The
other buttons of the array keep their automatic release. A key still
pressed when the system suspends is released by the input core, 0xCE
in wakeup mode still only wakes the system, and 0xCF in wakeup mode is
still ignored.

The firmware's release (0xCF) is dropped in wakeup mode, which is set
while the system prepares to suspend, and the input core releases the
keys only when the input device suspends. If the suspend is aborted in
between, or the press comes in after the freeze of a hibernation,
nothing would release the key, so release it in the complete callback,
which also runs on resume and thaw.

Tested on the Atlas 8 with 7.3.9, which has the same notify_handler(),
in Steam's Game Mode together with the next patch: a 1.73 s hold opened
Steam's power menu, the presses that woke the system reported no key
event, and after seven suspend/resume cycles, three of them RTC wakes,
no key was left pressed on the 5 button array, the HID events device or
the ACPI power button (EVIOCGKEY). An earlier version of this patch
alone, on 7.3.8: presses of 0.21 s to 0.51 s suspended the system when
the button was let go, and taps so short that the firmware sent only
0xCF reported nothing, as before.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v2:
- Release KEY_POWER in intel_hid_pm_complete(), which runs on resume,
  thaw and when a suspend is aborted. A release (0xCF) that arrives in
  wakeup mode is dropped, so a suspend aborted after intel_hid_pm_prepare(),
  or a press after the freeze of a hibernation, left the key pressed.
  (Sashiko, whose review was not mailed to the list:
  https://sashiko.dev/#/patchset/20261216184633.81278-1-mezigore@gmail.com)
- Not changed: Sashiko notes that the ACPI notifications are queued on an
  unordered workqueue, so 0xCF could in theory be handled before 0xCE.
  The firmware sends them as the button goes down and up, at least 0.12 s
  apart in my tests (the shortest press I measured), and nothing in this
  driver orders other notifications either. I did not add handling for it;
  tell me if you would rather have it.

v1: https://lore.kernel.org/r/20261216184633.81278-1-mezigore@gmail.com

Steam's power button daemon is steamos-powerbuttond
(https://gitlab.steamos.cloud/holo/powerbuttond). On a KEY_POWER press it
starts a 1 s timer: a release before the timer fires is a short press
(suspend), otherwise it is a long press (power menu). Its first version read
only the i8042 keyboard (platform-i8042-serio-0-event-kbd), which is where
the Steam Deck reports its power button.

The other 5-button array keys are left as they are.

 drivers/platform/x86/intel/hid.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index b487739129..7e0b507394 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -448,7 +448,20 @@ static void intel_hid_pm_complete(struct device *device)
 {
 	struct intel_hid_priv *priv = dev_get_drvdata(device);
 
+	guard(mutex)(&priv->mutex);
+
 	priv->wakeup_mode = false;
+
+	/*
+	 * The release of the power button (0xCF) is dropped in wakeup mode, and
+	 * the input core releases the keys only when the input device
+	 * suspends. Release the key here, so that it does not stay pressed
+	 * when the system did not suspend after all.
+	 */
+	if (priv->array) {
+		input_report_key(priv->array, KEY_POWER, 0);
+		input_sync(priv->array);
+	}
 }
 
 static int intel_hid_pl_suspend_handler(struct device *device)
@@ -668,6 +681,18 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 	if (report_tablet_mode_event(priv->switches, event))
 		return;
 
+	/*
+	 * The firmware sends the power button release (0xCF) when the button
+	 * is let go. Report it, instead of releasing the key right after the
+	 * press (0xCE), so that user space can tell a long press from a short
+	 * one.
+	 */
+	if (priv->array && (event == 0xce || event == 0xcf)) {
+		sparse_keymap_report_event(priv->array, 0xce, event == 0xce,
+					   false);
+		return;
+	}
+
 	/* 0xC0 is for HID events, other values are for 5 button array */
 	if (event != 0xc0) {
 		if (!priv->array ||
-- 
2.56.1

