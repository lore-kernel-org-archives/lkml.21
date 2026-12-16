Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388020;
	b=y+VfLvG0gcpNXmvSFu/Xs2xMrm9AAsui+DLdZ6InDjdc8xeT7T1ld9zU4QJjclC6jcTu
	 B/Mmoyb7TNFnihHp3w5YOCRgnmv0SWTVQz2nh5onNhrL6gt+7nsz7sEqOaN4SMqrUCIFf
	 KxRyoJyuDVOSpH4+mOChzwVnqqs+1bK9Dop41A5lWo6kuowBIocZXXmUd0i6N9U+8CdS+
	 RhD5pe/SrG4rc43K4d2oi6tS9ZToolg1a7XPVMr/B8b266NThdX4tKD45mloQph2JrBhG
	 3qidX8rxwg4T50Lk8HV29iPrglO0yYZLxOeeLovdOLegSC5X9fb1BFIJ2rSf7LptV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
	b=iKOZ63BBg1ABV645lKx5CLefGeDTImG5OUXBxnEtL77FMcnJrHUV9N3MV6Yok8CtKDbL
	 lgWH+8ZVrALiAYq8jzwcx1lpadDoRNH6RkJ5vdGV2pTYu0Z23Vjf3FoA1a9k+TyzK2oj6
	 MNHOnJH1VfecjKM2HyQikqAYtVRtg1YfH+dP7d9OcFdCMRG6+2l3rpb+k6vbFK4wq+4af
	 d4W13lEFcwE1YNDn+7lfuswdKMFGbni61/I+OxZrvxZEEOTFiN6hE8ihNMhxMoWngPU0i
	 Dl9AeYk7h2T3TwlVzlvbQTTBWHe1XzDnVWytyEDHV2buMnQz4RC9RQImGxP3csa/SBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gty9KrZu;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D7C60A2604
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D7C60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gty9KrZu
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6df5e315bd1so1279856eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388019; x=1797992819; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
        b=gty9KrZuyK+G0b5m5aTUNMVhtwCXg858v3k/MS/BTdJNulU7i5EtSijOcFprtk31va
         UijkibJObUrrMqFXBUAGz1QlsMoNgceciuBS3B4WZJjmEKg4wMWyZizvSu2FDcQ9KIyt
         9K2PX4SMH3WcM+HhRvi+inBuFW1+Dnn1eN6g4iiazhdGor+SQtwKSv+GO/BJq4/3UxXh
         YO4/jGfHleeiOVau23TAJkkzr78ngIflvyNWklyte2rsUSY+OLNXq4XUn0ZSfXRsyuAh
         juHkNM/Sn9H49LQ2ZRPw5iccnuYTKNz5P/6nN9NdUAGDALgSguTRveQJvTyhmh677Lfo
         4K8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388019; x=1797992819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
        b=mLGUXeObEOpUnP75j0ECnWcc3crzY1+/AnJnIYRp7xOoAAaHC1hkRWHtOZ5ySUKiVp
         7DrA8BSPJx0gcZSaA6pbqmu3N/X8yj4zd4vuTRLS9gK9L1kIeg4QER0QkJLWbqgLHqKe
         K5lGKbp3Mm3MaxntRFTngHCsbguH1wOybscfSbKXlE9trPUSY3trG4rfrBBvBjdCk+Yi
         MsvLRSQYw8VfOSTVUOjWHZcMLk2eoQNwm8xlEOBmeikivfDHMa7yK+6+cl+FtL5y53kW
         /DB5i6TYxhCKeAFndUPhC2nfZk8E55FmekzaT0nBAdrExzFAE/4+4UPzpkrEzdWaxv63
         LADg==
X-Forwarded-Encrypted: i=1; AL+hErGS/i0xhNdOMQw16Fcbj8ByOeh4C+my+Wdo71Dd773AMP1Ipwpp60QEIUoSAOkYjL7Du4xNv42cKUDhqf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFOh/Kh+ZBzRANrFEP6Z4hSmhU114ZPeUxS36ZBRrJP6hxRsz9
	c7AePU52tET7cdfDxtRmFuNa3FAEaVot8vibYbXpGQp7Gzi83ag4KbHC
X-Gm-Gg: AZFdTZfnM+Rj4J6P0ozHcOEBrHRMP5FdNnfBQolEsZlf2en1vxol+mKclCLUUO7ywLg
	TqcHrn+yBjRFmwy4VDI4WYT2DLNHjYPWZs9uJ1A05vGHmHipxrpyFMR+rHvTjn5DcbU1danEb5b
	/hwiLltwJEc0OqJ/VL7rvJLgIdt7gf+eJWy0ehHJwO9qA4ZA+DSPsth/q60tJ73BURiJF1qpFof
	5tPN8UJURjJ446l/YSgnlQyStK54/IG6vhcmVAlYDO3FY5iAIl9ruIachG5LIq2kii/PIQ6V67p
	O9RUJb0/D0Un/ETkZnTQj/xRIoTGzSax6JNV/ygM+AqqaKTW4Jh9RdN8g5pa4AeMvj9OgN+6bQp
	O9eXldoT/om4VhrZBZLvTgcMILQvlsMQNBVyQwXfvZcOSZ6GiYx2ci7ff3RrqwJIgJC4rTMxUkp
	QWLMyUBAUNHHh07B5ZVkd9NXyFRWLjsNDJXkuNKjH2El0+X+bJauaauyY8gRhD4sXzxxm6FKH2S
	onXVU3r4M0i2vLp7nOu0DIwcVfrZ5bIyaTKtXOugK1/VzRp/p5hnvGocDRDaKbXcgtGNU6XSsHZ
	k2yWoLUSTSLClYIHmbAyw98RpRBOea7DPpxC2WvXn9onl0Bkbu5APrYVz0GTb0wGpcj5oHzd5RP
	JmLkpPslLuTl+B/hUeXvVCTH2Sx+aA1rZ8dytWLSmbh3ALC3nr9o9c/4AXD5Q5Jhgr9eCdA4Ba1
	GiF3m4su6IivSo9kCOdjRap7r3jNMTDSeClsGDDSy9tLNHM9j6mjWa2XAn0ACv115Y9XzGNsbiw
	Is=
X-Received: by 2002:a05:6820:7615:b0:71c:6017:a019 with SMTP id 006d021491bc7-71f6fd3e7b3mr897707eaf.82.1797388019499;
        Tue, 15 Dec 2026 18:26:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:49 -0700
Subject: [PATCH v2 12/16] serial: 8250_omap: let serial core shut down the
 port on removal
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-12-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>
X-Mailer: b4 0.17-dev

Removing an OMAP UART during its first open can release partially
initialized DMA channels. The remove callback calls omap_8250_shutdown()
directly, outside the TTY port mutex that protects startup. An open
port can also go through shutdown again during unregistration.

Let serial8250_unregister_port() handle shutdown under the port mutex.
The direct call was needed for consoles, which stay initialized on
last close. Since commit 810d467c11f0 ("serial: core: shut down
initialized port on removal"), serial core handles those too.

Fixes: db86bb6ed497 ("serial: 8250: omap: Shut down on remove for console uart")
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 73c9a3a5964c..b9321cc3af61 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1629,16 +1629,13 @@ static int omap8250_probe(struct platform_device *pdev)
 static void omap8250_remove(struct platform_device *pdev)
 {
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
-	struct uart_8250_port *up;
 	int err;
 
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
 
-	up = priv->uport;
-	omap_8250_shutdown(&up->port);
-	serial8250_unregister_port(up);
+	serial8250_unregister_port(priv->uport);
 	priv->uport = NULL;
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);

-- 
2.53.0

