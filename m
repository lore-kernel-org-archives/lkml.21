Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747588;
	b=byrzEviLocuJ51l9Qx3BATM0pjKCGDf/MHYohyW4/YPd7xLk2lWo7BAtXb9cqymZRrdV
	 O1m6XHwANwYBz7EzC8cBRaE6MhjRESZEVdD4GC4mjfKrg5KWfTqsbkDFE4Dx5vfXBhzrw
	 djm7r0p204Do8n/vZh6OaVNfuc8V1o3/fsMRrX3eF/nVvmcKxSI6N0BzzhajjizG6huor
	 bHRWuFZDXuOryhNrf3bid3u8zde1FJ5mLAw7jfLW691fsR7JjMKw9nSRRfM/ml9uG71qV
	 mOwWq91kZaIa4Oup2v1dd5bgO8c5HjXFtsBXg9ZP2O9Qxli0/h03gc8ZDrlCzd6uMAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
	b=IcY1MRyGzSI6nljmC/fQX3jmd/y2paCnSizWSfwLbzUmbTG9R8Q5jR24EyP+bIkZNS3B
	 ZvUZtYT5wvv/tg+Aja6l5GOaHVefHg9zVOm81EelmxJwK98vZJFJ6pz7xAvqGj4xniej0
	 2xc2xUwrvCoyYYQK26Uu4x12VXQTxdCHGl1TN0nN7nfEfVQkdan+6LQxKJnA9hZru/6Bq
	 OJp6specesn/qmKRn9daHNMyX5vtN1tU2JXF/5+QXDcWD95GJYte5ZDvCxUORmWbiJZGn
	 kVNF9X71kiYW66/1ovBq5sCNsZLPm/rHAAXuL/TwtQ9Ti2xo8ep0TgBlXISJdPfhuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d2Q/m5d8";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C442606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C442606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2Q/m5d8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso2249323b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747587; x=1797352387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
        b=d2Q/m5d8AHItN0X8+yrTlCz+fZv27WvV4dquDFyKbIMhjEQgfp1pf/gVqZk8Lk3Gj7
         vu/0wDjzYNWW5DTDwpp3g9mjcU84uOk9CeuWbF0/MQVpz+biewjqV6Laezn7q9+TMJax
         WUx+wC4e0uYgQ0Lw0eEQeVr4muK+9GnAT7lDZas9dqjbyeSh/nQIQ+IWV0PUPr+qAJqg
         z8JjxHCkoDnaLks6AZfWvSG5J4ndz3w/5rmfTGVNQ4uWh3kb2/z9MGU7aSk4lxWha5V6
         ORoy+KjevFsGQcepyiosT7qcVyHMs27bs09WLU0EkUqu7+C4npff8w7fpOtYhQoxp8DH
         oghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747587; x=1797352387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HvW1EebNrpy/3rMYY+JxqZ2iPtFy2iGjHakUNQkn9o=;
        b=ZzS+nv7gDdy9lMdKWcuYtI+z460zHMgCSmPOo/3ePOL/tdZW8Hg0fdPPymSxPTcgwl
         fNTcre46oRgvKrEcp4+ullvhLTgLY61sPK6i2Xtiuzh1YjXbzQAmTJ63KLsnExthFEeX
         /+sBZ/7RWYwvchCva0su/x0BG3ZaYs60+b2pPm+vqUMr2VPDfj3eAtJjmTfta8JJQV4l
         CIvXC+/I/APl79IAhP8Lu6V5ve3njJ674dEdDlVgdwARIiZHeGd5YSzHAARGyb2pNr2C
         +pUlM+CkkI4vBz5TuFL/6m9wM1Ivq73EW6yMFZSPkCrh1VtNkraNjiYZY7i49L5rx52o
         1jgg==
X-Forwarded-Encrypted: i=1; AL+hErFH+mXBHfNzfcdSr/1axw393ehAegWKrAmVsGhKQppbEXiO1a0yyJv/gOZ26LP7bbdMOEGuKHTebjA4T7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM2RVmgwmkyBqUEiDXNkInfsfBgNuICBYzR3bCXTBnZk8NGHPl
	Sxk7JsaOO5wmmdsilP0fpxb4Uy/hhA94xgOhQjk6c1/8owQwJvnjUqDv
X-Gm-Gg: AZFdTZcj5igO42zolI/amJqfZ4PuovJZjLjrPxkZDrraYg5aBhJa21zQbhVIn7XYytD
	IRuopOVwFkeweWyglfRGWgwfZBeo+NUnk4cLl6Ys88ViYvmhEm6eEp2CZPWla5FgYkyfGhd/jQx
	Z/IglH1QkZRJY/CNAh4hAxMigmlxlPRrfXQ6J+hwpZIZtDCaUT6nhER1zZc6ELLvsmjLm99VtqX
	1je0iFboNsruRarBxhBvtCpt8gETCQi4hhhSUYz0UZmF8usaKb+ikqBZMPfu+2GHEwjib5rDidv
	5dyHIsvwO28cuHO11AAiwL3vxL/cdX/jr4ZTVk5FVUI498juDqjQmgLBKxk9AVHHmseA97G4mHS
	YWIylAV08lKRASHlwdbKNG+vL+gb2CxfxKflIczIC8zOafaz8B0sGS8laHWdxKPMSn096ms/4uv
	tIdbXoM+Xsfrr3HWyw28uq97FeLZ+Ga/su9l6cpqzkQv1p4sy5/u+qhTLI5vkpJt5wMIiIoE6PL
	sA0LTHJDfKyvbw2179djbrD4QEsbJTdTvIhLK1ZlegatCwDpIyNz0RgThxtldT7IeO+lavPvMtc
	GNkEtDQ2LnfIy51rY7LKsQRn0Oay6u0xj3Isr44n49T1fGawRjvUlhGnyS6lHsZJAmdRBg==
X-Received: by 2002:a17:90b:4486:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b86f732c0emr31277a91.49.1796747586920;
        Tue, 08 Dec 2026 08:33:06 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.33.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:33:06 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: sfp: remove hwmon device during SFP teardown
Date: Wed,  9 Dec 2026 00:32:29 +0800
Message-ID: <20261208163229.47942-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208163229.47942-1-enderaoelyther@gmail.com>
References: <20261208163229.47942-1-enderaoelyther@gmail.com>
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

sfp_probe() can start module probing before it registers the socket.
If probe subsequently fails, the hwmon device may already be registered.
sfp_hwmon_exit() cancels the probe work but leaves that device
registered with struct sfp as its driver data. Devres then frees
struct sfp. Normal socket removal sends SFP_E_REMOVE and already
unregisters the hwmon device.

Call sfp_hwmon_remove() from sfp_hwmon_exit() to drain the hwmon work,
unregister the device and free its name. The preceding patch stops the
state-machine work first, so it cannot queue another hwmon probe or
race the removal. The same cleanup runs at shutdown.

Found by an AI code review agent; not seen on real hardware. Tested
only in QEMU with the mock SFP and hooks from patch 1. Patch 1 alone
still hit KASAN in sfp_hwmon_read(). This fix removed the stale device.
No kselftests were run.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-3-enderaoelyther@gmail.com/

 drivers/net/phy/sfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index d8685de8e236..17bd152d8432 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -1985,7 +1985,7 @@ static int sfp_hwmon_init(struct sfp *sfp)
 
 static void sfp_hwmon_exit(struct sfp *sfp)
 {
-	cancel_delayed_work_sync(&sfp->hwmon_probe);
+	sfp_hwmon_remove(sfp);
 }
 #else
 static int sfp_hwmon_insert(struct sfp *sfp)
-- 
2.56.1

