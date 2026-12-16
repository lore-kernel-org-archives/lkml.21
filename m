Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391566;
	b=ya14HDc2LoQgoL5dEk16/06LXS3BFy35lV6vJZHRyCxyDUddbG9GOTyxLUvfbIjeqG8g
	 QZIPV2RDc0kdJ0tV2S4MQG076xZE5YwOMYwFNa9nNnrPRSV5U5phv0z9vK5Zw2cLJp12C
	 s49RUmliK1nkyceZWaYtY5ELrEtM8CJFmsgbK7qG790OXxFgiG95TpQmXPs46vUjzxFqn
	 +sTdpvooTYZ+xVMaeCDzU/Gpct6SEy8x4bZHVQW9WGmEnIW3csgebSBPmfh9oA4Z/wc5F
	 JP0qM0oFzM0LAKiDiHZAjSfr3so0vZEJVf5ECGWolBJNA5MjdIyqSH2Xsf82Jl8USNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
	b=w6BOYRd22HGBat9Q0jy0G/Q3SlyAxrtF0h/vTLpvlIbDmcXwskE6BuAHdAUxqMoYke2I
	 3fUhSWsX0SjrYs9WWlrXNlCQNfhqBZmER0vtyhRwHO+sykNkVccRMFZJCRsi0Mfwrv9O3
	 uFmkZOiQ23OHSk16lo+ZrZNp+fK504ZSDXcFM3jvqbm0fgVXqyCb3nnWc7uJDoZ2ijEXI
	 fjJJr2R0aC31EFaFpIVKqi3QRg5oVL2XXWbirXO/icYxjnhooAbvuAB1eVD+u1moECcnI
	 +gcSeBq3VpeKE3m1WvcaTFFTqJfCjN704SJC7KZceWgkxOxPcHOwSbUAC0XvF4Np59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAnExq6P;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE68F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE68F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAnExq6P
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so3493759c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391565; x=1797996365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
        b=UAnExq6POHZkAwLiBk9pfToyyAgrrrTeHgpeRB/rwlHIZlmVYiHZMCgig1nyJWiOym
         SiNt2VifrH7Um+rDDU0Njqb1TFdtkQu5U2+PYa1sZtJWz3q+5XUDOt37sKUKk0GvBxdJ
         iHMX5I22MtbwxBdXsY1BKh2H30EqU1HhcHJiAu3vhaYZPS5TfqgRLhwV5i1iWeKlc+q9
         Wt2YNfoCxbujoOBpE0esvbk1MGAgtnCTrNXl5XVM8SlcdP8GiofjmBXOmFIJqMzUPCr3
         iNHPkImE1oM7sBkucEwJ5eGM/Ky5DlwaCSsaRdkwkNxqDJfHXuB8gwkpYqnjcKI9B1V1
         K/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391565; x=1797996365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
        b=TKBGdMbghc7nkxoz0OzLXC7SXH9jQGvkUQahHtlCyubtcYE29DL+vlcdDK/EgKk/JL
         2wDnXgQfmJFfnf90hXnyj8HkE087fn4WqAKL/z/mqHQXwMKjxaUdPE6wpFG+36NkCsLX
         K5mWBMvLrWWbZ9dw44m6tSPHgCzsh84J18qxbDxR8M5g8NpI7JRTeH64SrOyr7XoVqfJ
         AsC905WNDIwyutcidNjtgX4TK8d6sbYBS4hC04ovjPn7xTq+8miOHTqguYYnNA77yId+
         cXiRkXiwH8jkPUzwLtAoYP2p3OLAeYlopJJF80Hv7sX+zzsqJnyRn+AvoG5KCyH99G7B
         acGw==
X-Forwarded-Encrypted: i=1; AL+hErHFqQLWZh+3paytC6QCpS4NRoZ4i4UhiJvhaeeotAdNWK2Zi0KoojJfnfoMi4rxvdYbNtfm4x+NEosOJsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYERz/wBNwEfTsq6vEggjKClbB60CjeRzJ2PF5csoHwnZ438uq
	gDp6PqZXogsnQpIZXRHIC29NDthtvQesTObbE56G9ymHgrmAjEzjsjAD
X-Gm-Gg: AZFdTZdw4d6vmsAaE/Z/UZk0iEPk0qujnQ3h8X/+8AFwwuYGb6BWEwBARf2O2phdLAY
	JfD8G+8qKo8NDE9aoBccNqIRxAP0f5TgX8EeEpoortMZ4BTgqu6hkudY+wXGlnyV8yJFCf9DnG+
	bXolRrqFQ2yAAdjk++ize26dRlcs+GPXuog6gMHwVLLZCriP89YtuAZn88bXNHoNjsHXtzq7xXF
	o/GXvoEeU276PNqTiqslcX8XlgMsFJEpBw8FLVBL6SnnKITh2fulMdcznERN4hinjsw0EttEMo2
	PTWy/wMA2UUaxrgVO8BKyf6K2aFQF64BY28DGCm88wjZVl9czOk8bzkLEitnkFUD6ZUT+pSQyHF
	LTN1qvW85CllNgcPOucUQFGyzmy/8BTF6HwqOF5C/VwguYNDnZJRrZE4MzfUNW4Fe/A7I6IfEaW
	SDSB5wMBS3SuBlKqeKALwg1B6lHpqmTLCamF7MVcbELpiCnBlBDuOLsz9x9Dgh/FWd6T1UnaBeB
	eqn4Iv+1G5ugfVQGsYonaPHRwmBJFToyMEcp4LzGoq73wVFPWctRK6DLtRblbI6hqeUan4EYni2
	5kHdhQTcsTCp2C2xVEyZatFUwQqGq4QRZ2sC1TvbbaxmTrQJDNk=
X-Received: by 2002:a05:701a:cb9c:20b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b8e242db48mr916944c88.0.1797391564738;
        Tue, 15 Dec 2026 19:26:04 -0800 (PST)
Received: from Machine ([2601:204:cd80:e00::4242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm8063101c88.2.2026.12.15.19.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:26:04 -0800 (PST)
From: Craig Chessher <cymirk874@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Craig Chessher <cymirk874@gmail.com>
Subject: [PATCH v3] platform/asus: asus-nb-wmi: Ignore GX651AR event 0x5e
Date: Tue, 15 Dec 2026 19:25:44 -0800
Message-ID: <20261216032545.14833-1-cymirk874@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
References: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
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

The ASUS ROG Zephyrus Duo GX651AR reports WMI event 0x5e when
the detachable keyboard is attached or detached. The asus-nb-wmi
driver also handles this event as a wireless-console enable event,
where it can be interpreted as a wireless key event.

Add a model-specific quirk to ignore event 0x5e on the GX651AR.
Keep handling of events 0x5d and 0x5f unchanged and leave other
ASUS models unaffected.

Signed-off-by: Craig Chessher <cymirk874@gmail.com>
---
 drivers/platform/x86/asus-nb-wmi.c | 17 ++++++++++++++++-
 drivers/platform/x86/asus-wmi.h    |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/asus-nb-wmi.c b/drivers/platform/x86/asus-nb-wmi.c
index aeb461b1644d..96e26348edb7 100644
--- a/drivers/platform/x86/asus-nb-wmi.c
+++ b/drivers/platform/x86/asus-nb-wmi.c
@@ -150,6 +150,10 @@ static struct quirk_entry quirk_asus_zenbook_duo_kbd = {
 	.key_wlan_event = ASUS_WMI_KEY_IGNORE,
 };
 
+static struct quirk_entry quirk_asus_gx651ar = {
+	.ignore_wlan_enable_event = true,
+};
+
 static struct quirk_entry quirk_asus_z13 = {
 	.key_wlan_event = ASUS_WMI_KEY_ARMOURY,
 	.tablet_switch_mode = asus_wmi_kbd_dock_devid,
@@ -562,6 +566,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_z13,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ROG Zephyrus Duo GX651AR",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "ROG Zephyrus Duo GX651AR"),
+		},
+		.driver_data = &quirk_asus_gx651ar,
+	},
 	{},
 };
 
@@ -687,7 +700,9 @@ static void asus_nb_wmi_key_filter(struct asus_wmi_driver *asus_wmi, int *code,
 	case 0x5D: /* Wireless console Toggle */
 	case 0x5E: /* Wireless console Enable / Keyboard Attach, Detach */
 	case 0x5F: /* Wireless console Disable / Special Key */
-		if (quirks->key_wlan_event)
+		if (*code == 0x5E && quirks->ignore_wlan_enable_event)
+			*code = ASUS_WMI_KEY_IGNORE;
+		else if (quirks->key_wlan_event)
 			*code = quirks->key_wlan_event;
 		break;
 	}
diff --git a/drivers/platform/x86/asus-wmi.h b/drivers/platform/x86/asus-wmi.h
index 5cd4392b964e..50c91991f7f9 100644
--- a/drivers/platform/x86/asus-wmi.h
+++ b/drivers/platform/x86/asus-wmi.h
@@ -52,6 +52,9 @@ struct quirk_entry {
 	 */
 	int no_display_toggle;
 	u32 xusb2pr;
+
+	/* Ignore the wireless-enable event when it means keyboard attach/detach. */
+	bool ignore_wlan_enable_event;
 };
 
 struct asus_wmi_driver {
-- 
2.56.1

