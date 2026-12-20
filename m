Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778993;
	b=xSCfc02raDwMD0/WOY1WM1zHuN96d4tWH3o3wOl8QyR5CKGIveLDmzKkjrMSqIgF6Q9F
	 Y6WO4v5+NtiQ0EKnp2iHkFwiOFOREwDPd9GQWhIwgxkgHP3liGtuErbBM8KtqO3edS4DA
	 dsKYed1HsRnvD6wr0pBSTsRfjW/v/z7fFxPlnYtFK2PPO7ykhUdyjk4GNMdVSb8FzLjnz
	 PGmuNmB1rHuSOCuWNHxCNIEpq1OpH8sJK+uzPzN3C7cNVZuVv9/MCttqlvOmDo8QhjYai
	 jzFSfz86WU+6Sl3txZr+dpazDBn1Qz+Kn1E1knQ7nC12fYoIYTJ3iJYjd7kxJJgwtFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
	b=VlleLtx9KQBZoofRkvbYKamt8AizOv8NhswpSeaFvlcRLCOv6g6DdLLZSXy9ID8W8w5Z
	 GR1Z2HlGQrZywCZxyaqJLS6lg6IAJfWQnfAm7L0mYSZWEInmhI7VkynjVQ5qKllOQuoV/
	 Stf0ad8KTwSPZTB1ZjgNBa9ZI2tJPdPWVTu+dxmZ4QttDAPEQBdnvvqYG1wGDZpegwZbI
	 33eM1qyYWi9rYx4Y/qiFxDwEuizhwsEshjRUj2g5SLse104JreeQNZgQE8ZOduBUE1Xbx
	 X10knC4jPvZ5HJpuRaLZNb/ep8KoWhPw1NYAHpLVZMsL0sSzvSIc5zGwvlxt5aBRQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4Du10Fr;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57DA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4Du10Fr
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so960587e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778992; x=1798383792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=Q4Du10FrvtzYoSReAb4ERIv9cCNINGJ8Zw4Yb2L2+LAZG1weukFYREUz8jEsToQkWl
         B0esiqZid/vIEgMb7TGRVzGWfpP4Gkf8tsN2K7Jremq6baIwSXKTgy237qMSfP7954qI
         5/4QoJRAgbVNWPPGSwAsL79G1c50DAeUpxpz9AtiBXONEqjdQ1+1rTZrgzkPir93R7sl
         gtkOwq2FbF9pz1yWbSdikPA4jDHbcnqob09HfAyHLmXMROajP9f5V4XXCeLbZuJaITFF
         Sosx0YhYfl1Yr+rEHNu3/MOpOPkM+yiSYqpBWhEG+Woc3Zp0Jwk1LTX3Wb/VzCGOEzcy
         0Akg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778992; x=1798383792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=kw4TRjiWhkXfSBcvIAtR2tgaoRv3fjQxtQuXzxM5df9PF6Q0jqmALPGC5EM3A+ai3C
         M/tt3sw1R/hmyWui5qNVQ9+9Ic35DNG6OAJP19aRzC2ePFBtCO5H7/Ufg02Ao4nTY8F/
         7aYgZzHMIcKpaBj8ATKA3gDfYmyDda8xJ8KJPeqhrlAyhlkCQaRolG3uBYXOlCog+ISD
         tt7x07aeBjUogGV6NKOkIJqw1pZE5wtF15hOl0NRa3BhJ2PtawL7p9OOas15+wGAKEMu
         No03J/MZg3pmc0qSpNftRsSvV7LLnLH+B5ofOfGlnCheSnQvwRhHuBbm7F/SLO5u09ov
         3DTA==
X-Forwarded-Encrypted: i=1; AL+hErFT+SqSyCJe+8fcMcZV4Cfj0OyD3ducuxYnxWoamsKDeKPu/uvESeDEbuA54YlJPIN0XSgkYhYSlGK3XZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD2YXHbKQnqMPL9D8w2MUQ9lPjA+OBOeWUuGSpp7zHjfL/1Nlc
	332/RJI9H3VDASmHxPD6tHsNKAy6eNQ4ymreonWV5nWK9qNxLb8JOTQh6kht6JIigio=
X-Gm-Gg: AZFdTZchRn51fJXEKSFORuppKcLER3SNHvmoSyPmd8k1G1ccqY/OW+T4DTxpkif9zk7
	bRnPVWJ+Lr0kvxquE2rN8fPbWxfZbhzKXxaMe6wzN/ur8y180oJJsDaaICVOVaH6fRxQaluBXRG
	5b4NFBxeGJijWbgGGpFYMaveScYwzD25APlnfgD3mAHBiYXSoFkGCaWWsCFFhBEyv9z5q019nVs
	qwnHbW0asCQwL2oXiWMKm6+2e3vyZ3dDpQuZ0ZJfQsxrgCNSKkZECPgJBmHgH5AEQm+tPfkZDly
	+MICYaEbLbyeJhhs5VkAfCBKDBIy6g4BNOV2NceLjkk8wQJozpJepaWuYZOBGnRwcXsPZDfkzhq
	qh1mwy8pMs3+wlvCmPHvt1/NHfWhFMIfVahs4WCNkDxy9gVN8JBNr9PyG/BBBoaEf69H4NyzPi0
	gZdG03aJOqt7TPRuYLlf5iOVIsb5eYtsSnZt8uzv3O+60/mo6Q4IDiGnubDwn+lDNvFxMATX84l
	LvF1MBVlkTvWbaztWlC5UqQ2SD+y3pasPiMD9ImcJWCzbl4UklAglju6GwMir+u3nGqqgYTKGQa
	sPZ5AhvOSKnaPe1S4BP9eNtUZd3Q9x2uH38JffyEO+w4PbTGGzARrTotmZ1YFjYT/Jqti10z2W2
	UsMGK+qiq2QbcNyh+D0LWs9MW1H+kTTqr2rEWS6z07rkoF4bHG66vHGzww7vvOcPjAXOz7N6mpJ
	yCsFjdvZ0rH2VxNSikGKkcnw==
X-Received: by 2002:a05:6122:e250:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f1d8991160mr1444757e0c.19.1797778991872;
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:07 +0000
Message-ID: <20261220150110.17055-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx_init_revision_from_anatop(), if either of_iomap() call for
anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
warning and execution continues directly into readl_relaxed(), causing
a NULL pointer dereference.

Release the device node reference and return early if anatop_base fails
to map, and skip reading SRC_SBMR2 if src_base fails to map.

Fixes: 7006ba24c263 ("ARM: imx: do not use regmap_read for ANADIG_DIGPROG")
Fixes: c90dec00cc84 ("ARM: imx: add i.mx6ulz msl support")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

 arch/arm/mach-imx/anatop.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-imx/anatop.c b/arch/arm/mach-imx/anatop.c
index 7bb47eb3f..dc162f7e6 100644
--- a/arch/arm/mach-imx/anatop.c
+++ b/arch/arm/mach-imx/anatop.c
@@ -102,7 +102,10 @@ void __init imx_init_revision_from_anatop(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx6q-anatop");
 	anatop_base = of_iomap(np, 0);
-	WARN_ON(!anatop_base);
+	if (WARN_ON(!anatop_base)) {
+		of_node_put(np);
+		return;
+	}
 	if (of_device_is_compatible(np, "fsl,imx6sl-anatop"))
 		offset = ANADIG_DIGPROG_IMX6SL;
 	if (of_device_is_compatible(np, "fsl,imx7d-anatop"))
@@ -138,14 +141,15 @@ void __init imx_init_revision_from_anatop(void)
 						 "fsl,imx6ul-src");
 			src_base = of_iomap(src_np, 0);
 			of_node_put(src_np);
-			WARN_ON(!src_base);
-			sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
-			iounmap(src_base);
-
-			/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
-			if (sbmr2 & (1 << 6)) {
-				digprog &= ~(0xff << 16);
-				digprog |= (MXC_CPU_IMX6ULZ << 16);
+			if (!WARN_ON(!src_base)) {
+				sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
+				iounmap(src_base);
+
+				/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
+				if (sbmr2 & (1 << 6)) {
+					digprog &= ~(0xff << 16);
+					digprog |= (MXC_CPU_IMX6ULZ << 16);
+				}
 			}
 		}
 	}
-- 
2.43.0
