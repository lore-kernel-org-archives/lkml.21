Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720933;
	b=QRwpLEb6G7nujfCjQR7fveOsJSWUDvt5bcf64U/IDwq4buO45fB4StKQM/tu+hbNxz9p
	 0VS7ScHif6juTdMnIKhREWwRVzwvwNX54bRIed7ks16WH6dAd2zEVmpNNamhu9unPW4hx
	 SmvyJFJDcRarr7YD5v6Y2CcGYKqjWbgj2C0toF79rr4e8cGCJQ2uEm6wzLqJu6x3S1jTe
	 pv6aMyv/NeCwYNnxWSbTerTKldYRoh7C4ciNY++7bgJNysfbnODla71RjaJEJgkU66eAn
	 xQbOT0QPvwWqXJ2tElVmZOcw3M3pFnDF7sD9dW4pG+TdeGXx1IR7qaecyC+0ENIP+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
	b=lqoFrVttoyN3Sc2Hv77ymkg8cs+qb1VQ0dvgRhgq6gmR4yn6TGn1YlfspF11m5fAAOeD
	 EubYQ6SP552o94s7aRqBSbris53DX/CNKfgUPXy5uXSd0nl38leMfCapUP8lLzTuScmls
	 f55j7cTk/AbztQtwLtD55QieF4jKUcAEPrzC5gXAFeRi4kS7lHHqzYDFWNW5r8KJDT0y8
	 J2RiNX1cpTTVGvN5C+3Yajb9Z5KsSxNa6+thMzGZrThNGf38nKG8o0sBY3RNVp+I5glAA
	 31/72H5EqG67DkfFc+UC1PE3fhBga2vQUb3Nd8KEHib8bD31sa2I07/26vCU8jGPPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nNE8IO0R;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED11606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nNE8IO0R
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so264095e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720931; x=1798325731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=nNE8IO0RCuCUjnVepxDKqWaPyM+8Te+nSFsgmwlX8IG0GibQXJGEzMMSKLdaJ0jtq9
         +BobLiBuWpA2YPxy1IOwdmlPcqp5nGWiEw+Kyj+oAcxtx1k15PUeWPoewYoyBM4Hj6kH
         6uWYWaUDWGzULMnHJIq/BT06TpXHdS+ekAYLJ4uGuby5ACHQBTzNHyLhZmxf4D7PP85n
         qvAAavWm7vKBAI1hYehuwa9bsWR76ScmG29+9Y7xSSqB9/oYs7wFU6UmlyjeBKqPkTia
         7Pe6u6b/TWfVAPcWFSyeAvRzew4UhUI9b3a00t0KJBE/jAkrsfjdN7z+Nctrfc98gFZT
         hThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720931; x=1798325731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=pga4bvN2bAqIto79v97A9NlddXrgb89ItZsZ18PF4sfoOIubRX3Uamr8wVmkRtXrea
         16f1viD0JMepl4XqvdfZ5A4GA/yrw7iYSRu/S/usj7DRBkaB8FccjrC3Qjfh47wWr3mR
         Kj+yO7LfwLZ+ZdV9sYa/JYxvdzAGB/sAuv4m+KcfgUHKzhanxGT2eqvjXVUdsGAuJmg+
         VRQ2WuccH5OsUY+16J3AJ+GsmE4gUUTHy8wz5XvEJrX+MdozJ4lpQpQGzwi3RAb08ZAk
         s/2tMaToedS73+WeV39y3kCYO3bK3FMb527tKc0FgzZnTgs/gceu3ypx7Rl21PZVcjbg
         g6UA==
X-Forwarded-Encrypted: i=1; AL+hErGCyljtpQmLI9JANq5jGqiWdAs5ZIONNcL6vEy+EwVL4PdlJpx6BlTfyNised0pJQvGN7Niib2LvWYp9UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2X3EJZ00uXWq98XV3+mjFXQqMM6bcA6c4vNOXW06PCjcx71eq
	qM1CwX97M2fiWKWqTa5KeRJ9/PoMu3UIXbhXPisb9qqsuG5UV0rcDJvH8iPhNcF/mEk=
X-Gm-Gg: AZFdTZc+zQsZTuZWTteTJPzUwtNZGk0If/FCwFLhIofnRv1s26fU3zZpwjj9QNKLbym
	4zbY/YgKp08XZ6tAiicoCckrQVkcHYfDnTl2++2AY+LLBGzzKH+w1/yUVHIOH/e3RpKHMQOVg2s
	qKHPEsJ4g/lBSm1OVWbEsEHg7uBx7cp07MkZmFycZGD8acNLTSq5oFCPi+3x1oI5/ad2VQHV1UZ
	TfzVwchDrGfFxFd6k4a5BH5Sio7I+vaZWya2s/udSqNY69QtMNZv/kt6FJI7Y/39bzTnc+3FOoR
	D6h8TwlMryIQVdJO9HMUXGg6Q7tI/J8bybUu2CYbnyC0PYomEVzRSIiv3zTYRw6XNlFAZAPicyZ
	i+fM9dLC42CsFK9FAWIKadHnb+gn20KmsFhyffzwpVuS8tyCxJO1iRxkZppuAw/gtWVqtXfE/U4
	+qere3O3cZvaVuBg5I1+gt2nN4HQS30N41WfFhIJ7b0jTt2wZyaxDcMXuUeGmPbsVGSaTY/nj6r
	NuanjPtV4GtBkW7LqNZFE87BWiVmkCXU5wdCOe3p22SHLrY/Kww7aUarn5EQzxuHf+6FSwLsFe7
	8h+ogSillOPUK/XLfaDLNtZ6fJaibfAwVe4wQDq+hE80b+Pc5AwHv0ezSBPFp7T8Veaworox0Vk
	hGMRymhz3M4zsff1IgaeFcl/wTxnQ0xWbcvxasl3qwDUhcgux
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr54492565e9.19.1797720930661;
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 1/3] serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
Date: Sat, 19 Dec 2026 23:55:20 +0100
Message-ID: <20261219225522.14866-2-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dw8250_do_set_termios() sets UPSTAT_AUTOCTS whenever CRTSCTS is
requested, before serial8250_do_set_termios() decides whether
UART_MCR_AFE is set. UPSTAT_AUTOCTS tells the serial core that the
hardware handles CTS: uart_softcts_mode() then returns false and CTS
changes are not acted on in software. Commit 0a6c301a2db2 ("serial:
8250: Auto CTS control by HW if AFE enabled") added the flag because
the DesignWare UART raises no modem status interrupt on CTS changes
while auto flow control is enabled, so the software path cannot work
in that mode. The flag is only right when UART_MCR_AFE is actually set.

serial8250_set_afe() leaves UART_MCR_AFE clear when the port lacks
UART_CAP_AFE. On a DesignWare port that is the case when the CPR
register does not report AFCE_MODE, or when there is neither a CPR
register nor a cpr_value and the port is a plain 16550A. With CRTSCTS
such a port has CTS flow control neither in hardware nor in software.

Set UPSTAT_AUTOCTS after serial8250_do_set_termios(), and only when it
left UART_MCR_AFE set, as brcmstb_set_termios() already does. Update
the flag under the port lock, which struct uart_port requires for
changes to ->status. byt_set_termios() in 8250_lpss calls
dw8250_do_set_termios() and is covered as well.

The next patch makes serial8250_set_afe() leave UART_MCR_AFE clear when
RTS or CTS is a GPIO. Without this change, a DesignWare port with GPIO
modem lines would then lose CTS flow control entirely. The Sashiko AI
review of v3 of this series reported that [1].

This follows from reading the code. I have no DesignWare board with a
flow-controlled port, so it was build-tested only.

[1] https://sashiko.dev/#/patchset/20261219192433.98708-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 0a6c301a2db2 ("serial: 8250: Auto CTS control by HW if AFE enabled")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 2afe6c52ac19..908a21428570 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -92,12 +92,23 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios,
 			   const struct ktermios *old)
 {
-	p->status &= ~UPSTAT_AUTOCTS;
-	if (termios->c_cflag & CRTSCTS)
-		p->status |= UPSTAT_AUTOCTS;
+	struct uart_8250_port *up = up_to_u8250p(p);
 
 	serial8250_do_set_termios(p, termios, old);
 
+	/*
+	 * With auto flow control enabled the UART does not interrupt on CTS
+	 * changes, so CTS must be left to the hardware. Without it (no
+	 * UART_CAP_AFE, or AFE left off by serial8250_set_afe()) the serial
+	 * core has to handle CTS in software.
+	 */
+	scoped_guard(uart_port_lock_irqsave, p) {
+		if (up->mcr & UART_MCR_AFE)
+			p->status |= UPSTAT_AUTOCTS;
+		else
+			p->status &= ~UPSTAT_AUTOCTS;
+	}
+
 	/* Filter addresses which have 9th bit set */
 	p->ignore_status_mask |= DW_UART_LSR_ADDR_RCVD;
 	p->read_status_mask |= DW_UART_LSR_ADDR_RCVD;
-- 
2.47.3

