Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098998;
	b=VqVw8FTDt+GW7rqd+Icc5sb9f3y7saozn+vsIDjobIyzxKLnFVyi0YTuhwYo3uSy+Bni
	 Tdfkl2TiK/kJ/i+nUY1mOfupe6vf9PWsQgAg2BKfwDDVkrAHxUa/bm44F8K+G2fL9KLrk
	 aFHrze0SYkKx7C6jNW0diZyTVKHAJtZcCew2r8djkxvBZpAl23m309x75XYvwGfaEECcT
	 nOvDyq7UyTUDYc6roX4xHhHxtRihe4GjXsffTBC4VMIPuwNazZrDeRev7ocGWdF8UETaB
	 +vTg8NVzIXhf6KDHjn5S5K5bXYKRiknFPr3nzk7gPXo8xTM5f4VmQwfwhoxXirPFm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
	b=eEe5CI49OhVOurcA4ebxv9sCSnZJL0Bl6KBS2feUNuGs//QjMoB587SN/GYitVn2cICi
	 DJ/QXZdHHfIyacw1uHS5DZ5lNa9H1qyLuHYeDMWWWlfUxlyG8/zmVTeQAjQhzk6azZB6Z
	 H4A+u5JIGDnVDFVWjk9d82tKTEw5MfI4Rp4qlQTXiuijV9Fkj1St6hWjUCTpB0iEaQB32
	 nBKwIDHLeW6eqlASk8bMVQEcZsBao7cP8Fk2Ocu9UoiNRmvg7vrpapjVPqd4+5zBDp4hl
	 H3/MILRVmDKN7EkN6vjz5N8zPJ3MwhBFwpsvSgfP7vPHT8coeKAmdDSwovHCc5YgfmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDiKxAN8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C96606A685
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C96606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDiKxAN8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so53224585e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098996; x=1796703796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
        b=YDiKxAN8SknXUEVNzYMn056bcrxsAEFz4rm6VlJO4L51aYWiEXId/smUHfYLKBIunm
         v/AP6x+HTu7zzRlXlHMQHwpXVG19uuSWPCATMl00QgC4NJNzcypLxOmZL2tdxt8tE2Z3
         Z8S7saZtwFL4YgnmNwbdNjVTU8wBnT5LYjdxydCHpMU0LuaHmTDzz/20luRFjvVg5rRK
         QdwH/+MK4OnFVKKHR7psRHtdBmSAwrAj6bDOCYXyGbGX2X77dLrr3cTU9L1c8CEtFOWQ
         0N0PaA+E1AYc/PKhmmgOJYVTgMWO0Gb23Nu7WUfvfrN9CeoVMrDxbV0azvSP+UOZWr3t
         QPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098996; x=1796703796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5PurNfiTBDnGzTOBcuLW8y+lyw3x611SDQJP8nM0p0=;
        b=FaZuvDNceTlOAi3vnSUNKaTZTg947p+2si8WWOl4ylNyUEMWW0fjP1siDOCAf1xYQb
         V39BgAkwCXMWa2SN1zjZhZ41WsZpABpF6zSCic/pJGXTr5rNER1Y2xCGik5Ce4p1UBLq
         pCR0CzbyDl5ai3aR/44RJjHMph3Pepq79ogDiQ+dYg+zbtz6i5nuC+WqKG/ofH0wgW14
         Zbk5kdBxOsPaYn7Wg8DLllX0DqRW0MkXF8TWxdMtXLj/nmS6fi21f0qdM1YVvZ9T6obS
         AonBr9ikY6pT5vOWX23gvSQyqFDjD+uHFi5bilVw5Zgpc9PW7GXq1NR8DU7DM832CCTS
         YUFA==
X-Forwarded-Encrypted: i=1; AL+hErEUimjZtwzC7tb1cFuBAenNVqPbLCGWQz2b8b+k23hcjIR3n52/NdAMED0mW0TA4G9XULKTdB8BdM/35Nc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V1rAQwzrvUhapS1/30BdQr5PD4qN9JfUAmtGjv6xl8kbk7/aW
	eKm0X9KwLRuXo+gkxc1GsDdgQMCy1DJraUEKM0fKLsoGI9jf0MosVfSt
X-Gm-Gg: AZFdTZdugVvkoDn+vkIJ+BT3xsCFdQPgoOdLNaYx4vn0u6VO8bUU50A0g6LZQjF6LxL
	fwLO4GWQA9yg3fWyMW4loyjRbe/3lmRY50NqutsiKK1gCO2XjVu7X3lzD69ZM8qDCFxLMiJsGZU
	Bgrg7f4+LJZ1KblHJhD3vhnJfgtAX2wniwuH3UxObVlTIR+Ni8u+CKYTRJIr3L0KWNXd0oKOueN
	WLZRmekNayjL8Xo5vf6Yl8fXroE7IF9lm1uLCD7pcBo3Lv3LBC9VnmxIBD/aCiuiMStLEjy1nEo
	5O41HDVhww55ugJL5Dg9jia2Up4wKygzC5F9GYQvB7m2rkRyBoVCVgwNg7bLOzRsyCkVioZlNsi
	RnuYq+jQ19MeZmMAY5jz0OIcGbz5IZe7LqJaezzkdjyys6zLNdmyUdPqkGQzp1iA9uvcu7dejDC
	MjLmv5GnmPtARlEayviXkNyB8y9aClzV7swc/VZLy8TBmikTi6u0I1evUWSvLID5cRT0+GQb1Ve
	xAh+x8SHtXzrJxXUAl00LKkF5Acjjvv5r9k7QOuHxPfUTZOgV7DEyNoarbqj4bYrAmSvOlTvD6N
	05ZUbP1JpUA9HAvqBevLA6+YhBUXNAgfGGXmQ30QQLWTrfg75a75DsXwDU56CJa2jXoFJ/nSQ5k
	=
X-Received: by 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr749696085e9.19.1796098996148;
        Mon, 30 Nov 2026 20:23:16 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm266360845e9.13.2026.11.30.20.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:23:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH 2/2] MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX
Date: Tue,  1 Dec 2026 04:23:12 +0000
Message-ID: <20261201042313.3010724-3-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201042313.3010724-1-orgads@gmail.com>
References: <20261201042313.3010724-1-orgads@gmail.com>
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

octeon_prune_device_tree() decides from the chip model how many
management ports (MIX), I2C buses (TWSI) and MDIO buses (SMI) of the
built-in device tree to keep. CN66XX has two of each, like CN63XX, but
the three model lists name only CN63XX. On a CN66XX the prune deletes
mix0, mix1, twsi1 and smi1, so /dev/i2c-1 and the second MDIO bus are
gone and no management port is probed.

The vendor SDK kernel registered two MIX ports and two MDIO buses on all
OCTEON II parts and two TWSI buses on CN63XX and CN66XX.

Add CN66XX to the three lists.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel: both TWSI and
both SMI buses probe, /dev/i2c-1 is back, and mgmt0 and mgmt1 exist.
A CN6335 (CN63XX) board is unchanged.

Applies to torvalds/master and mips-next, where this file is the same.
An LLM helped write this patch.

 arch/mips/cavium-octeon/octeon-platform.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/octeon-platform.c b/arch/mips/cavium-octeon/octeon-platform.c
index f53c983..37313dd 100644
--- a/arch/mips/cavium-octeon/octeon-platform.c
+++ b/arch/mips/cavium-octeon/octeon-platform.c
@@ -785,7 +785,8 @@ int __init octeon_prune_device_tree(void)
 		return -EINVAL;
 	}
 
-	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX))
 		max_port = 2;
 	else if (OCTEON_IS_MODEL(OCTEON_CN56XX) || OCTEON_IS_MODEL(OCTEON_CN68XX))
 		max_port = 1;
@@ -831,6 +832,7 @@ int __init octeon_prune_device_tree(void)
 	/* I2C */
 	if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN68XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
@@ -863,6 +865,7 @@ int __init octeon_prune_device_tree(void)
 		max_port = 4;
 	else if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
 	else
-- 
2.47.0

