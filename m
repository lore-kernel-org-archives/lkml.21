Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736387;
	b=Auw8TN5QkNVQitdqTDdqCmqsy8GPkV2RkjnIRixze/uZle/XkvKNPJnz8937aPmo82pZ
	 4mRWoWNF4jDsNOTsImEOx6ymr/lZ7mWVBM9v+pfVayjqW1sU7M2E20D3MgSKfhZunLMz6
	 8eUdcixW5XSIFCutnlMp2UPiQTXS6xD/6VO1brhxuf5WGRIMwC/eVn9l8gqF80QBlo3CO
	 ym+OQ/E3mGNSB0ELkr+0YJ+HpAcKI/wJQDsBUhV5AbEgPw7C0RvNpxX96I+rxSS7QrN5n
	 45OEGM8WdCYgeLkZ3obGb6hmIp5NeJYFtlYF/zc6FGrBbuVAlTIyfxujXKmKF9butzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
	b=n8CMi5Xx6K7fRL6hbHtsFnZUtPmkoAgp+2THZfLI+35U6Hf7hR4wnnatSJPeixOexXK/
	 RbnS8KrAz/mqAYZp0hXIJFxsZc+DggZvQnmqu5qtaq5ueJzJtlsCOI2usHZsp+cvdnd6A
	 5farYQbR8RA5z1B+Cby0ru5YeFS9Gf8mG4oClkDS8gybW39mVv4NIbrmTVXknkWmropPI
	 52ebrIhIF4W50AL7VPIqtv2HhYjpeSMYXO5pxfMQR5t/cw6TDWGMwbYGukkWOq/9JM4BR
	 w4EvrHhropGKcAS10joyAcSAEwwW/IMsA9TYIn9e/W5gwrs4AWU+hyjwY87kEoTq1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B568F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B568F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso1323906137.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797736386; x=1798341186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=jKby1tTLSNeXmG9N6F+VZZtj+mg3EmqQmWpvEYNX//q+A2VjnEBECejpn1e7zzMAwF
         bonhkwFat+luDhA0cmwa1uczQYjMu23kRZaApzlFWOJQaenJQH0KZl+flWxdVtWzlWIA
         JdBbO4R1YryDYeEsVX0Ob/T6WvzOIf4GC9RV2AJ3LGqJ/65i3fquoA1+PK39xnpInxkf
         G1aT2Aw3flj9hZiZ2RhbvJf2L5w5aSN2kaJaOP0meDytHLc7T3w/dobaBDNLz/0YUtkB
         mbAH4nIFo4aWPLXfVrBOccansjqjHqW0g008j+fjbVvUXe4eQCRVxudH+wydaueCruCh
         4/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797736386; x=1798341186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=bDfjEDMB/UUc1XT5M0F/iI+CvD2/X0NXYPTh5ay9NCOxAdQ+hOy9zQRbvfULVFZQow
         jUnNYJ87penC+aiXFvfNXZG5EV03jnSDjVBJvF4/yCdnwDy9uAd8vIu2TVfSsuPeMuEN
         yuUUHxb03yRecUsDygdIbY16cBjyoNwHutU4lTgqyzbfINXZixUvqbHdkgBqEzNbZAjr
         CvYuw6wB3S6B6klM8vXAohPeQbNbm6kIaWil7GFqwZ0bnjm/OmH9o2QOtDTAhQZRkQpz
         0OjTvaVC6XOgL/25Va7HNWX4ry26HYqNq5ZnPFRRnVOD/xAgOm2Atql5Hi3sP9SiO8Li
         rC6Q==
X-Forwarded-Encrypted: i=1; AL+hErGY/xllMHbMT8kg0goPyV0Fyk+f4NxPLkUIE8IvCioYWsUqUWQrzmAiDivmFKy1+SFg844eKttHwUBMNaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH51eO0MtacoOupyF3e3cP4UpS5TsICE0x/blwrieiy4G230R9
	his/JKll3WF6LGt+e0wCEbXRsx11+CFurzqS6Bs58T0E15T8XdTQXgNq
X-Gm-Gg: AZFdTZccba8l9Q1ilrX0Reoe67Fl1HHZL5Y6DxZSRSjNv+YRobvGqE/S9465bThJzl7
	EUWofZGIX5qQYhvRdZKyuXLTJ2NBOeriRiYdZhzJHNlA+DZ0N+Ua9+/0tuX66EyaH2fz3ifvRcq
	wfSaP2T8e8pJ3ge4jaA/MdybrLaoWQCpIdVUawp1BLPOoe4wf23/INDUBCKrQN7mYW2rPX3/Teu
	m0YSgOziB0IAk9NXdFpRz8b/TAn/+83+PMb2t+GJHmySyXy0DrXQ4hnaOUHs2ugvonNuHqeouj5
	xQ7MugRkv7wVgiqEkpS81pIEsBYN1ntbgRYC8eToV3VPljqH+j5qEolZnAHh+l2aU2nhbdVeVDy
	lHeAvh8oYtxjJiuwMhkdRkBz/F5/icZcAV+EeoqTbXYgBfRzoFkOBVGzvknxVDjj6WiMlueEZiM
	XKv2HrtGJWJQqkaE9oMu2RKfX3OJkYDybYFe3GWQ/aAgcUW2SWrKNryAxIMDO1jOi0RMAX9axp5
	FhaW/OYDWolTKls1MRasZrRU59BLpcXPvBA7JC4y2PDg4y+Mggm3ds9WaBjc36nrH42bK2q+7op
	f5DNGNXzoSeTp0OCzOaeTa64adp92lSpc5dzj6sQbc04joRII7hiTNx/WZAGUbpToSrPfy6Eoi+
	c4mJvBz2QlaZRvEe0P+F9AkJTV8Q=
X-Received: by 2002:a05:6102:3ca6:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7dd908f8bc7mr968850137.16.1797736385713;
        Sat, 19 Dec 2026 19:13:05 -0800 (PST)
Received: from srne0-hpgaminglaptop15 ([179.19.24.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm755368241.10.2026.12.19.19.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:13:04 -0800 (PST)
From: Diego Medina <diegosistemas29@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleksij Rempel <linux@rempel-privat.de>,
	Diego Medina <diegosistemas29@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: alcor: remove the host before shutting down the hardware
Date: Sat, 19 Dec 2026 22:12:31 -0500
Message-ID: <20261220031231.7594-1-diegosistemas29@gmail.com>
X-Mailer: git-send-email 2.56.1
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

alcor_pci_sdmmc_drv_remove() calls alcor_hw_uninit() before
mmc_remove_host(). alcor_hw_uninit() masks the interrupts, resets the
command and data state machines and powers the card off, but the MMC
core is still using the host at that point: mmc_remove_host() has to
remove the card (mmc_stop_host() -> bus_ops->remove() -> mmc_power_off()),
which sends commands and set_ios() calls to a controller that no longer
raises interrupts. Every request then has to wait for its timeout, and
unbinding the driver with a card inserted takes from tens of seconds to
minutes.

Reproduce by loading the alcor driver with an SD card inserted and
running "rmmod alcor" (or unbinding the alcor_sdmmc platform device).

Tested on an AU6625 (1aea:6625). On this machine (HP Pavilion Gaming
Laptop 15-cx0xxx), the chip does not work with the in-tree drivers (the
link drops with an AER/DPC event when the card is enumerated), so the
test used out-of-tree changes for the chip initialization. The remove
path was the only variable: both builds are identical except for the
order of the statements in alcor_pci_sdmmc_drv_remove(). The unfixed
build has the statement order shown above (plus the cancellation of an
out-of-tree delayed work for card detection, done first in both builds).
With an idle card, "rmmod alcor" took 40.9 seconds before the change
(four "Timeout waiting for hardware interrupt" errors, 10 seconds apart)
and 0.04 seconds after it, with no errors. With the old order, rmmod was
also seen to block for up to 267 seconds when a card initialization was
in progress (in mmc_stop_host(), waiting for the detect work).

Unregister the host first, so that the core is done with the hardware,
and only then cancel the timeout work and shut the controller down. After
mmc_remove_host() no new request can reach the driver, and a card detect
interrupt that arrives meanwhile only schedules a rescan, which the core
ignores because it has disabled rescanning.

Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude Code:claude-sonnet-5-5
Signed-off-by: Diego Medina <diegosistemas29@gmail.com>
---
 drivers/mmc/host/alcor.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 892a62a19593..61ff2a1e3788 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -1121,11 +1121,12 @@ static void alcor_pci_sdmmc_drv_remove(struct platform_device *pdev)
 	struct alcor_sdmmc_host *host = dev_get_drvdata(&pdev->dev);
 	struct mmc_host *mmc = mmc_from_priv(host);
 
+	mmc_remove_host(mmc);
+
 	if (cancel_delayed_work_sync(&host->timeout_work))
 		alcor_request_complete(host, 0);
 
 	alcor_hw_uninit(host);
-	mmc_remove_host(mmc);
 }
 
 static int alcor_pci_sdmmc_suspend(struct device *dev)
-- 
2.56.1

