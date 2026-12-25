Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231613;
	b=hlMyQlPc8lfjU1BLPutB4NRJU6uizx6vS5CTr1AiQdIEV4sKrs0nl4zJ8jRKU6Fni5E+
	 IMONfVWMMf9DkDx514kS0GVlUkCgm8DSIhrKjy6OQooXL9uBPH4918HiOpYkmU7ibhRKc
	 IEe88TNFYDZTFMYcKz8q5ovcH52Ybdo2UnYEwsXnWc4mf7AzNaYPewEpwj6gfRF3eLWPO
	 uurIUMB+VI2fx37GqBTnh3ygcDwlPR8IB3xw6JuIzvU598Rsc9kaiJA7ahND9aKjOKwal
	 H7h2JTKuBXMWy1YSdkQkHO5jqBuJJ2AKfz0ysBKZQj9/WmAm0yjX3e1phUEv0pgVgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
	b=QIPSQi4DXMWuKhc4bN6dUHdOu1VqZdRVcw9Y5TdOyHjOyeGphjrUyvDepgLWW6PZ98+W
	 iThTAdy6K0xl/xgLhiM9nu1bPRH/Pb60kuinIm1Sf0WqGPXwsVIIvpCPOr5xTBeIa8gc0
	 34Lo5FYrMhYB2kRr5Gvshqe9XuF/6iffcEY0nEDDfPvqs4O7z+jorRq0sxvqjvowlYKg4
	 kXW7V6SQ6WbmKKioYab6fTbp1pMN+6coUrQAR5trdQcYIa0zek9cl4bjgEGPEfxKfmHKd
	 7axL7ojyuNlftFCtCaIFcf7HAG0g2Mq8gMgGLOwsBWKppHWN8lCnhyCmSaLdqlNThcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7tsWLP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0104C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0104C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7tsWLP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so26788695e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231611; x=1798836411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
        b=FW7tsWLPbu5uXCmudZzrmphUzjKXewmL7941aPUnkE/KEVfgMWOwIXRdPv8AMpCMcG
         oQbPAn5dyll39X5uGyKiXHOwlU92LT+tIXhnoWo3MTov4DXsZGPBBvo7YhxU+N9d0lj8
         kFD1m4cwieyJGxk81FEK1Vj75v1yucSBK0o5/frmGe8VOeYXkbjUx4HRWJMyagJooqkq
         Yv6jiyPuWHBei/twIGJf0DNUT2xj40oIDD4Ziee6tXYqVVQdwwmIkVzYOkWrgUkya08D
         KuR8U8s+TjVtDLG3RBf67eDfZGZgdiQeiVVOb2d1Z/VbSf5mf9Uc2fUHpve0HKAGeiWS
         pcvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231611; x=1798836411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
        b=P5XRjHLek+74mzbx/LMdkD1jvPA5iyNinTzT+j6Uk0ejjvePJ0jTsIvFiRkyTeT5Qt
         N6zNfUbc6ilUHf9CvgRP5eP1XL7oQXS2pimen94uCzbnAcEcr7t7RQt+aRlgG4lUSjMW
         ukMYZUzeLffgF2RQs7Ly7ASat/oi+DUs8anL+p2qwnkWt4B/mVzhBmgSRDGbAiSDskDN
         ISZvv3jS5GuiwkmrfaK9DwPeHZx23+MwE2hN9FzDzHL0Z1/BoM6wFVxJ1pxnfcsh9QVP
         6dLL/7oB3gICQr3vWu+/CJ8wHVQohli6AUtznyxT/2Z3u0HtmUKx5r7bS39hTlhkO5Fu
         553w==
X-Forwarded-Encrypted: i=1; AL+hErEQuMPV7k21VwEf6n4ytc3QDOhuqo4qbIZxpJsaE9d2Ga1XtEiKhihhDkqV7EE4rxuQZyIqswF1WIhdKMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKMfdYlL1b9wgZhec9xvN4pwtbZnuwVYq756hhSbz8VMeelWpJ
	JOAoYURvz3wMUb++BsJjfdevOT24kgbNKJpyqUlmYzWMsIZou25x9FsYmXtY1MTmyl4Jkw==
X-Gm-Gg: AZFdTZe8zh4MA44CX2Z7MeQBiZ0eToz7TN+aKP5SQjztgUno+KhdKcCDpKcxHvI7kYL
	3IT4VlFN48W3BpioNbvWuPnJ4PJKxLQyt7Zjx0nazUpyjUnnWZcdQ7Tt55Nn1g+nLnTk2DUvFOx
	1QPzhosvlF8sb8P/taHcLLuEJXhatZLXWlQsIo+fzsa3911ZrDhfqaBIyqlUQl52NWisF2+Ioue
	kp+g/hum48wO0Mkf4CpPUrMJBedntwJuRV9RYMQHank2umHYohH21FXegzPQnkR6QPrNM++W5XD
	HeevXp5ededp1dnbFZMwrjctVU8ZKue3gtF1og28nY3bpt9HXiDjPhdfilqSUimCJInCskBXSQ5
	HliVBghRtF1yG/qbXZpQMwojbE7nXlswrQnVzA3+X2asFdhVNUr+v7auI8gClM56vQU3xU8C6n7
	sXYTs7lU830/kGLnTeMJ3HLlZMNbbqe21yrt3oOBMK1TMV52tGiRQbzJJXBeyhpWC043hZjnG22
	ituBT3iemPR/4XVPV/XLnPN57GrEvo9yjYPb3j5YweYuP2tUGlAl+/scEsQDJILdwB1kW35pn4u
	ZIfyS6Dihrm4uHW5Fa18OUl0KT+6lYK5Wrfjr34qSeZlZB+jKL2SCjRTG6QCJAS5HM9I5MMo8SN
	O9yOoeae+7Wc1RzuMau75P2pbIPc=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr195406365e9.31.1798231611237;
        Fri, 25 Dec 2026 12:46:51 -0800 (PST)
Received: from hp-omnibook-14t-fm000 ([2.176.23.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm517434495e9.11.2026.12.25.12.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:46:51 -0800 (PST)
From: Alireza Ahani <alirezaahani1386@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alireza Ahani <alirezaahani1386@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add HP OmniBook X Flip 14-fm0xxx and use SBCO mode 0x04 for auto
Date: Sat, 26 Dec 2026 00:16:46 +0330
Message-ID: <20261225204646.762103-1-alirezaahani1386@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On the HP OmniBook X Flip 14-fm0xxx (board vendor "HP", board name
"8D9F", BIOS F.20), the firmware implements HP WMI 0x2B (\GBCO / \SBCO)
with:

  - mode 0x05 (inhibit-charge): writes EC OCMD 0x51 = 0x81,
    OCMD 0x58 = 0x80, BCCO = 1
  - mode 0x00 (current HPWMI_CHARGE_MODE_AUTO): writes EC OCMD 0x51 = 0x81,
    OCMD 0x50 = 0x81, BCCO = 0 (does NOT reset OCMD 0x58)
  - mode 0x04: writes EC OCMD 0x51 = 0x81, OCMD 0x50 = 0x81,
    OCMD 0x58 = 0x81, BCCO = 0

Because mode 0x00 does not clear OCMD 0x58, writing "auto" after
"inhibit-charge" (0x05) leaves the battery stuck in "Not charging"
(power_now = 0 uW) on board 8D9F. Mode 0x04 is a strict superset of mode
0x00 that also clears OCMD 0x58 and cleanly resumes charging without
reconnecting AC.

Switch HPWMI_CHARGE_MODE_AUTO to 0x04 and add board 8D9F to
hp_wmi_charge_control_quirks.

Tested on HP OmniBook X Flip Laptop 14t-fm000 (board 8D9F, BIOS F.20):
  - GBCO initial read returned 0x00
  - inhibit-charge (0x05) -> BAT0/status = "Not charging", power_now = 0 uW
  - auto (0x00) -> remained "Not charging", power_now = 0 uW
  - auto (0x04) -> cleanly resumed "Charging" (~27 W) without replugging AC
  - force-discharge (0x02) -> BAT0/status = "Discharging"

Signed-off-by: Alireza Ahani <alirezaahani1386@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 111111111111..222222222222 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -593,7 +593,7 @@
  * GBCO returns literal status values in bits 7:0.
  */
 #define HPWMI_CHARGE_MODE_MASK			GENMASK(15, 8)
-#define HPWMI_CHARGE_MODE_AUTO			0x00
+#define HPWMI_CHARGE_MODE_AUTO			0x04
 #define HPWMI_CHARGE_MODE_FORCE_DISCHARGE	0x02
 #define HPWMI_CHARGE_MODE_INHIBIT		0x05
 
@@ -715,6 +715,13 @@ static const struct dmi_system_id hp_wmi_charge_control_quirks[] __initconst = {
 			DMI_MATCH(DMI_BOARD_NAME, "8E3B"),
 		},
 	},
+	{
+		/* HP OmniBook X Flip 14-fm0xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D9F"),
+		},
+	},
 	{}
 };
 #endif
-- 
2.48.1
