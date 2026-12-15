Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343027;
	b=BP4FYfEJggX1TSg3y21IbWR7h1KV2u8/JKRWYXjZsLujq8rfW4EeXDPwZHB6RB+bBD4o
	 gLHMgZE/Kfien95jV9rqb15PrAG3tVHmk9DfvC/BDks+EiYlbNBEucfZPNLcVKhefJhyM
	 mN3vUIhhzTBKbOrHaKbd1pTUy1+zhEQVlVT30P7EL65x3DU/a4XHMT7b5d9M+uX0n3rzQ
	 07pzZcW6cW0WoP6y/ThRTTewdgoIbuVA/HBn/v2yvEfNN7iioCOLQCbMNC9gT5Pxps3Fj
	 wzL5bLDJnv+FZPEcU1xkn+zlTHpLjbru30CEnGABrHKU2s2vOgGOcEebIPq76YxAE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=ZO95ZXoxH9yIRADZjy04Q/mFx9M1a3RkUWF2RGpr/LQtaYruFQzZ1xJpMEYBMN/GpNok
	 1D471nfBa2gBHXWMX6DBLRcQpCyTKQsYyGP/GbL7goPClayveUNFjP+M7pRWZrc5/kxEt
	 szAu2GymsPQBBT6S9UBNMb0sQ2oPtgmv0c694EutXKIicLQWo7ALSRfjgaI+ZZjMQua3R
	 d4dG3Hh69gOXoiMZ4bW6EQlqkSWPkQkDLd1Y+7rwBCWE2HqP2G5Qn0fHTgBXmQdY6VSgj
	 0cCqxRSLbgPj3Uov0NCP3UiPPwYRhLZM27jBlTFr97X31grShrZnSehF6T08xDXANUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=aJ9HEdrT;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55506606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55506606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=aJ9HEdrT
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so6767045e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343026; x=1797947826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=aJ9HEdrTjWEF20hAjCtrdP8qWHGTvkelAN7pRfVzN1HhKIW6JYAeG9xYQ6F+TAK67f
         XMArE/Tiu5rs4UmVNevlPPAMewcoif39sqDBfzkvROLTZejv6r06Vb5kiL9gE5DHLz7S
         cIzwXIRfAwh33uzOWFbWxHrESEURaOvLSFljSVzWd9U7iZ3bXGyGiV8bIYabobUtBx1j
         8WfUjsK8cihon2UZ4V6AL3sgWPZPojx0VoPQfNz6J31UszKQMoCmYybEiv5lB4jYDDM4
         SaIKTWe/NAADFSIWcGiobROpLNW3/GT6Vwt0y2GmSSV+fLLRHf31Q+Wn55TUymZVxkDl
         e/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343026; x=1797947826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=13ggaJKjyQpS2tV4s8SktPvTQQ9xDTkEqRq1ddTQLsviN+WRpqjjmIGifJLfGPhS1G
         29jPJNl83Ji5UTlUHBkEagn+NZcxVtLGbdPUNY45Fy7oiVINVB5buWypPsud7bzsjFg3
         K3WUII88/Akb5eBbhJP6zbazlrVk60xrdX7uZxS7FVt4iSj9YGk9JikYxjlNuWSyxmgq
         yEcs8LapZVW395c0uPu6bAudh5ZfUqiMK3oL7Oi+rVt7YhZmGKnCFD2bVlwcbr5Ps1x4
         HqUq6CrV4sh/tpnsztqkXWpqsyB1B0kYbqLjGxEzp3KszTinLOb9TpmOADMfywgTiZlA
         +zjQ==
X-Forwarded-Encrypted: i=1; AL+hErHC88utWhD4n9XDez5fgns3wMcOUH1zObi5rR/A4k5XbDEaYP2kwa5b6z2VLDE+m2S90M1OP/WIEAXdAl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWqS8yTFJ+cZyqWWXYD+ifVjKI1eynfk+0ojpnav/4wRF6K+l4
	ehHA+YuX2gBye25iPToXr+yQxB5UX+B5HJ+NLn3+2fDwPWKkYNtyFPfPhkvACX9PsA==
X-Gm-Gg: AZFdTZctX2wfv7XlHanqD1FD3T9A339G8OKGzRaVr9DLeLIOo3MrInZtIC9BZbdCmH9
	nnqndp+pTmXAwegk5JdMhFeLpsgrFEimN8bG9Y9goNQQuguOEruv9Pk6qD5PN2vsCqh3cXiiuM+
	IFF7XoBRXKm+FH8N9AKEttsIvgv8jZZ/XKVHSPSHGVsYC1aMMzoUe1SsrizvqUAUJf9O6A8sq1Z
	aj2STitKWueYnJ6ADNSBd3DIYtDEUhECFGPY7HkcDJL5G7E4BoM22OmLU01b1iQhuAiCh6XKvjU
	44Lb+sV+me8FiSrd1IY3F5pVSO401pZh0QY0uN4ss/EtEcjvXDCaYy8nEP7LNg40ZnYL4J7lQFJ
	J0UWBqulOiOi5uB5nYbExU/iqjvNYPt6FYKj4TgqX3On7VpWcnmUtyp+e0zPB3ftSZhIMiIRWcO
	VKsbxmbFA2rTSih8Ge9Rx9aBiWqN1mtkmuVA609AldkJybJpJSnWMdtJelPKDKwo5Qig0AjKVtZ
	RKX6yJj9yM193/rTowBlSp0sxZifIq3jsSY1AY8LKWYg788UiGt2CE2CN0JSwlE3r0v545IXRXE
	JNDPAMEHoctGIWouWWxr+SnMltpWZzOL3ggX
X-Received: by 2002:a05:600c:6304:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc368bd0famr181643635e9.29.1797343025693;
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:05 +0100
Subject: [PATCH net-next v3 2/5] reset: simple: add HPE GXP support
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
Message-Id: <20261215-umac-v3-2-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcOJdb8ZMm3+verOWbzjqSUmI8OyDaUeZTsf
 YpTd594B7GJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHDgAKCRBimpLMgN6T
 yzynEAClDSLiuIeMT/tDN0rNHfJvaWQoSJQ+eUWQcCV6sW92jBzQx49wREg+6lgalj/7Lmyjzk0
 Y1qWuF9QBqB9pbOEwsjP45e1Y1qc7+MLiFBuEwKM+PgFbEOjkqqLbkEvD4VXjHPSxA7A/q5UP6u
 dSGVe99wYPEtgCEgB6ZDQvS2YJ7SJTm+HUbBDDhGeTD3EZ82n8wmXdbFoZlJiOcnA+uf0IQBXmb
 nZVf7jIoOLjMXDar8eiFzsbfyuUENMZd+mslc9OtwLEYBdSScwIFCHLkHhEcPD9X7OXa5Y8LDGg
 1qZX3QYR4mvcU2APvn/2jhLJviC3zZdpeNpZJT88KB9SVrGsFMEWRlgV62DugpQe6N8HpkuTIdM
 nTitxzXbU2C5Okwihb4Ax2aD/gcSZQOzkexwYqAn9Gk8qynngU5CSgOGLtnovwOv+62UYMjx73B
 qM2m6nOCXLxIwXJ4S7ZbpEzrw6IK20GPmMPoKfuISxCs9f6zTl3qBnJvJJdjzywoNMDi5P9MHTw
 kzvkIqmcdOzCHzCumLAU/7yi1yAf5coMNZF+OYeBoveJXcQ9H3fiPQW4r0JUxKkE+UxDA7tEbD+
 aYP89iMxACkN/89xVgdW4eJ9tKmYDYDoOFRzCk6FJevoIBSJNH65XLwo6Hden8/pZ8iOnGPLOtA
 kecgUWoIJq5XFeQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.0

