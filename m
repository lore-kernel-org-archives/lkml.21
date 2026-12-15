Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321646;
	b=s8Yx43UixFVfyXRkI1PXYrm185J7guS4NeIV5SC33c9jThPasBcIB56mxwfbi+zuPzcE
	 SI9UHDP0g6fQt+BlpsO3MQ9AOR1nNi2nniTCazVindI6g+3kMMUDfM5sUJQVyzGGLz4+A
	 Zv+GMrWgqTL8SMwE8DdrVHQAKYnxVD/MqdeOs4ve5XfJuUJF5xqO/fWek1vaO6qj8ppDF
	 6CVH6O7uTNE2OJ1iJw9SI3G7Kk7ydjggWQ+pGFRFuz797Hm3IMGLexor83AS6WiQBE/So
	 rlSLMdzLJAguSICRu3mMT9r6uYN7VIkg1nKW2jL8D5e/gPKURTBYIvKFLpd+CfsiF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
	b=r8kj1KQ+FsWFNuC0Ts8J8mya4Q+tp1TZWJU/PpW38YYp0KSDAAqCSW57+BqxuGmXdPK0
	 dPtRDfSmZqJMXovrfr0rqxgoFbBh/SXvxmIw2Rt5h4cftHohw0C2O9k7lMQ0xi6vg7Aau
	 IThQN0AGs8CPi4OaWee7o1mu95wv4wsh6NY9CZFuPBe5BIE/ten8PfjRa5wDsoSXsab9Y
	 ctYQ66cn3frlMbSKXRNv0u28ynWR7r04v8WVxgr6J9aH2O2pIxX9WUC0sKbm/RXXEPIBV
	 u8HjV+0EmqVMHLOcbBss4opSUazHmGt/sVKZxTFKqwF3oYoWPH0b3I90Zw+q1K7NK3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCzd5lSd;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFB3606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFB3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCzd5lSd
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71b45386310so317004eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321645; x=1797926445; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
        b=QCzd5lSdTy08X0u+67h+8LrP4qC3fnty1XPdBs75SmXYwDPwH2PWT56L+bWVN74hT0
         PnrV0jpyyZMxBC7nr7Vu3jT+rsCP1VmlOT+NPrF3g9D9O7foGAunQVh8cYlQ1n3jrXlz
         lz+Ba8JKryxK6BavJWZUhbWkq+srh+fctWKSRewKsihE3SbXFPEws0CYmIdOq98Pxkb8
         x4DJtmjUxN8o0jSrPX4/qEnoEorfWfMX38Xu0CWELMxzlAYwtyVbm+F0ioiJD+p3KiXw
         JZm0xVxUv4T/hxwYUL9loXHLHyjLDNGO6P/cQ+s/mXCdkmh2U5FSvhjPBCkTOlXTfKr0
         EYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321645; x=1797926445;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
        b=cGderZTFX6eTJk0ST70nmcvucR5GJ3tRMQq/JWkK1oMdE0xaiC1dwwLZL1900r3K+C
         jLhl5noGVAYpDgkYb21VWlG3xbgr9A7ZgN7HzX8P8w5WvOQZ2DYwqtbE7byA+YD7WhEd
         RqzFq37YC3jKwyRn18+/Slyphhi7pxML+6a9F8WjjsUjSRrV3hMIIMmm4vAbHlRm+Xxz
         fqPx5fVg2IC2T5eA6uME6AcGXTONVJ8KwfaqnpK7JItOfKBzuUDuosKdLm/ItUi3feu7
         BhfYI8Bgksm2sDLPwlO2ECrG1gcFfCiAfmU89K7fe4ZQhIk2VJCcVuroE3il0NsdEK92
         8WRw==
X-Forwarded-Encrypted: i=1; AL+hErGM53OLnRI+soE+So7zvikPrsnEfp75MDEzQ0BH/GP+tHaVCnOaYBCMIN896aav77+a5J8jE4M+XkWcmao=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9dH8sck+twjSlzwZIKY7n+OoKgRNTJ1lyDfXNz1ebh3nR26u+
	pUD3zEYza3fAkFplR5p32Yjah2emEPMQez0Wu/K4PPYx4JHcIACd2EFL
X-Gm-Gg: AZFdTZdB9igtmk8VjjJI+ahnfeXtPauxCAy3BpvarDDnRBUlelbJye9xfM0/wJTHOaO
	XYcA9Hb1dzHI3FALMAsWZ9sxMU4wMjm5887TDMXpR8SsE3q4CeIgCZj9ZV02B2DDlhtS0k29Wtq
	txvpgM1XgfysDOq9bhiv64Qsd3tDVvXE7lXqC74qWyVfPVizYfKOkysJ7XLige87eXpbHjz3/IB
	I1QZTnFm0tSSqDG7PjQeY8m99NMQzsJF3M5pReWO4M9453HB6ElqZhc/wj8GuVzw2C8vQ8AcGOK
	xltWVpsyuwfUTOUqELJbTQxuLh3rrg1fAp1Ou1JQZt1zb0Lm8F8cb9RvpxEyyUtXUtyDeMELKPP
	q35eLpficYOJdOCAZbuNkVqUYd1BUak/DzDenoErg74lnlP9Wrhy143F5HGIjPFtEjRwwBK7tn7
	SOJOeYPP7i3hFK30zo2x61L5IAxSogUJutPMmQUkdTv2aamekDLnlmkx9bhdGuwc58C56hHG4bL
	VxGQtUX6SBM276iDe2vcKnY/+1CBPUuPmGkDawD6OP2a3SIR4sBoqUm0kkuNxznEHZI+FwWqpZS
	T091mRc4//h/PRaPLefKis7p7+fG0J7iVd+2HxWB0h/BG3An/oRIm54cwD3Mtc+viyx3sAr8K7T
	Akqi2wjvjCCK5sjjXVBdseCuyWQAOMgHYxjczd5LY0u380Xk23s9KFVJulAWFFXaKKsL4CHhsxW
	8SQKS4PZHupClaq5YE0c4D2HKal9YCAcsu/p4a1DwDUCovvVp0kz1+Zl/MR6y3yfx+GxMimJ59s
	TW+
X-Received: by 2002:a05:6820:6ae4:b0:71d:ff25:748d with SMTP id 006d021491bc7-71dff257592mr332327eaf.67.1797321645199;
        Tue, 15 Dec 2026 00:00:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:27 -0700
Subject: [PATCH 02/16] serial: 8250: replace both divisor callbacks on
 registration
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-2-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a UART over a matching slot, a baud rate
change can call the previous driver's divisor callbacks with the new
driver's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
copies only non-NULL callbacks from the new port. A driver supplying
just a getter can therefore inherit an unrelated setter, or vice versa.

Copy each callback unconditionally so a missing operation selects the
generic implementation.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b5debc2b8c06..71766f88ea4b 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -819,10 +819,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_mctrl = up->port.get_mctrl;
 	if (up->port.set_mctrl)
 		uart->port.set_mctrl = up->port.set_mctrl;
-	if (up->port.get_divisor)
-		uart->port.get_divisor = up->port.get_divisor;
-	if (up->port.set_divisor)
-		uart->port.set_divisor = up->port.set_divisor;
+	uart->port.get_divisor = up->port.get_divisor;
+	uart->port.set_divisor = up->port.set_divisor;
 	if (up->port.get_rxtrig)
 		uart->port.get_rxtrig = up->port.get_rxtrig;
 	if (up->port.set_rxtrig)

-- 
2.53.0

