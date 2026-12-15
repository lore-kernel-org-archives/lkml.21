Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321648;
	b=kd5MtAS1fJ0elIUK8MFeYRFvs9EZzKZauFyQ1Bo6lFcCyGyC7H2LewE0pLG3u7+5TPF8
	 sGhUTCAGAPTpR9tDa9Yf4+qhWCWXScB3s5vdkn3AUu5y35ZmLFklVXBXG5G5Ug5Hyjlds
	 dHsl6eCf82gyltHnKk+rF/10PKMMyHHXij/YRQV41291jotf4fqncYRSyLgHLuso0qu1W
	 rc0R5RmEaaUIBydbImDpUOSAFtBZbewmJFWm2TIIyvW9ym8wof4GamSsmrbwFgT5ekdOB
	 xhLX0HHu0Y6C4lNDCjomrwtoMI4idguJRLz41cVKzQ19U5spFnf00iRiX7SYrlERbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
	b=vSUtgnxv9yC3Vd3lnFO4mxK9lAL37EL8ssO2UOjD0V47eeWGBR6QtggVcBzKbNfKyqlh
	 cZpa3a6Ok7UEUS93vM6wlBlwQDFFkVWTft8pAnhBxgSF1PLCfV+YmUJK2YIpmRGzHllmJ
	 3SBH12RmxLGzW+ddDlDsb2lCY8ZPPUtQVGhuauWjmcprLMgzpU4/kwRqrqW3BrvICSP9F
	 9uo5EuIFu6Su/mkItn7EbDKPnguDnbnfD5y6PCPzGeu5/mI9eKIOsXbu2d9WTvX2nta1M
	 gffewIiai3cx24vf46j3a0zeL/RsvFqN1JTzcUlzWAjshn1X1FgZQw4FnSLyircCP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLeUhq9s;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81693606A6A0
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81693606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLeUhq9s
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6df5e315bd1so445241eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321647; x=1797926447; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
        b=yLeUhq9sDmV4kERicG1UD6MkFloEbXNkFny8k7j/QnEGhwBC2KMoBPZ4IdIbps82xY
         fIrCMd2GeaN3W7m4o8QehRQ58wKtZN9BDQ/r1Cmfo4P+NJMCFswnK823M1An35x391b0
         7tMZB7fTeZ3ChtoQgD+dSzEPq1bEdA0V6VYIMSejIdxEArfU7phNEegNNJV51C5V7niM
         req5ARzCT6FW348MgxbgeY6dkwdNTRoGo1WJwm/FcRMD6dTlaspeC8cCErdxjs8GofNU
         x0i/DQpMpYYBuDB9keAgP8hG+bqR7nTHqVmkbrO0aTYrw13BsPlcSTApo4K6FC0Emuww
         cEIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321647; x=1797926447;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
        b=RcuDWO0ca/lfrieFpJSj7cuKeMGSGkzDkJ53YPA1sErKHzxq1vTEDZXjEB6txBCp6Y
         0aFjKe33iOdDLqyg1cA83Ommeh0zBnezzv2IhnefWDj3CoObyKfK1NQA2cODsCiERMXk
         OSzYlP0ivrRO7W6G5z6DMd2yPo6U90OBGaVrG6P5AMw9izz4gHezNqgZgZ9YDgAt4iA+
         FcN7q2Mjon5Tm9J9vrh4AzoeziaKqUKCXLRcPgm8eWXNYsQoxdEUsJ2LdkmcEfgiMPER
         knfaz5mhWIchkyLVsvbuMpIhCHvkBDE8lX37O2l5SCGpElikqQGmeFtgN1M3X3JYDjW6
         48cw==
X-Forwarded-Encrypted: i=1; AL+hErHD31Q/mQsI6fNr0UoiJyVccDCZvGSmehzvdf4Bea1/j//nftRloYzPRO4wvBBZr2Eu89DkjSPBKnWokwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kP0LYfEnqNL3MTPpt+GkRDcGnU30VgTY75+Jox01ybhKtt3Pd
	ggXcDCNpMvcI/aq/lyu8DmQ9h0+CvTXpWhIQKI1W0OT5FLRTVv1r2i/D/5HMbbHbhtU=
X-Gm-Gg: AZFdTZeOK9G2ckBYgWbR+NJ7X6/5gvECQ8KxJREniizdP3KWscfjhrTMYgAjUxy6njc
	EoxU+UjxdyRFhhLRCvGotXUt0JVl3gr45Zx97Dmtwzcdeqi5Za6CKHU6NqxUyJl3mz0h34piIyo
	nCWtZRDZ0GkrrQMhjfdrS3lztg8S58DXI6FBo3U4vGsxOr/iGNi4DEjpCzUNTUTbEJ/E3meMMMs
	zKO5lio9/SrZlCn+SpsHz2yzT9qTB5QQY/8L3+1KSEEXg3hzpODOgd+nwpvQcsiFiLpjRj+XLAR
	1y5IE2VezvwGosvI79eqDLnwnGiJ75KRA1WsIzWBH5CGQaKAIdfYoG5ZOc5GQRrrnkSPcYXL/fr
	wTlgG2XsJ2uQ07Hm3RfrTn9QlBWebU1sRfOhci8Ml0rqCsi/Nr25OwGXBaVxxgv+iMdbGXqI9kc
	tK0hCnikvPDmlJ7Yp9H/n1Ust5DbBQiASApciC2rvLysI/n9dpAgYcTg/8j13Z1BDYlQrsI69BE
	Hsr0b7qNBbuNqZEqAm6AEd5zQEGxz54cqyaJckAYgPIoYk41O3VFIPbshSyLxX9dgmKCtbhpyIN
	DelDB6PjhD7uv338QytUu1jyR059RZK/Op4o0WGS99hdqPlkjFO87dLJOYeZVIEN807yk7oRh6F
	s7d2yzEJcLSNnF8JDnvce1Z15dgCxHxMsQmnFUXb3bqb4ffkRUk8rCkp0crSYKRmRNiHV3HrucX
	fUxMwvO7naEPX/TkGeogBPAesk7sVXgVG9IG9Xw2AYGsOk7yY90BIghQezV1c93wtYHxPRfwD+C
	KMa
X-Received: by 2002:a05:6820:a702:10b0:71c:4867:c77d with SMTP id 006d021491bc7-71dfa1b1598mr756215eaf.54.1797321647479;
        Tue, 15 Dec 2026 00:00:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:29 -0700
Subject: [PATCH 04/16] serial: 8250: clear RX trigger callbacks when
 removing a port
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-4-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver is unloaded, reading or writing rx_trig_bytes on the
replacement legacy port can call into freed module text. Accessing the
sysfs attribute does not require opening the port, and the FIFO checks
in the generic handlers do not guard calls to a driver's callbacks.

serial8250_unregister_port() normally re-registers the persistent slot
as an unknown legacy port. The slot retains its RX trigger callbacks
and sysfs attribute group.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 71766f88ea4b..f47a31dd58d4 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -948,6 +948,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

