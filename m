Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321651;
	b=U9IjmyjZovvFhQf6WR3fQM7aXpxJ5IFpK78eIkEKQhDWp86Grw5dlL/jP/VemeApQDcj
	 kylPESu+VpMOnOcYbvV3EZCWO+lNnDRKqJvqVGmjOipngHBLZ9qWoPMhixCksyh62S+XE
	 0+GXpMT0ri6cTn7ulEB1IE2i6NhKtMkaLzBxHA9ukDHlLxCS7ozZsFA/cK9KL4LzB9T+e
	 AYotrPvYlaTirMBw2UFj2QJbdRQWfFx5QTa+K0CQT/byp9VK++nfu9pvP/Tq0f6MgqWQk
	 lFkqnGSY+O4h9gqYQjgtn2m17MkpwDIffBVBsL/9ogEpm2yoejjjunVJljEIA2tOa+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
	b=LmcLUK+cwqirQz14mw7CZQQx6AJ/l2UbYQO48JYaB3akV2B4jcbS0K86qV7NQH8EOI2M
	 zSfFkEmsA2wCwNvb5FiTBU7EP7AfRtv6VJdJMWVbue/C6aDSsHBQCJkJG4/lctDdikcQO
	 TQID0gZ0OKdCK1PaRIdiX95dKtB1nnxBCwk9QoM8ci6j/ZVxebfpdk4c/nnvR5kBl9NqM
	 FmKbgjI5gjuASPk+3aHUhKSOfjrfKkyUqjOJ1IVT09y/E1sFW+DeP5I6ZQ1sSyZ086MC9
	 efmQfO7crfr/jUj2OAa6XxUIZdB4bF7MYBZ07pK2Vyc80OM4FmT7rg3h5BC2d1JK+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EAA606A6BC
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EAA606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71dfaafb909so208695eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321650; x=1797926450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=MxgpWY5x7d0TvS5YbZucz/QT4uUR4/4nE2ZQJBCBILH3dn43NaazrZM7lmzsdQZTuV
         lTuHGKBlvLrFVFdEE1g7mB9cwRRvYwqf+Wbt8IAc6byOSWT2dJ64XZjGKVvVVSVBASRp
         aPpRdFbA8saFJojFezaH0/djAqzk+NSao9RLOxVQk7oLp/58LfVL+xtrbguN3vZ/dwUJ
         0zt05trshlGCddA/jq+VfA4WJtda+P15y0XmRLMaP924hE76evgSvGs54LTiiTtkF3j5
         E2jrlkJ/wRN0tDDxqLZ/R9iMIV88EJ2TePKrfmDPXtrITXdPH11gcn+6sLQizCzKnlEB
         9a+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321650; x=1797926450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=nrNnxIk3qiQ0sRWbdDTgJElbnzWCz6GK+RYd143vvucDghEHzT3u92DV+bfEXGD4dF
         GX5udbABdfBX9u/SmAZ1/ZFepkPs6/D0gOQnAoS9FpNCKzuUXAtegsL/NDsbKB7BruCt
         RqRqkoKdyit3JcUaQQqebdXrQ22fptaq70umT2K4cO5vGXfkJ+ATboF+0oUYASVNqZ8O
         IwJugyGxlIfy+vKfs68kLW+hOWpict3oCAU8Pp2WyWnPUjVP8YSlovNsFR+fjSlKu4ZH
         zZkf/iqsPFjnvcLhB6OkUCsLuTrHJP3NOyYv2mdXz59S+Pp3j+W6eWjdQPDocjup4r2E
         sC7A==
X-Forwarded-Encrypted: i=1; AL+hErEvEEKvZ7E0D+PSGD3E3vc+Xm+av082CIYrZMUW1g4ePrm9bFCPHFAruHXTu+gv2sI0xu+vWgyn0jnuJ7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w6FmhcQClvWvOaS+eXJtiRDfujxQTtIcyQe9x4PocPblQzXNv
	zruaPfEkfMoBjkYU1hs3YA1k8GxOwIVQZDsm2mSWPcHiOiAX02t82xLJ
X-Gm-Gg: AZFdTZdrWKI5PJxTv9pK26cPlNlP5ILfPpVOeXH9YmMIPPN9DIJT1lXWDGrXJ0ahMjd
	Qy4eJrni9qPIl0PCuh0ZXV36/zCfOKCugPpCyYqOGpTOsNZxjD/1BFRIdf1mMVJSTsc+MlQwcgX
	tgvDy/BT2ad/KvhW3i/qfDRHOHaJg9O6BhGUiV4Psfodva/tz4MXpuI84siDdVfFv5jv8bTfdnQ
	gW5TYDGt9mib/cDGqudZI5/N1PZ1nPxGmPtNOtGHVtq3iKOAHQgYPNtuU+M6QG29vmd3EGLSuI7
	tkDwq0fizRbEWi2i3KvTlA2uksYflgSgvyjDZakVRFmhAmt/v4quSidGq16AH8pFbGcz5HTDgJn
	tgIVxWKY4Kf0j6iGc5wE+fC4x2bfhfT//2u66P4aN7rVAeiX13EKWfUIT2FxeT2UzJgSZh+TTcU
	4x703NmvaTop34LloBJSuzRO0MovKIEz2j1M6/cQro+YdmLjtUEBdzIVWdK4uc/HZfn6hZmhi9l
	TaKa5Xv4WrTVvm2nwcW9xH7TXQ3IFQfljixTYc5mZpMpZT9spaSAX/26g/JEK0cSRjsCVzfrfYZ
	yyK5lNbPlHysBPSEa0PwX+hWmwDXy3rm58cqCu/mZqH/mzBu5JJQ07F97rfj7i3v/CYR2meOtrn
	705Cfzv6mkcFGwDo89kUOQFwc5ZU9CfpZ6YTbkL54tdjXE/ZxWpNGetOoZ/P8XFhVmiVdrZzklf
	vnDp5d8jwTgP27fbDWiJ+d2SmxcmwYntvaPSz1wvqf95u9H1txSurKP91Aeni1Ut291SQIsoPVN
	yGKjsnlR40LSd241j5zQJFAkg==
X-Received: by 2002:a4a:d559:0:b0:71b:51b:368 with SMTP id 006d021491bc7-71dfa0fc6c2mr798920eaf.31.1797321649849;
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:31 -0700
Subject: [PATCH 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-6-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>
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
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

-- 
2.53.0

