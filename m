Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468716;
	b=b+/vF+PQ7tJxfrHpiQmHvTT+WssoDHeCgnMogfqG32rGPfHnauMuF77ppBnqa9g30fVG
	 xRVII5rcQwQgTHB7hhAY0J3Fuur2h66hd5gME4wLjbX/9nnZNfqX7mWzkoS48V0NVY+3F
	 hpy10y/MxLvqqMxUPsm9ZQUTkyWqtTwjlI8rMGvUn/GlP16ZABBxP4y+ZRwGoqubb9Dy+
	 7e8doW/JeiryStGEIIYkm8SKIovPT0ueqt4FfHWykzd85WiPORlv7FBEPn03oCWGsn7TT
	 uTf/DMQKoWAsz+Q7C1f9LB4h/UXtP+AwLHRTMxb6Zc5DlK9qWOZs3vbBnOaUuFPlQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
	b=ScdaMv0aYsiX2/GqO8Yso2/nT+d7V3ufGlllcuH0ZaSndkcAgKaikSImAAjm0p0GLpdn
	 7xB6GZ7bi2knvTOFPMCPF1wvw+U51htXOQdNJsXbBVhhRpaBpdULST46hr2rugMj0vMZA
	 paHoqpe+mNUwpUwqN+uBCiFcZwyW7oa2kNLGOXxPYtkK8l38YWHFFxdyg3aI+14LBms4O
	 SZuQVR+DQvUDbAJxsR6dzWDIb91QaBKqsNGYKENGpBMFwnzKyzjgV5S6GP+fwa/5fssB8
	 GCiFAFoNr92/dhN3mGdZ1nFFK8zCjL1Wzl4hMVWh+hirbgQBuER/aEOsNkfPv+85fgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IQ/2zd1F";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C130606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C130606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ/2zd1F
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so39450885e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468715; x=1799073515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
        b=IQ/2zd1Ffk1gVwloZxP0TJH38aRPeheuH6h2yOcsjGVvltfmDnKszM1lJM0GLuN2Oc
         LraQNm4t9OLqScnRQHT/IapxwPtkjUY0Dx83kH8emQEBGoprJfE6vgBn9FyZKOO6oSl0
         v/FLlOo3YM4qg3HAvPwJtLESnbyH6arCzbLIedFI5xUCRMli/j08dL0odlCS4Kvw0JKO
         rZMeOkYKYydASABYUoAlIiTZLGbFXkjdTKRWDH+7kKbYByUUHnGwyUyHV39Qa+1CHxpc
         E4aa3sRp4LjwZ+8Vx0F/gqRcnH2O6p39gtmiG1IX9FzzSoGCGguHra7Oir6A3jAxMpXa
         arDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468715; x=1799073515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9lB6tV1heitehrCfmGgJumd8tItnUdNSh6cWTiaKHY=;
        b=ePXXTMwPw3lmFHSfsY+pPYk+MCtOMzhIfZ0XfThrZ6l/G5Z6d83AAvT28N/0OlyOtK
         rOkptyxmg0AZMM+IgM7Xks9KBar+HYnTATLaQfFx1Q+y3ypLG/6s1Yr2hfOzgc5eSXUo
         poKQI8A8s2e9LVHAsURx319lfpY70IRbfG1AYMNZetOhbbjUJLZsJBYuHam7Up0bxGHG
         8O286qrQf8U6pTiggk+hYf27bFU7GgN6+covHzmahS7WSEwnAj41pf6TT5FICzPCMAiC
         HXqnT3dtzG/p/kqUu5LT82F+DrL8k6jyuSf+BGWL+lXyMDlpDWVXyMid8cv0eEl6+LxK
         xCRA==
X-Forwarded-Encrypted: i=1; AL+hErHC1HYiQ8xW/+mxL3t2BfMgxkRMvUrDMlHd0i0GvvUA9J8f6SZ+aF6KFCoYEzfHyBIxanRMKivbtuWR8j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAsrQoue7u/W1rHvEAwl5PihUSPxtrobatysG5D+Szoui1Wtic
	t2YpyG7uiUAPDyeewYZOnbwyBOHVIdeGlsaL5t0dd6TjE/u3r/wylEp4
X-Gm-Gg: AZFdTZeYoX5wsh9PlVIdUSB249R0+cDSEPU3ImVhUkXEL/sYrBAqqPqFJsJlIcrd7Wq
	rpn4LtBKiT/A4mtT+WQjAjHUdcjKdhrLA2pnTWppJqgsRVzLCFdvE20y8QP2jU2tWeqy/bpqoBJ
	r12/ofCx+GMJP/ziHCdHmX8ajmAy65HNNLm+QdLitqtm/4K+GYoiz3sns0XYoBxqEwZVlW2p6aK
	/5NO3zqmXqctNW/2n1J3fSqAEE0U0d/2/zdM21dRHd9UxZj1YUMFVSnx1L64aJplj34U+UXpkWF
	sClyP7bmgthc3JQx3tmBPexf6z2bTExaaQy3rS0RIL3yrEhMM6DpSubcI+ovYnSBpMi5K3EuRV7
	OcxctbuJP6OM5IM6m2wrDhbrL75jNrF1XhKnw6vuv69srNW25tJc1rWp4nx7j/29syGdpMzbLxx
	k31TK1b/u4y7nnYiEpvXC/tkkbdA52RwUyxg824mTS40Qb0oNPQCzNcCUPuhFey0TQbXgDGG/Zq
	aSL4eyw8YIe2JRDFmbUYZsWvMbpXIiPfY0TsFQgmMavZCJ6+IfJ0/vy7jGve2dJOaxe46liVKxm
	6WdCGW0YsGHavR2gwawi26Sul/0skdMbFPg1SG+q/zTvl8GMdbbYyJuG5O37kqmyh5dkCabptCD
	bcdO8hPi+WP8hJNqZ0lyoOn8HJbXfeBEY3fPSoDI+1lg5BU5gYwU0GfBc1m590YDineJ+sh7Fds
	2VqaLl/phmBpOqiM2AJsnl7ZAAS++vtDTVHzQxbxr1zeJq/oriTEDzGVo=
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr283737335e9.14.1798468714556;
        Mon, 28 Dec 2026 06:38:34 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm33165414f8f.43.2026.12.28.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:34 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 2/2] hwmon: (yogafan) Add support for additional Lenovo LOQ and Legion laptops
Date: Mon, 28 Dec 2026 15:38:31 +0100
Message-ID: <20261228143831.1546358-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <MSG_ID_0>
References: <MSG_ID_0>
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

Add DMI quirks and documentation for five dual-fan Lenovo LOQ and Legion
laptops based on ACPI DSDT/SSDT dumps from linuxhw/ACPI and
LenovoLegionLinux, cross-checked against hardware manuals/teardowns:

- LOQ 15IRH8 (82XV): 2 fans, 8-bit x100 (PC00.LPCB.EC0.FA1S/FA2S)
- Legion 5 15ARH05H (82B1): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)
- Legion 5 Pro 16ACH6 (82JS): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)
- Legion Pro 5 16ARX8 / Legion R9000P ARX8 (82WM): 2 fans, 8-bit x100
  (PCI0.LPC0.EC0.FANS/FA2S)
- Legion 7 15ASH11 (83V9): 2 fans, 8-bit x100 (PCI0.LPC0.EC0.FANS/FA2S)

All entries reuse existing yogafan_config structures and are placed
ahead of the generic Lenovo Legion entry.

Signed-off-by: Sergio Melas <sergiomelas@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 17 ++++++++++++
 drivers/hwmon/yogafan.c         | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index 73856a2ef..bf24089bc 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -120,6 +120,12 @@ immediately to ensure the user knows the fan has stopped.
  81JS           | YOGA 730-15IWL      | 0x06      | \_SB.PCI0.LPCB.EC0.ERPM        |  8-bit | 100
  83HM           | Yoga Slim 7 15ILL9  | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   | 16-bit | 1
  83L0           | Yoga Pro 9 16IAH10  | 0x5A4     | \_SB.PC00.LPCB.H_EC.FANS/FA2S  | 16-bit | 1
+ 82XV           | LOQ 15IRH8          | 0x104/137 | \_SB.PC00.LPCB.EC0.FA1S/FA2S   |  8-bit | 100
+ 82B1           | Legion 5 15ARH05H   | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82JS           | Legion 5 Pro 16ACH6 | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82WM           | Legion Pro 5 16ARX8 | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82WM           | Legion R9000P ARX8  | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 83V9           | Legion 7 15ASH11    | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  *Legacy*       | Pre-2020 Models     | 0x06      | \_SB.PCI0.LPC.EC.FAN0          |  8-bit | 100
  -------------------------------------------------------------------------------------------------------
 
@@ -188,3 +194,14 @@ Contributors & DSDT Providers:
 - **Lassebq** (YOGA 730-15IWL - 81JS)
 - **msourada** (Yoga Slim 7 15ILL9 - 83HM)
 - **geniusss87** (Yoga Pro 9 16IAH10 - 83L0)
+- **derekhilborn-sketch** (Yoga 740-15IML - 81TD)
+- **repinger** (IdeaPad Pro 5 14IRH8 - 83AL)
+- **Elsensee** (IdeaPad Slim 5 15ARP10 - 83J3)
+- **fakasheh** (IdeaPad Slim 5 16AHP9 - 83DD)
+- **Magniquick** (Yoga Pro 7 14IAH10 - 83KF)
+- **Navon John Lukose** (Yoga Pro 7 14IAH10 - 83KF)
+- **kennysgithub** (Yoga 9 2-in-1 14ILL10 - 83LC)
+- **LI-JIA-EN** (Yoga 9 2-in-1 14ILL10 - 83LC)
+- **crabsgit** (Yoga 6 13ABR8 - 83B2)
+- **magnificar** (Yoga Slim 7 14IMH9 - 83GM)
+- **dels07** (IdeaPad Pro 5 14IMH9 - 83D2)
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 0dcd8d07b..9fcea72eb 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -379,6 +379,54 @@ static const struct dmi_system_id yogafan_quirks[] = {
 		},
 		.driver_data = (void *)&yoga_8bit_fans_cfg,
 	},
+	{
+		.ident = "Lenovo LOQ 15IRH8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "LOQ 15IRH8"),
+		},
+		.driver_data = (void *)&loq_15iax9_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 5 15ARH05H",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 5 15ARH05H"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 5 Pro 16ACH6",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 5 Pro 16ACH6"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion Pro 5 16ARX8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion Pro 5 16ARX8"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion R9000P ARX8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion R9000P ARX8"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
+	{
+		.ident = "Lenovo Legion 7 15ASH11",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion 7 15ASH11"),
+		},
+		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+	},
 	{
 		.ident = "Lenovo Yoga Pro 9 16IMH9 (83DN)",
 		.matches = {
-- 
2.55.0

