Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378402;
	b=1uEeTbkijIdspu9TdX7e97hLFfiMfVJWtoLxBY4QvDhbupMKfAvvRGuZzw9LwJfJZ5jr
	 Vrz+hgWn5RyzmAUslOwUcmHexjx68fNPIvK9v/S7jx7J1UJCBW5v+KRPmjlTWiMonlwxs
	 d5GVQwjEtCEhFIzu+/35T/Nmue0y/oIlGM7oPtjQXLBU+PEFCbC7X5HOeVWEJQVq+LILB
	 pInSNjE49Utld0SeCmabgPvCagxToA8CyZL6dPc0F+n2BNBR1Y/+IQBGcIvCliyRXVLC5
	 rP48Q2kB/oefsx/igjSjRQuOkF6vms3CQ7lfAwurcXvWEkHIilxehkRd1NdM6N8ZFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
	b=4v1PCVyCg4T8ja5U7hrLr4wydl/Dl1uheqCkT/sZrf+BOFkW4SUI+Ae+NQf2EB1LLNkG
	 /atWmfImq9XYbjOOuNY9r29vqzSmcO4eMJSGy+MFALwXoAuD/hqXcv51SxKeHwDPKByXV
	 QtLv9k6pYTtMZB/GgSUzJWXMbhuj+htd8lSODPHdnL9R1tSYR0GdvzeQ5SpUnmEHdFyNM
	 ELflIJfiv3a+zZFVcaN9oif5TQjF+iKgCFbTICZufuaeTmbBk0B4Clg3zV0TKblRBdRvR
	 Y5DjdVpuARRTApqI2ewyOYsPYIl5tWFG541OOqNV40qTnL5xioYKgaRAzxaNnt+G3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWyEPR1U;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C2D606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C2D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWyEPR1U
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57e4bd7fb1eso287867b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378401; x=1796983201; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
        b=SWyEPR1UKgED0TX7qfc14dTiXxquBnGhDk2DnX/PyWea5IB/XlTnIAHqjhoCyJGumE
         PbdZyOFLav2048X85ujht3Vh9VtMbmKmtZCAllneeaFqEy+c0rX1ZiLPfkOJt1sPAjur
         Bm110uqvGtBxCF2xjkFKCvdsf4qH0FQqrrPF+DBpoLf4oCEqXxhvytBtaMrUKVvB0ZMA
         Qs3POZXVDo5WDEJKeNyMnaskFXJ+h4HzRPJjgL3ShZ/kHaus5exlNV0hx3T4K05aD+4e
         oyU1XVLHRHzpewe18ELQm//hsjQUyxYbRC6+KDF3V4eVALxwaPU490GctBkOaU/w13fq
         bDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378401; x=1796983201;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
        b=P6T6PeY7tZDnBCJfUZqvPx31mvXe0VxQYvmyATL4xk4FiyI7/YcDBhOgOaGl5kiP3y
         kXWUtcSGUoX8lkEuPxfBrv/uZyLgZgmnA9kv59/KkGOTYxfDCqO9dDLmYdgiNY27CUhQ
         Fgn2Phax69tt607/zDPp0Ceaunv9FZGu+nTX8UGQZrbWfepdZqStco8ovia15fOhl1ec
         T8pTO+fsDISa9EyMxS704ZMAKNiMsT8pjU7H9rsID7TXJ6dwURMxhrAbiAL+Kl6KgqsT
         AC0DyntfWEBffE3iWj/NkwyEYWDPbGroMjy749Kp7u4QmhljO9Uo6zFFP3oVYOVv/zoB
         sFYg==
X-Forwarded-Encrypted: i=1; AL+hErFNUehCil5ac/IGTTOdNoj2Hr9jE+Gxumdn3uU7tXHBGqPsG5yrnlJG9DOidaSHCx4IpQZrQOl1V8Om8YI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZMXk6lCZd53vbZjtZ+42ZVAecKbieycu54sjSHZgU2+v+tI5z
	ac0KFNRPYfQat+3bSwB7fGF7oG7oNF9Gp6glnGpWackePAnwSceIsfG+
X-Gm-Gg: AZFdTZex7z3yoNvFOwwQG7xsRMOLh9ORh6JytUDGTSIbnq/slLaj4rTv9GafEPCR4Vs
	iw+CY+Wjj+lAebLtUejJ1mqrElFctIosCAgCNVi0us5zgbv/+h1jzBx+9nBerRmgIYXlCdn+FBd
	xmLwhUFRKhvTtcXy5gmOnTRlqJl1K0Mm4EkNG9MhhYH0tNIzS9tlDzoUC0X3E/EmvI1+naBdRgo
	XTqJP66s1myfAr/9ESuL63kWiYEM6E/3v4rQQUYhLS92H0N0UhvoUn4gwbemVIHcoEYo98wA83e
	WRD1CZ3HBreJflxq4MIX3Hpsb04ShlmMN0++R1ok43h6Twji4ft2wqjnslK4bzAUKxjQb9G1apu
	+qpLx9HscdYueOdchDlas7Xb3YXtgAH3uA6cN5cIcfaZ7KeGXfC5voeOUYCAr9NwBitTQFeuV0w
	mLd+F6KbdkWHk1xXYABwSdrqlZhnBW/Sd9oWB0L3FI039tcjk1vW89zxAOksB+2hy+88R1NbBsq
	v6+WIV6z6rqt/PxhwY6EO3tXId3qPPrvcm57CmfH3pysvlkoV8/5rUcrbyt4SvhmthjCdQby2CI
	Nap5wCy9sIgcgnUYn3nWQhW7Fm1BzoQjtQ9sFXPA0zCKzB0Mh+s2nk0YyR/u2FBglvw0ov532oL
	f2+LNb6crhcMwH9zvzl/xLRHa25rmc2E2TgLBAv7z+ch4Fg22AI/lQRNoVg80ieS6+4AOBXSXt/
	k/8i9/+L7DT/b5Zh1haqZ+v2pUy+5+Ze3zSP3KVsjrjB217oPESiyHHQ==
X-Received: by 2002:a05:6808:2211:b0:571:b166:3d76 with SMTP id 5614622812f47-57f20713088mr1243428b6e.29.1796378401505;
        Fri, 04 Dec 2026 02:00:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6f8c16sm1242937b6e.13.2026.12.04.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:00:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:59:53 -0700
Subject: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPTW6EMAyFr4KyrglELWVYzT0qFiGY4EICTQJiN
 OLuTQap+0r24vnn+fOTeXSEnjXZkzncydNioxBvGVOjtBqB+qiZKERVFuId/NYZCpDW5Ay1+Cj
 AUA/ugHlRE+wliFJVFdZFP9QFiz6rw4GO142v9tLR5BtVSMZpopMeoXPSqjGVQnjwmGDxCKk9k
 g+Le7wY9zLZ/AcnRmTqbnKIQNWt/7xrI2nO1WJYe148Dn+2+Hq4IC+e4BCbbAxh9Q3nmkI+obM
 454vTfN067pXhM9nt4FcjzXDtUE9jws+jzP7eaM/zF5K+TV5sAQAA
X-Change-ID: 20261024-submit-serial-8250-mid-rx-lock-v1-21c66e80df80
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-mid-rx-lock-v1-v1-1-2b9afdf869d7@gmail.com
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index df721418e97e..81a1081abfdd 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261024-submit-serial-8250-mid-rx-lock-v1-21c66e80df80

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

