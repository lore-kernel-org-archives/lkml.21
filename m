Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388010;
	b=02rDemB/Qfz0lhwAuV8OukvFUwLQv7Ofp32vi/LRH5bZ8dxBySpRcL2+oOVEdJsDS0q9
	 PUi6AfQ+SDsaL7FGd8HrJ0Cyfqb5tjCT4PktHJWXYRQ2MiN6eXa3/RVBHCMhCkYeozOAb
	 VFdnXz+pF/IOygXrqWBGVPeTSsCwSOf0Mn7I5pmPSTYJUdKejnfFn5y/kxx0DJnWt8Yr3
	 RiEyM9dRo9lgO0pKxmOlHbQFYHWNNPd7wMopexNEDb432Be3GXYkflR8xfn+cdLv4VryQ
	 N5cwUwsHEy5cYLiyDtNi+Uiv2jMXdD6KezBbDpm0JXhBLE/oCn8grOO8EgtRJuL98zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
	b=yem1gR47hyy+E4KTzz1MrAEIshZEg4yZWSMLKtiMct2p8OgRb/OnfsRAAlkGLrZEy6bP
	 PeIbeNO7NtKomdnJF3CbE2HPcVJjVF4lyQIaC7cRN3y+bYD2M2eqcIOPw8OPDoWES6hG+
	 oPxeJPO83AYKbBZos7Z8AZsNN5c2WZT3VFQBUt692l6Wr9rRvqA2lEEtirq3FsuW4NL4s
	 I3nnJLl9IwfoW7T3aWC/ejIISwOAj1c1ww40DUoZH6RT9RSMc0+l1jhbzdBR0yIKYwTxJ
	 MGWd92ABZ2LKDVvbXKRHIXzd4ETpuyIEAGCIibhdm4mdl+CWbp3i2G2Ou9iHdRYJ32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehVl+kcN;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8F3606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8F3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehVl+kcN
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643e92736eso919203a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388009; x=1797992809; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
        b=ehVl+kcN1/LGq4oWiccuKqKA66Rd9XlksCYnDM05/zw0LoIw+eeN4lFZRNO518VB1g
         cNY0MsEr0KYEGj4aayMVGr6N7318zkWsxyDZI0Anjxn3JfEJlPOOj8k+jS1Q2vAAoTQz
         OYJ07Teht8WUk6tqdxIkupKXoITddGu5un09pvISwuTWJb9V04z0gOGaKQUU9/zSBDI1
         rd7nqis3ytKYVvLfPzc7zgeOvZ1oR+UJntxetXdEXlIkM2i7ou/MnfdmepbwJn/o7TNE
         xNRPmuCyJe2GB/wD6d1bEUmhAvvjE/Ay2gYoq9Jp3FudhDtNSeRUa2lPGT7pWsXqh+qh
         vzdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388009; x=1797992809;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
        b=ZibcPXbahtRNJQAn4MikAAU1ATmOGCEEdnDy2d/zlq3XmOqlyMeGTWvXIfUGhz38ao
         LRBpFCo0mtR1tvsZ4z7dgVB+eMFB5trAIcvMRJI4VsCvKtgVSDM2+wKCzr8caeAO1zoI
         z771AweyNF3oCAfdaFJQy+KCvLieTns3Z9BRykXDGBIVky/3FEm6y1r5XwyU1EP6AKrD
         Do8f8/aRY74HvCFYTmYxw7bipJf9rhvzwVyUXrn6RadWW7mAo268AuV8bO3eFx4KSLqd
         PCHWBUnpbWDs7GAwuAmL7+HZGirsvRYqQopoHwPMgQF8B7SHwNC27raLexPU5q3DAORW
         cugQ==
X-Forwarded-Encrypted: i=1; AL+hErFwXLGIxnf+RRdgV+t18F0U/J9T742urEW7el9/R5PGS252EEm22Zv2qXq2c9jZO5KwsgSe9toPSPmNNAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfTdtPtcR9QmRJ8sOSqU+H5rpFMTnWy5suuvjBLHBBKO4ww+mj
	FwUukHezHsPnIr/SP0s2YlTnZDzD03cT8sX1VR4IKcQpQSu/dHNoiH+Y
X-Gm-Gg: AZFdTZcPrr78QgcOmQdByY7TtfSvIyvyEmnQZhJMMu0Hx+a/OR0yPTHyrSv+YcWwtrN
	Iq1nVSAtef1j0PSD7wyckvEzIVD3xMEFJoWqzVXyGU2fFysAh12ZzTlKIhLHkzmrL2ZR3LJth1u
	Wc+yAgKDq3qaUYAfxX3OessOYe8HR8FH8iwLxA9t12O1LJP9fbtHV5P2xRz52FaydPUw8bKT11h
	zjKeV9rkUXUWxElC2/QJHSqBIfzg+OI7j0IK9/OWLHKr9HvWtkxfLak212L7eR5fHSjWB8U9UiU
	aRBAMLSJGpZUXdsYs3Vc9zeRiA/HLI6PBBeoj2K5wVlG0E8S1/dctiIIHFyWOjWdnfDXhhmbDbL
	kYKmysinq5He3Rt5qioVLD6afps9OrBQDVYRq6vKVRxIFnEnGVYR4lKiks2nObyx5rFxGmjxMD2
	fGXdnQTd98Ks5lf8nsDBuf8ORuAd3czNqXgO/TkgQPiPHg+Cqfu91Uhx+PVnsXshqbWPE6yWknj
	0+ThtPj4yH14Wr3A0xxNLhL56ZSUi8uRfSHJkEngjvOjEuWbwQYHs4gujx9EXxZzA+WMRa46ex7
	BTBzGeEBcHf15a61gqBTNZZZdIMpJVOcQ/E1q71Yq7NDWvf7PwygQF4SU8t4oeyd95GJ9c8k/wz
	HhlARIPN4BU1MPBPF21FL18py/c8H3QsgjmcskpMoRSiSoF0VEolbu2+mw9BZhNm7P1gFsHVG7S
	VN3g/WWBc3eGMet+jKHzJwqIQRbKX5pu/azI+HSHEBrdqArQLyC84A+7dWiYJyjS0MxavUWTwe4
	Ho=
X-Received: by 2002:a05:6830:2684:b0:864:4b22:cfff with SMTP id 46e09a7af769-86619749dcfmr1482601a34.30.1797388009333;
        Tue, 15 Dec 2026 18:26:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:38 -0700
Subject: [PATCH v2 01/16] serial: 8250: clear divisor callbacks when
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-1-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver unregisters its UART, a baud rate change on the
replacement legacy port can still call the removed driver's divisor
callbacks. The driver may already have released its private data or
unloaded its module.

serial8250_unregister_port() keeps the port slot and normally registers
it again as a legacy port. Clear both divisor callbacks after removing
the old port so the legacy port uses the generic divisor operations.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index ff6a28f612e1..a3bf906e4c4a 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -960,6 +960,8 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
+	uart->port.get_divisor = NULL;
+	uart->port.set_divisor = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

