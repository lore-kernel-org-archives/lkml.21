Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377027;
	b=QeHOT2uI79DkyR1DY/DHyyeFuYz++6d71HInNqm6StxjemiRUVsYialFkjyn52Lwbew9
	 DxMM8zS0eQUCk+RMbn3We8VNe8WMxJ02BYkjPKJVkV+Q926UA9PAccDN0Vbiq3c82YPPO
	 ZbEfU48WfhMuW4gNSV1A4Hig8Pe2r3bMwdYXbq5csvsBIruHmmc/6DYNGYRLdVSzc8zp/
	 qixhhVdR0p86ge3ae0UJ7q+NjUxbeQKa6CIR3EsIveR+dqUykrhF2umk82rFKFpjxbeGR
	 MGNZC3WFMHkIik53zD+Fqppo2czfnqfiGU6O2EeJVdf9r+NA52glNlDFFJ8NviPPP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
	b=pvlAIwrzknTo+iwQ66xS2Iss3AytZLCklaqEC0iDjeOYtxQ7KQE0yoEYHcfLXryT9t4E
	 FGP+YETNjb8q5aFRP28ze4wg15AYqqz31s9/0hc/F6FPkiZu6DIs4FqeVelFF5SvKXbK8
	 HvZA8PIn35D4H+tXcGLUj5qGo7otdfW3B55pB9XYi/huQFbr4LxrVX7zkNaTN27xTQPCk
	 xIA6hqoWFMInfY11xB+I+qLiDyZ8Ntzj11Yva2eZqwcBSsktL4d3O6fgZhGQ53R/RZn2n
	 mvG4xtFsiSsN4Up5XHq8ilRi2cak3NsrwCsDeELp0c+RHbR8a6k/tH3wjuJRV4PLG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOScHYTz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF98606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOScHYTz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12169265e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377025; x=1797981825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
        b=OOScHYTzdwxF0L5eUb5aTto73dK0YQMjpAs2TLY0Rg4h9CRQo7YrHKt8wnLGDyeRnN
         b0BEGg0ab9e96PC6voGMvnXT/8niH6hE9k6yCONHL86uD+/G7+r9T4har8oeqLzmsbtI
         dyiQNep504xi4KWkZVx+8qMVm7lej+0wk/bdRMxY+c7nNYZzhIlgAw8l0JsB8vfyPAvI
         qJOXUcFeXJoiNXyaz8tNgw1rc7HyLguMtnps4499b6DFk5Yg+DwU0btbCTMlgHusSKN0
         s7CB28E/u+81nZkoKfAeCEBzjimyyrb8+SPs4A5S4V6YxlT+k4im9jBvmiicZv0adEft
         X91A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377025; x=1797981825;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
        b=mIDYrerwbJsbVnEXUdItMEFUvB8ZWllE+fLk/9phqzcff5kOsngt2t1pu0/fYLFJaT
         WVAYMDvHP0IjJzlBs+yhD7Q9A8gM0lBeOhI+sYfVBU6kgdRHGeoiceFl4/dUPpyDfuF8
         CWvdD1sRHOZuC35AtZ8Tz5s4JOyEw3CjE6gr3pG0pY4qArObAMDn2cfW5ab+W4qDTBOJ
         NnG+UsB9q9MBCe5P8850njPzlQO8Y4h9CF0rmYMYKAU9ACd+Yf6ogDqgpcOGElki7RE2
         Ep/YkxSlZNWrYDmK/NTRqaIO+esfAUaU4qLY9XfPel9m9VyOJljqXzD5t8Fvpw3q3P/z
         VfBA==
X-Forwarded-Encrypted: i=1; AL+hErF6zjwqyhGp8tWtrQM7GXnmvEHDmnktQCqxgawet4iWk6Nl33MnyqEC2KSBmLRqArwJqb1qAeWRIM05ey0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRd4P61XWJb0baqGX6cj3sjOa3d1bNyplQPKivk3Fl9J20IbPO
	pyY/kSSleQ/+xJwSIcrO84DCB9gww/2ccZbOByyGFpc/G4pQcnz+YDTc
X-Gm-Gg: AZFdTZekkUJigt3Khlgi6/a/GjzTSWQly1oRloMZcsjGoJv3c+FjzDwQ2WZB2A6UhB0
	Fy5ucp6dQSm6n00xUv6mqzlkuhUh9LwaSdyWM63HR8JMmbYl17pVzbbOctD1LiKAG67XuDloQc4
	Gv3bGse4A7I48Ck3c/RL6YxWtZU1LqE346n2rkghfNO0wKiDy8vYn/zcZY0b1UeArQdDCw1WMTV
	YSP88A5DaY51r9nD04X4gt7w6IsQ27M7Ys5c/GmBdbYWXBJusuauSKcAXaCd7sjoxHrFYN4XMot
	ifs3Jcdo89ahH3Sywnf9MnuHxCsqaUtwKPMGfETd2LVtbq67d8Yz8EntofwExM6MXmzY8VvAAPb
	UfKlLFHk6Yo3gmVEC+CLByVmj/4Sc/9WQ9OJmjPwuJb51g6yUJk0mJ96SUSzc/wQebiWyHztB5V
	o67Ttbtxevf7IXTykHgLJ4ZE2beVjRt5/32YwRJ8B8vROZWX00rBPqGjkwbczWz3ANjxb4AvoSJ
	83muglQkVMK1rIa/JtZjNAW1m7+2CJZ2uAuGZWOc7/vSSCSO1fm1obMOfyQFlSz6bsLXjzM9Dwh
	UFe6wLBonWZC3cV4Mt3TPXcVOZrRQd2hTJc8tME+xhd7V/Q/p7oT/ZQbTuggYbfyRbMXNEPOkNS
	VgwelWDrag/aUDeXLDrF0I6cQV297FjyQ3mc3qkslwBukGElYIwfOEPqauMTwO6l1eG6XThwhjo
	FAWB1U558A/j9iZ9vTWLhLjOSO
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr1956975e9.25.1797377025197;
        Tue, 15 Dec 2026 15:23:45 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:44 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
Date: Wed, 16 Dec 2026 00:23:37 +0100
Message-ID: <20261215232341.2420890-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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

On the Huawei MateBook 16s (CREF-XX), setting the charge thresholds to
0-100 turns off the battery protection, but the firmware keeps returning
the previous values. So user space sees charge thresholds that are not in
effect. E.g. UPower picks up the stale end threshold on startup and uses
it the next time the battery protection is enabled.

This is what the battery_reset quirk is for, but that one doesn't help
here, as the firmware silently ignores setting the thresholds to 0-0.

The values 0-99 are stored, so set these before turning off the battery
protection, and report 0-99 as 0-100. This means that 0-99 can't be used
as a limit any more, so treat it as "off", too. Also report 0-0 as 0-100,
as this is returned when the thresholds have never been set.

Thresholds that became stale before this change can't be detected. They
are reported until the battery protection is turned off again.

Fixes: 355a070b09ab ("platform/x86: huawei-wmi: Add battery charging thresholds")
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/huawei-wmi.c | 46 +++++++++++++++++++++++++++----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c9b8..8cf99cc4dfb4 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -50,6 +50,7 @@ struct quirk_entry {
 	bool battery_reset;
 	bool ec_micmute;
 	bool report_brightness;
+	bool battery_off_stale;
 };
 
 static struct quirk_entry *quirks;
@@ -126,6 +127,10 @@ static struct quirk_entry quirk_matebook_x = {
 	.report_brightness = true,
 };
 
+static struct quirk_entry quirk_matebook_16s = {
+	.battery_off_stale = true,
+};
+
 static const struct dmi_system_id huawei_quirks[] = {
 	{
 		.callback = dmi_matched,
@@ -145,6 +150,15 @@ static const struct dmi_system_id huawei_quirks[] = {
 		},
 		.driver_data = &quirk_matebook_x
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Huawei MateBook 16s",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+		.driver_data = &quirk_matebook_16s
+	},
 	{  }
 };
 
@@ -327,7 +341,7 @@ static void huawei_wmi_leds_setup(struct device *dev)
 static int huawei_wmi_battery_get(int *start, int *end)
 {
 	u8 ret[0x100];
-	int err, i;
+	int err, i, s, e;
 
 	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
 	if (err)
@@ -336,12 +350,19 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	/* Find the last two non-zero values. Return status is ignored. */
 	i = ARRAY_SIZE(ret) - 1;
 	do {
-		if (start)
-			*start = ret[i-1];
-		if (end)
-			*end = ret[i];
+		s = ret[i - 1];
+		e = ret[i];
 	} while (i > 2 && !ret[i--]);
 
+	/* 0-99 means "off", see huawei_wmi_battery_set(). 0-0 means never set. */
+	if (quirks && quirks->battery_off_stale && s == 0 && (e == 99 || e == 0))
+		e = 100;
+
+	if (start)
+		*start = s;
+	if (end)
+		*end = e;
+
 	return 0;
 }
 
@@ -370,6 +391,21 @@ static int huawei_wmi_battery_set(int start, int end)
 		msleep(1000);
 	}
 
+	/*
+	 * Other models silently ignore 0-0, but store 0-99. So set 0-99 before
+	 * turning battery protection off; huawei_wmi_battery_get() reports it
+	 * as 0-100. This means that 0-99 can't be used as a limit, so it turns
+	 * battery protection off, too.
+	 */
+	if (quirks && quirks->battery_off_stale && start == 0 && end >= 99) {
+		arg.args[3] = 99;
+		err = huawei_wmi_cmd(arg.cmd, NULL, 0);
+		if (err)
+			return err;
+
+		arg.args[3] = 100;
+	}
+
 	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
 
 	return err;
-- 
2.56.1

