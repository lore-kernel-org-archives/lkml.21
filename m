Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790002;
	b=dcuRfOY0E6psV9P2stm2tdydXWpUCYWnfz1EyNapBkeVbyZCy6DW8Mdprh0PtIHHtjky
	 +ljWTG8O6EjiuX63Hha6dKTJc/7MlCrJ/5FLdlSDqcLhlBpBexQu6a/7guyku4RoJLxXy
	 E04ysW3Fu8eO2/xDWEBUxnOhIDNkbDjX7Ep3c5e/I9hcqItung/gzvQbgUV176huoZant
	 xmYfwK35ZkiT+LARX6cCHr2xQjnglVJZ8SYx9No79lTW1yyCU+C+yjwWaYo1zYu+y/YIP
	 9Y4hSTIH5WOTR0IqNunL7pxDPhqxGfx63K2TEEtWyz4ImSeKn1cr43Q1xvb7o/mpCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=An/ohnzk3whcBfCAqUJas3yqbOJfaj+rsLr+91V5Hz8=;
	b=Ss5hV30SXwwO+ydKdvyYyLqRhBqu6dYU+A/cKxcwzKgragdVFuDqF1Y3mpWL8K/caUei
	 ZdixxomBwgBehY0RhKuhtrdzIkJWVJRLGH74dfrdHHXj2g4/U2lWP2gay8pyyljMVhiQX
	 2+pqSFbwstR7WMHzTlJ4bwRkFtBHhg2Vu86+vD6ahwBGfL2AYLSFat5SW5xeuYtE5Uhq5
	 okWXR3GV3xs8HkxlTjnqFeIqGLQ1keALey1gk9Fi6mW/HJmUyifO2HzUo53l0sFSHT09k
	 8VS0G76xijDpdlY6zwSieMIaUc8xaE4tDPu0whhZCcn18EbPv1D9ky7oHC16eJaHUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlaFJns8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1A9606A680
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1A9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlaFJns8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso18710395e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790000; x=1798394800; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An/ohnzk3whcBfCAqUJas3yqbOJfaj+rsLr+91V5Hz8=;
        b=XlaFJns80UTZyOzMJqa+szBoiISstegP0CTllNgXvYKxjWy5zT7/XkVhVJJiuAVI9x
         NhetI9eU8vR6Obo37Ec0cVEvOOa0s+v6AC+Fjbazx+8gqLhRLdPP0faR3xwqQKJh2j6l
         mcjpd6yodnHqznXWXZsVD93WO5iUap9HJZjj1EHiF6vqVZMFekdTGVUCX0ldgZlKWvRi
         r+WQb0/GhUFC827ahUV0yyK2ybxgYIITnEKDT/ekK+vNu7Nje99isX7SDu7IVWssxX9/
         TXlG8mLODmNf9wVDID0NUFsfa/nrf8i7clbclRqoJ3rOKw+oVyKSJmY6bdQTBSoM4nXo
         sXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790000; x=1798394800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=An/ohnzk3whcBfCAqUJas3yqbOJfaj+rsLr+91V5Hz8=;
        b=CNQtgP7MMVtjBWlh6aroWZ9ZBJ+U5i774QkXFc8vSMYuLFu5ZMBvjEttz3wVIsVGF4
         mwcc1u1qZuiIUKHUOc5pSjT2hZ5QMfUAIWWlPvxIGPsTHXpsfpEx0CjITzJsLIaHhubO
         y+VmIr/Ulvvbg9tu+7v1+qjxn8KLp3Z0BwSLPGCflJaIAy2rfv75KsHs6RMHMIMveVp1
         CGsHfhdSUwmKTD7JInY2HyZAIdpDh7LQNje1HUIoaXQ4EtoF3IJ2coU4hlqQ6UONa+N1
         IMd83FfHGrPuMp378iL3YamOlaA3t8jaQH8+qniaNJiFI411EafHSZhcWWyy632TyWPg
         YWTQ==
X-Forwarded-Encrypted: i=1; AL+hErEnc/yrIzhfLd+jE7TtOWeTG/hfgHDNTzTBIgelhS4ooUmYg8cOxSDeP/pDjDpQfynDOg05ZpJ370mKrdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFAuvg9/64HK2rxwht+iarJ59rvQ3ITUxbtg6qZiKqSlfs/jUI
	AsnAw96pnx/dPF/kAKr5AMs/vn3TQvDz0Nl/2s1TDCIVJDKc474fKBDr
X-Gm-Gg: AZFdTZeVbGgI+NEcwa1Gqyx67XTz8Jx6cvdYtlP/guv0QoyKX1lAnzh92JGUdBvuJ6F
	xFnBJzqnI079A4kiEPOtIU3jL+slpC+Y/E3QIdztYpRw2UBRh1FvgsxKHYkYzT+xMM9keu5BKj+
	dknwT1FdR9bCtftwmVnaO6m6irNctnceFRvkAEub50JAsIM7hdVchOF3qkQcNCh11izPyKX5jEQ
	Ahqkp44Ov4/J/D+0HXYwkIxQXAAa8mDlrJHVtv0WuDcn3L8T9wuFFMToZuPurO0KxJnHBDqZ+4F
	OEstEuhX6bt13veFBxAM51zn6aEjxLumG07CLWB3XLWu/NDObhC5uz/L1cEEFK2luAIll/n8BMt
	B5q95WYYsaVAR6a5S03/eCJgicfnG747+fhuSYemben6OXO//nu9AReiMWnMi2yjo1ds2SLDt3Y
	YGwKXsZV9CCJQcmWVmhjRVj6qhfjn/3h8XfGVHCAK2PMgCEKnCkoUbKCIxNjA5sTexV/Tbhgqrx
	nSxNj5pyAlltXHZO/8D3NB9vkTldk3rLfGmJME+STQD45I5E70Cj/49oryV+424tBZ4AIf1Tjn5
	46oREXJ6LmWDimVW3KdnTMd/TgpdfP3YwD495eQDC84pSB0dmyyUxD6d0uU3/rA/pciZcF2Ya9S
	neokghxowWk4=
X-Received: by 2002:a05:600c:3b29:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdb2581150mr84980265e9.11.1797790000262;
        Sun, 20 Dec 2026 10:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:39 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:35 +0000
Subject: [PATCH v3 1/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-1-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1883;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=WuJitBeRdVrosXgduwws51jP3CzI5IpdnyK7946wZV0=;
 b=merUXsrRWkKOmhyv3gHY2TgF+TK8+xCjb8OUPOMJRB8J0r/sW+/w0AkZ1EkuH1KHuh60nhYs4
 Twiy1eOutwrD1RhJjjTGLNUtQc+ps/8Gh3l1jCbQqcLZEWg7ian8oJW
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
selected.

Introduce a hidden ARCH_RZT2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, so that other SoCs sharing
this IP (such as RZ/T2N) can reuse it.

Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config option")
Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config option")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Added Fixes tag
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..3afa7e1e075d 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZT2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZT2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -442,14 +448,14 @@ config ARCH_R9A09G057
 config ARCH_R9A09G077
 	bool "ARM64 Platform support for R9A09G077 (RZ/T2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/T2H SoC variants.
 
 config ARCH_R9A09G087
 	bool "ARM64 Platform support for R9A09G087 (RZ/N2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/N2H SoC variants.
 

-- 
2.43.0

