Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791157;
	b=mNatGUmodpi/i+oX7j9LUwf5OUiLmiaKwtaXxPEraYfu36ETsW6okrlOc8yQvYleoMtD
	 Gkd5DMS/Eq7WR9t8IV2kRuLLUtZXwVBCITDQPpvHUXdxu76ly17sJNik5jUp8eTNJa/Hf
	 67rCTKacVfzWNBNixlExn6UjU7R7hzQKH6aYpgLEhhDuNEPxRdlLB4kMME2W21Bhtj4jw
	 RslXfnaIIQNpmpNMdivQmexpRRAkpyedGjlHvDGuxdAGKxID5pvCinfSaNvU1ALM0AeBy
	 10g23/8b+fNFB+UwCo0qur1cKHwGPnLgoxKXUq0zU7xzF0ctOedtyM1/i6VVMuYkOjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
	b=yNcPqk9/suusvKUH9gLcuEfAUKEBmG6HLzyrd+qQGbh8hlQhYOAdp+8A0y9bnLPf0Q64
	 ck04/UnT060lEKwPdYHeIjidMwTS+AaJEbVBqZPJaCaoPDRJdGIF++jFoWGkr0UFWReq2
	 GMs2FUnjXpKFPWEK3AID1OfxWfxBl859tl9nnyns8TbCBLx3MNlQbkYvXxM9sygfCCeZ4
	 NTDY6/QtsUVFBmPClKf9J8aK7RNjkWIIGnvu55/XD3YnNv4LMnws+0YiXNMJVdpizIK5h
	 RHOzc6MgDPXX8f4lDz733aJxo9GKd1bMZNmunRx99PvYiq4D3GFBAgzQBng/nUX3YJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hzS8U/0b";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD96606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzS8U/0b
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so249694f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791156; x=1798395956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
        b=hzS8U/0bQ2wZfewH17BkC14uVCwAerY81CpOQSxuCo4Ut2ahyfdBZEDvG9z6aFUgkZ
         ia6UzwPK7ypRyczD7vwRx0lj+bK6RYi4dJ2hRuvx/aLusVkZT76XS3iXw8FbvU2EXkCt
         j0N/0ByUh1s3ijCrI96t0GaHp++5Y8VBA3ofOZ+CKUyss5raLgZ93kHPzKNJS4iXeSmx
         87NlMGHZmF1sA3kA6Q7R/c7I7lDnRbjpuQeNvTtdz1Smc6GZF+33lgkRb1dPKf6HMPvC
         LHGFZBsgkgsuSUc/aIUo2boLTGA/60G5eoDczc0AyLhAWZg65aKGRy1fhfmOurp8gD7e
         Wsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791156; x=1798395956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
        b=fFz4UO3m0xqQPcOmUKhZ3dEF3sld+uhyW+8OakAox2DoD33xLWotKqSKot9eUaJ6Cv
         lrNpTPj68S+NSWPuRPR52vdJaWMpFKNMUD/TQwcggFKb8XHRZVe21BgLk3l2X4hpLpZj
         Zx2Nu6vdRHu7MQi/9Ip5VYJekTmpHgtT2rjfdck6aEj7Y224irSiP0HzLn2FV4GaSco6
         cyetafR3MBQ4nnCjIadZc6iWzILl+ocoobdIgU/eR8E/sL0Z5sYkFVT1p09yLDXUXQFM
         u7TKSUBy/dUL3+l5mZla+m927VJ6C2TxpagPIRhh6XdXbtPanVbVDGmr0ZPCy28HEegk
         IeuQ==
X-Forwarded-Encrypted: i=1; AL+hErFlZ61zYROG9jhbTcp2jVK3xJO1iHGWZ/bQ8tgpwYu8ejsbq2TUmHi3AdHCg8duf+0zolEy4yUurF9wIcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxeev72NLBnLul+vExjbkOAFjQVFxXdR/q7TmS3OHhuzFxHqrA
	8suROzgw3HfZmSMdIogxMaWt79eIDrUsPja/6cwN6DDghat7wSKiTyvn
X-Gm-Gg: AZFdTZeR5sDIBlcPInabW6HwwTbV5sXVo0Y5tywBKHPBv1vVg9aTm5YcAY6Z+yNEFWZ
	kCpAuwS82iogDu3WP4NJAGYSOksJAlKieZSAcFf2Bt0ZSLamgzuevO9+ZiDz0AaBxTSq/FluSFc
	XLeLKYuzWPeqkSb5cSr4ojdl329JV3Dklt2CHEZMxZd0AdpXJ3I3ILN0D+cKNtdBfX2hs75lR6r
	Vq5XUISCi0UTS8sI8HDc1LpzEftqCwhSSWMJ5cxqQf659yQxk4YFv/w1paWPWcztfWfJqFjVL/d
	GPTGpPmKHbLlPk/Dzkz5O0NqhmfrhV4SCaNtrXLpE7D+hdyY0FQ9mJfiidfKKtU12nrXUJL5bKY
	khE7f0BoLNCO23TrzBSLo2IoKW4vnGEwxB9pD+rvh+pQDg9+rCXvhN40m2wq9rczon1uLf2obt1
	Gbxsz1NiK2z/4rzq58/ekPmFdlfNFbzH47ApN5lRhA4kgtmbuU2aHhnY9F7MvSeb7290q7KJSkq
	4LUuvUj48fdtRYUkyhb7YdNrOYNVVhe0KkgJZW3FKBXfNCE0t3M/Pjg02GaP6nMGAkSjObPPo0p
	MPjcP5n5GXzjHZbwG6nul49XRGnHC+fKdGn1HU4aVGcVNQi9jQ==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdc114f501mr23447075e9.4.1797791155838;
        Sun, 20 Dec 2026 10:25:55 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:55 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 2/4] serial: qcom-geni: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:16 +0300
Message-ID: <20261220182422.29287-3-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon prints pending records
through write_atomic() with preemption disabled, and on arm64
potentially with IRQs masked for the entire backlog.

qcom_geni_serial_console_write_atomic() polls the UART hardware while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() after
nbcon_exit_unsafe() in qcom_geni_serial_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..87c0aff09263 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -18,6 +18,7 @@
 #include <linux/irq.h>
 #include <linux/irq_work.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
 #include <linux/pm_opp.h>
@@ -728,6 +729,8 @@ static void qcom_geni_serial_console_write_atomic(struct console *co,
 	writel(m_irq_en, uport->membase + SE_GENI_M_IRQ_EN);
 	nbcon_exit_unsafe(wctxt);
 
+	touch_nmi_watchdog();
+
 	/* Restart TTY data left queued when atomic output canceled M TX. */
 	if (READ_ONCE(port->tx_kick_enabled))
 		irq_work_queue(&port->tx_kick);
-- 
2.56.1

