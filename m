Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536564;
	b=a27Y0ZvNNpBauj9nAagQt9FSsbrzAaxtRc/bYnLYvxox/5LmXHvaa1n3d980yf2yDBMO
	 TFu760lteCYjEfGxux7usqVaynMaAAcWsve4GrAGLF01a6pNpqk9Z9plGX2OdpMCIgC4I
	 oulA33ByJcaepGGFD2famQ3uvjL5Rqxb9ZurDRnKRDZqXJjBcR1wR4jLHzRcV7ujBcHs8
	 el6Lbrtq4gC1xC9dz/+4OLq5nEjCMe0kvdIvfmN80AGriuiUFxe6Zha1wUheDoTWx/NyN
	 4npC41VHFYNDoRe3uIJpB5bWMivG8oQqyNdKhGpkNC5CAKo32B8kfQh8Vf82SJAX2fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
	b=M5aTbm++7WArXkAXyAZ722iMp/X4/AjYV5i7pDhOnjhhmD42XJUFHG+R60G71OBJRlbE
	 EsGoSAQ3OL8Rf/zlyNk9ucT30HRsnMua6lblmrXqBCNoWw9uUjTQT7oEJwW21OYhG/TTK
	 0/d7IQ+w0bVJzliB/lLZeMZsbbyoEgR2CjGw0gW8QD6apR/CYxywOeVQYEvgdRloj8ln/
	 Xca7FTAaUV4at3dNE+praeICLyFsMk5KF5jXrchOgPLM2XdS0NV+JvSAXHiowvYzxAs4H
	 QbBEm4xM4KMzxTDJpJCsly9gdiW93rc9YdGwIa4hrO1xr40qEawM5z5PdgW5lcFhw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyBiZJn;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210A9606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyBiZJn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11305285e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536562; x=1798141362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
        b=KjyBiZJnstxYCoZOqCdDMrYQV3dRQJOWfA4Eb+U9Gad/HbkLjA7WX+4TIB3khRXabS
         YmZCTGiQR+kIPr1+n7F8D7RA+vG25y8Ngrw0nfMPQnFZFj/O3MzFgopd0dikL/066ldo
         qvNa4KSgYl3+sotbAqGojuMi0Rcwb5cMoDEgDTqkmY0p92j85Pl7HkbZm5M1XkFIKW7s
         0vmxbT/dsun3SqdPTqG+t5sBnzPB+FBHyYVNhnam0gIa+FVYESHfgxcPH+RvdwJpaohJ
         y4dyBQfBVdpZq6VwnCUaCOdF/GxXXJyl4ZMWXgqjFSlYzQlm8u9eG7CxEaFLPgY4n09o
         VdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536562; x=1798141362;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
        b=hIrcz52Ey1XAGVaPnu/D3WG0GTpisBvz4L+0YkG+1pNsuw96168jAMGu8f6kQ+RwGS
         1vKRafBodBMdHXnmsE3dQdfOX6sdsmL+0PGziBzmq/bF5kwUAcKx9XDyzFGM5ZFyeZZR
         tmlO1T7vcfDJaHFbwKMhAv0kbUkbla5yzQgS2poS6LsgW77fYUl2AOmX7LyfHs1PIYMu
         5d8CoJGYYAIo3lOppPXJsUQUWi+h5+NmR9XfKHJdz+buAuAEjfFF13uImOOMlHWg0722
         J7zUhnJwaMmDQZkDy/ZxLKdkDRCBNWF7p8/B9BblU8x8/4isU+dPl3xHhhtP98wp0XN7
         CmIQ==
X-Forwarded-Encrypted: i=1; AL+hErHNrB0JzSrYO5sw81JC53K0aMEz/f1okC5ABMEGz0bXjhy4KdmmpaYZuK4n2tlwM0wgTR/gpI+pXctTh2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi1P1oezGh3c4YGckIEILILtl8SGP3MV16/YjPJw/fUb27LYrP
	HW4LQtOlLrYEUcpyIzphPVI8OBzIThB31b2UlryMTihuJ2ZtVqGA74fq
X-Gm-Gg: AZFdTZdb782z7g4tx/crXU93mkhklGBNEvhhWwpiisJl9ut193w+Wxk0+HL6RCu8A6R
	4RmgbtczwLSXFwD0ZQbkNlFHjvitsksf7uUhpeZaWj1sl4JHhDRmlLwnIJEKsJ/ps7rRTjcdn7p
	PynVadvrCoUKibKUDwgAZ4AwgsaTCyqKw++FUFVn80L5HRWn9j0vBo/Tmx+8BOw41GQzgl+rdXN
	7JOA8CZGRwJMB653IYcmb1NmAJ9KKOGCUxNcw+lrTa+ZmzJikaSfdk0G6hu843AW7S1rvFCKS95
	T94Pn2sg7PrvIIghuMwDgz7W1tWe86Z6J/rt8gJkXE098OxDJm3lLRMrpYuJcYMYT2HhUZdq4Wy
	ePPXeWyPjgjxWNL/TKrQd4KaE0bMwsIuRh8kkTC9BGu0prfyGPuPkF8mg7eEC6SQdJ/fCpu6shJ
	89kbZubouULDyFqughid3FLN/OG3ufkP40rCyjyGGupONO0B8EbbzC/WPaGNqaPfsJP8qgzOF45
	ZJX/XVFifLGYd8x0X3IoQTCr7J/EmxTRz5FGBo9FRXRv70fDuZOsZvdZgE+eci/sZxnJeNhj/YW
	ohqPxS5DaJVakSzYH4rLAGUXJP5+P/5Bfb+aqWaOoq33s1y5kX0YawTI/qw02eQnIOyWv9NQcCU
	FX2Q5eRTTCCbw0AeuErzfrxHZT4gT32ZTYEdYatDQUuDku00A4POZL4v6P5lCfGiYBTC9wctqut
	LFb/lPyKKAQHfaGVZoxApmoxV5PI0Hv3ZYUc083+I1oBfWlA==
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr59638645e9.18.1797536562372;
        Thu, 17 Dec 2026 11:42:42 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:41 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 3/6] platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s
Date: Thu, 17 Dec 2026 20:42:33 +0100
Message-ID: <20261217194236.15777-4-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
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

The keyboard backlight of the Huawei MateBook 16s (CREF-XX) is controlled
with the same \GLIV and \SLIV methods as the one of the MateBook X Pro
2020. Setting the level works in the same way (0, 2 and 4), but \GLIV
returns the level in percent (0, 50 and 100). With the existing code the
brightness would be read as 0, 25 and 50.

Add a quirk for reading the level in percent, and enable the keyboard
backlight for the MateBook 16s with it.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2 (was part of 2/5):
- Rebase on commit 9568b9489f9d ("platform/x86: huawei-wmi: Add keyboard
  backlight support"), which leaves only the quirk for the level in percent
  and the DMI entry
- Trailing comma in the DMI entry (Andy)

 drivers/platform/x86/huawei-wmi.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 7518d5faf3a4..849f0df585f8 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -49,6 +49,8 @@ enum {
 /* The EC stores the keyboard backlight level doubled: off/low/high = 0/2/4. */
 #define KBD_BACKLIGHT_MAX		2
 #define KBD_BACKLIGHT_STEP		2
+/* Some models return the level in percent instead: off/low/high = 0/50/100. */
+#define KBD_BACKLIGHT_PERCENT_STEP	50
 /* Level byte in the \GLIV result (KBLL) and in the \SLIV argument (SOCP) */
 #define KBD_BACKLIGHT_GET_LEVEL_OFFSET	2
 #define KBD_BACKLIGHT_SET_LEVEL_OFFSET	2
@@ -63,6 +65,7 @@ struct quirk_entry {
 	bool ec_micmute:1;
 	bool report_brightness:1;
 	bool kbd_backlight:1;
+	bool kbd_backlight_percent:1;
 };
 
 static struct quirk_entry *quirks;
@@ -144,6 +147,11 @@ static struct quirk_entry quirk_kbd_backlight = {
 	.kbd_backlight = true,
 };
 
+static struct quirk_entry quirk_matebook_16s = {
+	.kbd_backlight = true,
+	.kbd_backlight_percent = true,
+};
+
 static const struct dmi_system_id huawei_quirks[] = {
 	{
 		.callback = dmi_matched,
@@ -172,6 +180,15 @@ static const struct dmi_system_id huawei_quirks[] = {
 		},
 		.driver_data = &quirk_kbd_backlight
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Huawei MateBook 16s",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+		.driver_data = &quirk_matebook_16s,
+	},
 	{  }
 };
 
@@ -358,6 +375,9 @@ static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led
 	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret)))
 		return 0;
 
+	if (quirks && quirks->kbd_backlight_percent)
+		return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_PERCENT_STEP;
+
 	return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_STEP;
 }
 
-- 
2.56.1

