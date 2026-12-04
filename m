Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372096;
	b=ZvCw09RJneFDiABSSgDCXSYJ3HZ5CT46h1527NdwgFEZDJl7aTFwYoRVJd5hlRW9L8zO
	 wvzb2I2iMHR5MCYaf9hr0MBIyxZKqyFwGCB3UXH1F2GLX8qIexr7aDgAUEWG++RLpKW0j
	 2spGMTZrVxo3xwkJnZcm5NtQb6Sn/Cxy7CxpLxrLbJSvMCXFYScvyt+pOsEKNXU5ZuJhz
	 MT7NgiGW4zp3fEQKcOGrSNbtextZlxIoESWxnFPePx2527re3EtWgChn5guYzMrrwRPtK
	 aXBY5NNJYuesCEXzJYZl5QoacIY8CUhYQv7SHHiJpKxwG1LvC523/p0dvPlpwKuVJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=eaR8uHUbaNLCsSY/DOq0ANVOV34Sugg53eSerHdQcWlO2qo8ttDVbaqWleZRxrHMBKLG
	 AHgHBwKONCwBMd3RC1qbzlnjBToNh8xyormbYPKyEv65X/DTgFnzhuTAKF2rdPWaRx0oI
	 lrt3JmXHFdc9Idekz9FI+TjBTrgybu8jUP9CUX7yadELEltJXE6EWWTn8vfA+EQbwpC2+
	 diJbRjVirLdZiZ0LeLjVOE/cuZFKHJn1+TrNSI44CD+cS0oQoDI6zdr8jn3+EFAf3r2/Y
	 Q6WrdZv1FwheTFPxlxb+oTaJzlWu/whOmMVFoGaVadAYdv1+j+/Gp0xTk4h7gAmFOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0QKOiIv/";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DE7606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DE7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QKOiIv/
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso465792e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372094; x=1796976894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=0QKOiIv/UX3y69PuA/+1rXAs1rwo4k+HP5kbmipKUUjOLyFHazdZOmaHkb30cZoHZ5
         siqZ0V+QByv3N+wHK4M7JJZmWowYbY7NljBuWWk5DcpWdzMvCX3SNVObto4xXPaeqXn2
         XYFf7h8wZQk0m1G/oA8MxS2pMkb+AA2d6PbKDrHtb2zRL4Zj8MGIKGiUjk0x0RtClSm0
         izF18bslxIHdWZEUlmlm2qTPyfArM38ScBUQrAiNsvycQYxCNUS3gLCkQWpYOCGYMm+8
         slosGyKLm6qjIM4YGehI0iWpKBnv4oQcb40A8WknXMtmKQG/tIMBV4Babztxd1BhNSsr
         PlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372094; x=1796976894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=MYYk+P/BM8dRxiZJzWu9sJedX9Kq4zTw/0vJig5G4+NDe3MusiUsUQSl+nXPfe0+7o
         N4NJEmZL4qITenOpd1wOE1jNl9OFIDJi/Bw665PsDIaEX3kiY09Rj5ULcwQcUMw6yxDQ
         rWdc2nuqd/4u4lFVrEaKoxYmN6F3heNLTnCDTOojY+EVFkIuUzEWQcxHSqsYBo2HChcv
         SiRlo1UlorAjR9ec8qehGEUDf40MM52JiQSkt3Mez9AKD0lj+RXWjy1+XcZzlQpzRhqI
         4XnwEotnoeJ52o2kakOWJqgeF7gZ2CAxTBG2cUIHpaUTWrrc8KGEM842qIDeHKkOWG+/
         u3/A==
X-Forwarded-Encrypted: i=1; AL+hErE6uUy1r7ENu2IZ+kVrCay4Y47cqJD711D850lC6pmOAZA4wXfgzf6AIQ/ZPH0iOJvrnR247BCbJ+ZfB1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gB/gFg99ebUz9TKClKIur+cZXfgaOBMJHlXy2MjS0uIZ8+1wk
	uYpiJUzPzPrFWSIPLo6GqJhcmFnSddqqO5wXJm0gKQNHnvhYvJKfnrDT
X-Gm-Gg: AZFdTZdvLcL6KTUDBJbOCJsfGYgaPdKhhdpis/AG7yWH9s31QxHVtD/vAdVR2IznFLn
	yfV4cmhdo9wthOPrMNyZ+VBemZBzWWgVhcmeKhR0DuEr66GWxWhkd3tZqNUv4mW03Djh2L5K/6R
	/24PZvxfgejL0HxcPC33MHtuHt62C8M4X3CZ+uG/WuaZuTOdrn3UzxJUCmrHgZjJdgALWfAClT6
	VmHot8WgWHac2Gldi0LCtKi+VQgvLXlAIa8fggnUtCaXKcLdHR1VK6eRuGHD9ZO7RMROmxwQe/h
	6kejNowKZYJhl2Vnx9vBXDsxDQ3SmstawnMJbQBjmPXdtXOyWYwWMpsgEsPFEoPGQ29tbdlsgSZ
	wDzUOIY1bDVnA8WROQcjdH/n9btTBvtmEissOoFi+1+rUXbSCqdZIO5VkbgodOR0a4jO0CIl+FL
	Zh1k1GgPHVHUuULXJEbZW11heyNLyAtUweO3YkPd+jjWAd+mqT7/BX4PAX4GGgAccweYWNL+2RQ
	Sre1ZWqB09L6BqlCG3zeVVTL2FIQj0teHN8Lne8Mt4k833Ih4hE3keE7WlRV+ajkbY9NsQ998dc
	uEmdSiCfDo+u+nOT0sh+kc2bRkRaWQ==
X-Received: by 2002:a05:6512:250d:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c386176b0dmr312303e87.28.1796372094095;
        Fri, 04 Dec 2026 00:14:54 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:53 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v9 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Fri,  4 Dec 2026 11:14:45 +0300
Message-ID: <20261204081448.3199171-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

