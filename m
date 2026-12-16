Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446812;
	b=H7fK0xj24AtRgPr5B/vL5nHiT9IJRm5mNNQ6CcOK45NTTQhCsU8vRQfHelDJ0xEJP22K
	 eZ4vctsVQ0lZvZfi5Iiw2uoTz1EMc2UFlNCjdoTOWYVL15YuootiR7zm0XLeiDK/txYut
	 hyxrYNrMWztDiry+e7JjS1/NhMgT/sWe4Fe7nvpdngqEH7lXqzoRzpT/7L8JYuf6y8N9Z
	 663P/JuhW2s3+TzXDeV3ubxpDwmNm8TdwDQfbBkyclqkq1cS2BOGzwE8JhnB/encBkE55
	 euUASkXHpJ5yh4LZDUVqcglgb35UfjS4KtiMx/gJM6qjbwcmxmLSy7Rx9hcK2NA6D7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
	b=BX7x0VfuFcSHpjoRd827O7cyJexXXL6oCfDolQwqNZ4Z9SvuaV2KXVkx7yusf1qOSAN+
	 IJX32EJb0Pq1RKqevOtRgUjg1xuRfOlUzbtOkTIBsttzxB3rqrxsrLy1RmEpcskpiwOVv
	 Li19ZQtJ1eV8noKv0uL6usCO//JDpHppufLRuA2H1zwq9W/Z4x5JXCdnLUieoi6eTNMif
	 jRr48dvSueugzc26eF3Kt1SkIyJOU4fZf05CKjxgCNKmSRdsp+cv3ZLnL6OcBo94L2uMI
	 UsQcAzHoTA/T02PFjidgITmivfIcEsgIqMjC6LnmC8lTV8U/QepWVWBiPWf1p8GLxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0F3651e;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39537606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39537606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0F3651e
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so17065825e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446810; x=1798051610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
        b=j0F3651ePt0shbRIxe5IYxc4aoH3m9eCDq2HuySnoMR5tQaIDSl0DjvI73IXVEPqvb
         Gq88+YhsYmanZEinpywMYic035wr2n+RiPBtV+5XNhThXwoGXWTgv+HeBNGwU1aakOzp
         rm4FOEzc0U9GbhIuWtZFIREtjZNK+RQlAK7TeXnEWDU80Gthv0d52zq09pQwdkHIMxX7
         UH8MeBpmuemwQQQAQ5WR/8eqg56aE5bqBjCOJCWgYpTZ7zo+I59JGgv78BI5Mp6bMksL
         IKRPprx5KM5glHuKUGvGFQvLAY6XtcdmyFxPqrXTSUqPEKe1Hdj/+BUDWbKN/aM0ksO6
         UYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446810; x=1798051610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
        b=0MssfwxEpQUgRCU8vMJfBg7uHYuPGnegZTgy0JZ6FxsUwHf6dIZ47af5iNmVQXxHsD
         1LUlg3kM+4Dh/jAtOJ+ncVfmvCKGIbGCDiSYrTjOIT22NO++DlKzOtrV52VLKMqcD773
         lUzOcyymYcE6bpgbhhzR3vBgiPCsa7nxXfo9mx+f7ygP7A2hX91/egrTqZkzylQojDUr
         MY1hUrIBCD2bo8JMlqMK+xxJ+TQr5Yd+nLJ96dONwFUOkEWUR3Fg0l8U2hxaLPCjFNaZ
         g0kDzHKt3xaIvTsf0brB/rm2uFTYPxYY6oQzuxnIC8xMR5SEVn2GdyxfExGXk1NILcuk
         Nvng==
X-Forwarded-Encrypted: i=1; AL+hErG3awWo2U+5vp6L5Vny3fYwIp921NVOhbqMcbkAP07yCP2FhJwYsYo0d34X+BqiX/szU/9yh4zvNbw251s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhXqscbMzLzRzdShHafs0vGnM1Kbpr29x/D5OvYprovE1IyYgA
	/ajODfRIyectM+WvRVepRTKMxdiwWA9qNc9pGfhlAUjN7mPapDzxldip
X-Gm-Gg: AZFdTZcHbSSy56h6GfJIYmA6t81cwFtZl/FT0PoofZdt8lK4oJ87JFw0ofQB/cfr1yx
	i2sEh29rQvvJ7fNe8NYPF3gO3I4op00wmqKQetNjJwAhqf8TTgPipp5CU7B8U1AZ8r1PMly7Y5u
	lPeai1PUPcpDWCDgw6hFkXjges5RY+EIOJrUBKK4YI/eowS7Ns5sA2mSxa1bijBOLJn8Qykts7v
	3aBNb3dniY8ArFaT+ziCProWerK1IXl4FtVQiobzGkUziqeAZxByoAGwEUMVRtyfm9oFMvQGMFJ
	3/2169slNVQEPxV4wrI8eyxtnePK1v1XMf+rAZb0ZbCx2cp+xhLXLdIp8iWGZS9fRbCSs2LAIOR
	7fWBnGnfqhkA+/Q2fYted3x63mOwEjJdV4p/FmWX6Ez72sXcyOggLW0GfcrI9W63UBaIb1XKbt1
	lKn2frmjSzZf87vE4myCL67b9Xj8HTyd+DvZuis4cco5mtzhoOdXSVGt/lDF4sUADW2x8iEl6Ko
	mOeQE+jxM5xmw4J+MdYq+O6pSbZcwvy6tqWPVXLv4R1LKwGGgaa3vrvZpKoedJnzlBcc5cArQPr
	VpdxlKZsJlAs7P4FLij0urxcealldnmqxBJQFtU1zv/7w2QNlD/3E9cWWHfAbKOQe/RTF5WJYGS
	u+pcouLNNiuOlYUsHz1/hDAY9P2smHxa76WhcW5okDKW3KR0=
X-Received: by 2002:a05:600c:4454:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bd92e614d6mr77067635e9.25.1797446810385;
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm231966415e9.15.2026.12.16.10.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: intel-hid: Report 5-button array power button releases
Date: Wed, 16 Dec 2026 18:46:32 +0000
Message-ID: <20261216184633.81278-1-mezigore@gmail.com>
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

Tested on the Atlas 8 with 7.3.8, which has the same notify_handler(),
in Steam's Game Mode: a 1.66 s hold opened Steam's power menu, presses
of 0.21 s to 0.51 s suspended the system when the button was let go,
and the presses that woke it reported no key event. Taps so short that
the firmware sent only 0xCF reported nothing, as before.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Steam's power button daemon is steamos-powerbuttond
(https://gitlab.steamos.cloud/holo/powerbuttond). On a KEY_POWER press it
starts a 1 s timer: a release before the timer fires is a short press
(suspend), otherwise it is a long press (power menu). Its first version read
only the i8042 keyboard (platform-i8042-serio-0-event-kbd), which is where
the Steam Deck reports its power button.

The other 5-button array keys are left as they are.

 drivers/platform/x86/intel/hid.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index b48773912..612a5b1de 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -668,6 +668,18 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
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

