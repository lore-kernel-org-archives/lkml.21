Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351977;
	b=z8gc2ZzBMJ67XFFjxYfs+bWv2bleI1P+tsOdS9gG0ni47n0fk41oHIFK+EeGph6D4YOs
	 5QPmOaL5IBLbcHaN5KTGzm22Djn61AkDauI2xx7pKsDO3a5biY5H48LxnkNlTlCSgILO9
	 GZctjMU9jpvr+BKKtqDoRnylWD3XRZVJYTtbH1heaf6h1k46zpVP9BE3NBQ093ifxTq7+
	 frmvrDR7hEcMQTFT7A/4PsCQn9UItijnw5mMCUqKBRkEh77gWJ+JRT4LB9TjdaOpKqom5
	 21DOR0KqR6VDwF+BAgO1M5Jar30UwH+1dJcP2W8NLehaPmW/DbV4J6O5RazGcvmGQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351977;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=3EAIVZUXDn84EzoHNDHV55uAUgCjZ7bOIT1qwRFPgxw=;
	b=UcEUYSVzYPmJ+MfSiLfAoKlo8dCoOyTaFJ8wzQp4VD7Ky9W+GsMSsXmUOgpi8KueSg7M
	 ZwpDKzz2c2LqnBuNeFhMZGb+JD7fmhCEVL+MT1FPLVDV6+bh7kWY5B85jxetgGyzNImRT
	 9I3df+YmBRdtATN02ZDLaQQ0xjiYQHKDOT4zf2VPo8vQk7b1Or/SB1o/KWRWwHcfZ5pu3
	 obXVJFUF1yZ+CrJTUk7Dy64xJzrJQmrZQyIPZJo5cVJ0B6CM+4ToFuig9rqLg6QEU6+CR
	 FbqVr0546T6rJt6ecr9H2dhZwjUMRijFSJo9aRqVpnewRTt2y5XVx6TqbOZAVFNzM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HqKUQevg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F57606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F57606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HqKUQevg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5898C1A1ACE;
	Tue, 15 Dec 2026 16:26:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2863160080;
	Tue, 15 Dec 2026 16:26:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1211103C10B3;
	Tue, 15 Dec 2026 17:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351974; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3EAIVZUXDn84EzoHNDHV55uAUgCjZ7bOIT1qwRFPgxw=;
	b=HqKUQevg7fAo+Mb7eJAjAOWcPU6rJ9VvXL7pv+kuzUp1m32WbHMmNJhMuCWspMVI9CjB0k
	4vbUV70IVCo4nD8rMCqGZE5cWhL1IZYlCccXsTwGOJEcz78EizIoBx1CWtB2lDpPfd0VLR
	kufqO7tKOMTCYiv9JM4CtZqxNs4rdFTuqdWV8loIIHnFh6lYmq4aZbPY2NfhGzJTIe5u/g
	1pV99693+B+/nh3LKsKTRpnrJVxncOM/25Ngy5D1Z2H/jzIQQp1gZh69Y0/8d4FdfcMwQ8
	kipRlHqU0X1PAEUnVxWLdz+epBeM+JgcvvEcHwnQT5KYLsHJ8O2HhBbGSYUj3A==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Tue, 15 Dec 2026 17:25:44 +0100
Subject: [PATCH v6 5/6] watchdog: w83627hf_wdt: Remove manual watchdog
 refresh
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
Message-Id: <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>, linux-watchdog@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797351947; l=1852;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=pfqgBC4F2RNtEzLIHst6XDIhMz3cfs26Qahj4beN0Tc=;
 b=M14i4/TUQ4qZW11SSr28fS+3UDVR4fFlTw+ThLnl2i8U26pMaz6Dt/2XSN+VvfNPFYar75fyZ
 WPp1BG7IQowDsiZBlA0EXbxyer54BmV7fQbOSPfWNFcT6z4X21k1okg
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Since commit c9aab8bba225 ("watchdog: w83627hf_wdt: Use WDOG_HW_RUNNING
for running chip on boot"), the WDOG_HW_RUNNING bit is set if the
BIOS enabled the watchdog.
At watchdog registration, the core will arm a zero-delay timer that will
immediately trigger a keepalive ping.

Therefore, the 'early_disable' module parameter is not needed anymore
and can be removed.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/watchdog/w83627hf_wdt.c | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_wdt.c
index 58b2e14cd534..5fc8d48e4fb3 100644
--- a/drivers/watchdog/w83627hf_wdt.c
+++ b/drivers/watchdog/w83627hf_wdt.c
@@ -59,10 +59,6 @@ MODULE_PARM_DESC(nowayout,
 		"Watchdog cannot be stopped once started (default="
 				__stringify(WATCHDOG_NOWAYOUT) ")");
 
-static int early_disable;
-module_param(early_disable, int, 0);
-MODULE_PARM_DESC(early_disable, "Disable watchdog at boot time (default=0)");
-
 /*
  *	Kernel methods.
  */
@@ -260,17 +256,8 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 	}
 
 	t = superio_inb(data->sio->addr, data->reg->timeout);
-	if (t != 0) {
-		if (early_disable) {
-			pr_warn("Stopping previously enabled watchdog until userland kicks in\n");
-			superio_outb(data->sio->addr, data->reg->timeout, 0);
-		} else {
-			pr_info("Watchdog already running. Resetting timeout to %d sec\n",
-				wdog->timeout);
-			superio_outb(data->sio->addr, data->reg->timeout, wdog->timeout);
-			set_bit(WDOG_HW_RUNNING, &wdog->status);
-		}
-	}
+	if (t != 0)
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
 
 	t = superio_inb(data->sio->addr, data->reg->control) &
 	    ~(WDT_CTRL_MINUTE_MODE | WDT_CTRL_RISING_EDGE_KBD_RESET);

-- 
2.56.1

