Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=5RCw9z2ceIIct6Yjwhwebx4AThP3YA67LPr6luydJDMoWpjGwuhIBceMWC54pwIbxpbp
	 UzX5x4tFipYyRLP0K56uBZTq5JxkXF0Ti333WwR8cRpubvOYu48t04nCSXP1uxwPpAeiS
	 xE0cvjdywIcVlNdnrRrv28feH2wYzN7ep4V9xNaOe7Zvx7P+pneKhCX/nyDmp5xE3bQXA
	 eOyb0anVPn7pSlU4kSVBsWtRRqTn7PLL761yTgC38MDrOmBDO1L6mwYsqy+czGVzwZOU3
	 duGM8yifipfHruiRq/TpoBOhpccDZ82J/rQ6/pgw+23kBI/AT+vjoNwLoSd/tgcff0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
	b=VoPnmvDwcRA7cFWLgsAL4Ks8e+znI3sTwRdWq7ihqYpXSCNHblDcEhbg206nL7xwa1gN
	 NTQ6nrADWx1FNjquZTM6f53VWrsVZAqH35QUKIyrkhMgKmEFzqFg0wAbuWzAhMp4maRuH
	 UwxD1NI8D51K9uqzFkKW77LcZqlRZhWRPkDJslEeUYlLPhyl8VMHGRKhSgOvNSNvNO3tZ
	 KYb/bFHNGBmUvcMfgq4s1iEbO+u01gIpdZV86IvJSoXP+NV1jYOol3rdp1y0LA2pT5Yeg
	 S9m+TQis4d+Uffi1NzXvjEfN3Zbh5jLCQl0FGJVrcxyV/w4ak7m52ExVDYLmB3Mr1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A1E606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A1E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2929206f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=CAjHrQwrkDVLt6+fhWxsusqD2xU+cIrVKJoRQBsADdOJmdjMf/ozEtTdIOBbmxH6c2
         ssizGlfhxCtotf/Au+TVb/H0CHvn0M3+Il1sSKIWgeItEFA2aqUuj/X7UsLHmQ4954E2
         T/7WzEZdnCt8KaXbpp3rzXQwsq/+kxxKuCGB7bcf5Vxb+PK+/x47Ew2jfaUQCxUl5Pvr
         MQiNf8WTzS3jaWo0Xw7SxEyYnqYmw1RP/gpd0bE4z9u0J4gVq/dYpvfK/SXEDOaZMK+v
         RYh/7Oxd3n8/crZ96k86wgaXx/XuBNmqPOlnLjSLJKR8XofDtZ/BoWfCcnFD5FpQNxEe
         kdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=JkIawASo443GMIAnAPB6x+hJQ6iGcPOALBc9p88NlT+Vy50uH7DAVOCwDzr0kaCRhE
         8cWdqMab94UDcEf4GTGcAlHuP7FTTAXg2YFFzCpXolcF7Qy3AGVetZ+3RgYkk7oXNHVE
         owNzo4sYV9FbxzuH4VBTcgoJ5Gu86jkKVayNawebayU3ETbB2aoSaNDTVtm4a7Mx6w8L
         9mQSzUE0907ijbWA7W99dBfLSHC/naP9CtwSnHReyAxgZcYCBT39oupA8ug5cQYQpy7S
         e17hbnFd9QIKfjaD/2ekAjySfZDkh52nT9Ej+aMROhcxtIFGQi1wOdPK3vmkADz2P96J
         QPVQ==
X-Forwarded-Encrypted: i=1; AL+hErGrvgtvPM0CMDwtCGgDtK9nILcAhN0YQaCJ2EzjvShlz+dkUO8mcHX1EmaGWGcp9GGLrXKcK+BWlzAOX0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSC0wrKAr1RBsUwYBUBm2ThZ/LlkW11z+23sOZYVooujuMOlX9
	sh1bh/b8w8HdRWr6KFVGJYz7R7eHhiHa5+KyzgtBRcZ6UPpuX/YXCQoOj/GmOXoFXss=
X-Gm-Gg: AZFdTZc3XSKoyBsPelGaCk+LZT9796in9ag3w42QTj1AkVa+O3WirxiLPzWzocuwIH5
	CKqJrX738H2CM0p0JQxgLo0xWGK5SUeuGxRFxrWldvDvc8ZZ/kjLaqiv1v4zpCpk5qY7RN+Jrf1
	9OkSDTd7e/le7iuk4v0WJBMV7PdjKf4RvwkG8rt+PS3IXKt1OjlP9R/9mjPfccc6JkfGcaBMwvh
	JdSsw7Fnsm3llwqVkknU3auZD4Ih360gAN6XpthNkyN0r+XI6+sinpK7QJ7t2dMtqomirh8DbXA
	UHnuHH8Rv3RejIwLee68FYdBiJ5/L90NI1vYTUto4lHNuVBq57u8/Qpw/6FXg2OaRY2L0FQfC/w
	jBLZo8AMAB9JRXj3i27/HffwuztsKnOgO9pA631Y07tmpSVjVcNVUZ1QlWaI+nPRioXaOgIBy8G
	NgQTUlWC1Y5K4E4o9qIEsFXk4AR+xeDYAlftrEjKtCBlfo61eetJROh5yTfMf5GdCquVcKPYRdd
	XNZB55O3VvTJ+/pSNlwWYGqH6A2yYfHz4GhU24i0ihkkEeKnIlZoglkBWbh1UsA2ADaL92PxA1q
	TYDy3VrG6cWOh1StiwL9Zms2cHUqKMh1npmqWRX9AXPr/hdDRkkaNDJIekrs2mtk9WiT
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr370057165e9.11.1798537965914;
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: omap-sham - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:46 +0100
Message-ID: <20261229095244.299598-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229095244.299598-4-jmhautbois@baylibre.com>
References: <20261229095244.299598-4-jmhautbois@baylibre.com>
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

When a SoC has two SHAM instances, the self-tests started by the first
one can use the second one as soon as it is in sham.dev_list. Its engine
is not allocated yet, and crypto_transfer_request() oopses.

Add the device to the list once the engine is started.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..8bb1207c8214 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -2062,20 +2062,20 @@ static int omap_sham_probe(struct platform_device *pdev)
 		(rev & dd->pdata->major_mask) >> dd->pdata->major_shift,
 		(rev & dd->pdata->minor_mask) >> dd->pdata->minor_shift);
 
-	spin_lock_bh(&sham.lock);
-	list_add_tail(&dd->list, &sham.dev_list);
-	spin_unlock_bh(&sham.lock);
-
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
 		err = -ENOMEM;
-		goto err_engine;
+		goto err_pm;
 	}
 
 	err = crypto_engine_start(dd->engine);
 	if (err)
 		goto err_engine_start;
 
+	spin_lock_bh(&sham.lock);
+	list_add_tail(&dd->list, &sham.dev_list);
+	spin_unlock_bh(&sham.lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (dd->pdata->algs_info[i].registered)
 			break;
@@ -2101,12 +2101,11 @@ static int omap_sham_probe(struct platform_device *pdev)
 
 err_algs:
 	omap_sham_unregister_algs(dd->pdata);
-err_engine_start:
-	crypto_engine_exit(dd->engine);
-err_engine:
 	spin_lock_bh(&sham.lock);
 	list_del(&dd->list);
 	spin_unlock_bh(&sham.lock);
+err_engine_start:
+	crypto_engine_exit(dd->engine);
 err_pm:
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
-- 
2.47.3

