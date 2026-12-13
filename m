Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199926;
	b=gzZ2fHceodUr/yE5BUlcro9RmBjM2tPKeaUj+jIOj1nv71ID6wgabg0BaC5P2V/KqtQT
	 gKNYcVWIUzLV7ycKV7CdH81VnbAxAuOhgAAglbV5Hv2l12od6f8wC4xWf2xDo3crkpQ3z
	 mMJF3m/wyh6nErSRX0BKc/yo1muvp/W3PmlNsmFSkdxnsfS/DwPnmmEZU8wnbUEAh2LyE
	 Fl6nTi8om2F0IB/gLjwXKVv+MUgLzKx0CIlUolpJZ8DHQqNLh9Qqq7y8Psp2sIN42y1k/
	 hg7/qIT7/ckIRDb0gZX7m2OosnIwC+6KuZYoirBbe5rZ95hA4puuGQjWxSd8jQdduFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
	b=ox4024Sn5NdckEqkMSJ+XCGX8m5xA2zwjunuPBFuj+Q8GtZ3JlbqU5fta2SXl8rEjpr5
	 NSdjoNau/ZXqQFMJVYnZFpcGPRr84TFfz/U0DAyuwyb2ICtD7fBxqd0ryHf3sFqpyw+Dx
	 mK/LSdm587rF4pjGoXRrbyAl+75MIJdaVdm4G4FIoAfuVUDfwkzDk5m2BpsDwoshr4aWr
	 6NDaOyoEVg5tU1CxmicfKQHbuL6ydczeauOnxDPcHFIjkB5M8QzklAKGoo5KBSuv1DOpa
	 EQh38xks/zaG3YhQHK419w1dNuBq9Bn4j/f3F+5XB3bWTDMc882wbzCXigCZCDZJK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrsGZEAB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DD7606A6A8
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DD7606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrsGZEAB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so6309414eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199925; x=1797804725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
        b=VrsGZEABfX1Q0UbeE2hyDpi8W5Ho4PMj3NhZzDkFn2GQA67YM0OyXTGCkXY+enAFQG
         yTi778fK51fRnuztC+kiJUOYQSbMrqje7Z1uRDWmfIJYrcT/kkXuf5w+FhDHih9eLWXU
         cbYWIOMuXxR2NKLC/n0zVarouGFcGvlEtZZsbsGE+LqwRFDpufhgJe9O8TL7K2mpgFgb
         E6vPk1SxpHqDdQ82km+BrLCWtKnWOBwyDB/8EO4BWMdDTUvMFIC6G7P5vL5gT16dNapC
         8Ivi5JrncmbKBR57aJGvE8m2n97L1ZtlndaEdnv/5i8r6az+A2VkHC7a2CiKdbcNKiWA
         dZig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199925; x=1797804725;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
        b=x2LW9y3HLTUKeM50VA8Uv9zHWoMYGeKmPp4M2Ln/e25qDb5MM4mWlHfZJ9S4bMGwHw
         MrAXqJ5xoztxKP+KtcVf9atFQUpGyW56IntgA10MjGkjTU3IPFSE69tLXMkoks8JhdN0
         28P+zYVhLHIoiJVNC2KTt+602kmha4ze6uNDOpIs9KhozsGiBYBy4mtVlZCGsDTqqdCa
         9BYdAjU5lxCrn77gQv8zY2YdGcrADrrWuqqsBMzqSIsjYyPZFZ2P0J8gOEirX4MKjWC6
         iRQU0iBgEQw1bZcyPTbtMI/yYzlmchb56zZXjeJRqDmo05RMdV0bbftYjipCbOqiU+Ln
         pNYA==
X-Forwarded-Encrypted: i=1; AL+hErGMFCWtZ5BHH/4EY9sV9AOwIUQB+B+Np6Q1hW3IwfSVfNdvJ9AlRorPxRpSzzfxuZQ46/xETeaO7P9YEy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPAob86xQ/VISyT7fUG5MrDxBMdUADVSLQ4GCLGTBdLvaWbySw
	rQnqfCHIqk9otPe5cHXqGVlRWpY0h9IFEj+AzSARKJ6lt63F5qF2y1LN
X-Gm-Gg: AZFdTZcemdXbqFY/d9Uik0zt2YJptv41RavVG0Q99kIX87/XW8nAUCWSulleRSmwUBT
	W8Ge80aW5xaKoq3mF4TmnWUEclxgRWm60WPteRIUpWQe/b59xDyi+LdtM65kh0jkK6bSr83SFIR
	zMp38uMlqlRYsU+xZ+7iSDGYkEq3mz5O+kvOrJBQZFQWdADmslKjdCGQXLiSXOOojuv9O53xbqH
	UXgmKnULiW5Me4odgUEK4N+xQxW00kaKIV+KMyvQIw0bEV86peZO0fsjv0ptINScUvwiESpF6xm
	hfmfHQWdXNMz0PlEZGaryQPLbcfHvWmuZOg/0RXP7pVFF4myR3f0fgljW2zHM9LsihGzzUk5cL8
	DRO04uDDxkIeag61Nc2R4s2c7VRmTstsiiOt9xJKnFBczbdjyL+xn6WwLzkV8Yft0y+XEVYicNu
	YeqhxdvS1Vy97rwQW8cIl5ZaQjc9XcTOk9tCSMNSx8Xls0l3MKA4hVoFvIzVF5MKhNDVZZndIAi
	dROQfFNC21lObPNle8a2sIG+YFk2EY7u7SXMJy9pgPmaCsuY3sdK/yeIyILgQkog+ahZ8UfAhQe
	1BDO48r/YdA4DlkhTF10i08hFMYbGK35Xozbhc8P7fYAhjJWVcL/J92dKOLNj8coa/HWHA9e3fj
	jprczWiHW/3wFZfbFaPkcGQhaQC6Hcw==
X-Received: by 2002:a05:7300:640d:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389f6400d81mr6870649eec.39.1797199924890;
        Sun, 13 Dec 2026 14:12:04 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:04 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 13 Dec 2026 14:12:01 -0800
Message-ID: <179719980525.5549.1270524720331654241.wujie-hpt-v7-4@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO only charges over USB-C, so the default adapter
check would block performance mode even with the charger plugged in.

Match the HPT board by DMI and skip the adapter type check. Use
the firmware's profile mapping of performance (0), balanced (1)
and low-power (2). The firmware reports Fan 2 before Fan 1, so
label them in that order.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index a524bdbb95ad6f96f2f815e0fef7cc492956ccfe..ad8a873be8457e96641ecdb15399aec9b8e423f3 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -191,6 +191,29 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry hpt_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
+	{ PLATFORM_PROFILE_BALANCED,    0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
+};
+
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char *const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
+static const struct bitland_hwmon_config hpt_hwmon_config = {
+	.fan_labels = hpt_fan_labels,
+	.num_fans = ARRAY_SIZE(hpt_fan_labels),
+};
+
+static const struct bitland_mifs_quirks hpt_quirks = {
+	.profile_entries = hpt_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
+	.supported_features = 0,
+	.hwmon = &hpt_hwmon_config,
+	.skip_ac_type_check = true,
+	.skip_profile_restore = true,
+};
+
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 	{
 		.matches = {
@@ -221,6 +244,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 		},
 		.driver_data = (void *)&tm2424_quirks,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
+		},
+		.driver_data = (void *)&hpt_quirks,
+	},
 	{}
 };
 
