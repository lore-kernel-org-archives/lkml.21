Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708282;
	b=mT6UJPzLcyYfT4HmnWiKRH/9DXKcOF0s4Vk228OTo31YKjbgBfCHdr5rdokq3j+zLIIu
	 VCrEbJgJd0MUPkyldtbjXK3+U9p2IWTS3GBtM3i3kTesETCClng2ymWVLwOrGn8Noh3pn
	 EUO1AKrIEubVD+z32dISlEYRNs3e9hKOZbiRfsjfxISkViTf+x+1gO7I+KYQ+00FDusoM
	 eu8nI+WJH1b/wlununqKiHCw7AjV3CWMHjRWzw+zL/xp49vOxGCYmwXtHHodbpNKl8NO4
	 iltOdCc6o1HMArKDScUSo6HMwwKXnj+xYsJfhkAOkBAfXnw9UZ1WWJeEqJrjuwfziSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
	b=Ol+69YH+LHfQZxPAM72NBzUgfZC9sZsolWCc5ZmyKzHrllLTOzGbQZDFqMsQ4ibH/SYs
	 PMN4MXedvscX9+7lJlulp43PbhBktjnb53DsAf3Ke5enY8HY9wcXY1+jW+C0/ZjVg3KbR
	 +irmnc4nIZxym525XWwfzn82cCON7ZH1vlLbZND/91zfkWT7p0ThoV+q00k7C/KzlNBA9
	 MTGN0hirtKNKqxzlPXPl0AQomG80DP3X5f62apedHyUV7u83VpYtKPEg8eoq9X2WgLQHq
	 Nw6M+KP4SpDNy0c05JX13XB+ckuhQGXfsaayDO6pr+isUlaLBcfLIK4GIDenV1yRhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=auhVZUtU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A099606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A099606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=auhVZUtU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so25791025e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708281; x=1798313081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
        b=auhVZUtUokQhzUkevCmaqAg6hu1QiXNwsnMZKHh0TRCGo4h2RSLzXCKL/iT3tOFYp9
         1ZOoNRpZy/djQslTD0mzWfn5EAznLf2hGHOplKX6AVgF0NsoRUh5HD4g0Z62xgebTMYr
         n7T4uD/z2ogj0FeMyhaAnWBEOuJM+zNTyzpOKHzggoTsapFcC5TUqK610H3XqvlVPlIA
         xBeWTdp+V414AhdgUXCV250WwTe9Dz8BLpdoBkW/fw+Ma1uzEaRusoKT876GF5w/B8s7
         KxxI5eUe+PHZDqfC0T0iGdYZ/wYNEMwpRR6XfgdE3QTGljaQAcgCRobCj13Qy5y7WLPW
         2pTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708281; x=1798313081;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
        b=wNMkNo4yunqWxGAfC8s5HJDazQiBam14S4kTYgIF1RXf4KxX1lfSf+2d4z1xQAEgVs
         AOg2p727tr5cNXvm7GuKkly66TxjsDHSd/vF5YYEB1iOBtkgyyeZ1OfPIjcuhvs+T944
         7p5JqErGFLitWT4O3l7BLzbx3/+dBmGqzzr0Fbrxls1pXbRzA/N/ah1dIE6T9eQst68Q
         ni9l2yEDOC7yaL1lsfMonUUbhXbVWhlpl0H+kEymrwXrjuPKMnDefVE4NLqkQ4wJOCXu
         G2/qAuTCjV20QXpP7ieeMYnWhpZaGv64lbWvX5YbAwOstDE3KPmG5WGYmMiAx5xhkLA/
         zSJQ==
X-Forwarded-Encrypted: i=1; AL+hErHWm5nyFqmHmpSI2hrFrLc0Qq1n6bOXwMLUqU7iifsULtMjsLVfHpdyJhSv+CTaZJIgkFM2tq9sUfEeFd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKcaNFPjx3xW/3D1vDB+TvmdSnexROT0WalRr66aKDtXRAwiRc
	ARxLKXIInPQRmaMFJuO5/NzT05cAeF1yLf25/G9bJcS1yH7ltbD9OSuwZerZBOoRMqs=
X-Gm-Gg: AZFdTZc2uNbbIfvG1rwBBhxlTSTgS30vWVmAzGNRR0pk7j/0PJ2NklP7OzG2PLD/8hZ
	710qWXmK/GooeclEgJ4Xs1I4Pn0DTENMtSnAH+rFcS4k/ZU4yUBMGkT3jyHMvhATh21RPn92CDa
	Uug8nCmltdE9nKouc/hJq6Nmf6lYb6ZrBCBsPytNhk/YWjMQD14ctAjk8Vzfhnxbr5ZOHlcViyM
	8q6jDRWQcctucrfsqsEvnxFOcJzhDzvKtM+//6QCnAhxpbXIp1kA1VSZvLbyMgCxEPVsYu5GZkV
	c6A0kahEMvd7j/3FcN31PT64jSdVqqMwsFQL0imxEJubaiwZZGw5a18PkvlB4sYyCIP1Da1nIEl
	iMbu8zgL3drGFrJfqoTmK/jDaO5ijpfGaHF4b/ubWUxn5wGzPco7ABbQi4bVx3f12irySmhuP2N
	UEuCf6FoA5j7xFmJN2i7sRQ2z1ZRIECR1+cvgRA8nddzg3w2HUqtzuQzgYxwO3j6yN5gPh68+St
	ffqqoX7njO/P3LsDBBouoOORT9EYFrLy54/vqOxHtWUGvIy22RYw6CzHnUmBgVvCPgkGtmOuVab
	3O6Xo9P08YfFZcpZ0JMuHnOr3UgooimaznzhpCkbeHfLl39QGMwEZoCsmcXl6+35yJL4aDEpbAV
	jutO/aUCejD2cNsjRVHIHEj1rDOAH33/N1kGX7dH//p1DSq3/UhHnirsyM4z2p8KQJRhSOA==
X-Received: by 2002:a05:600c:8287:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bdb2597d9amr43298195e9.30.1797708280803;
        Sat, 19 Dec 2026 11:24:40 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.24.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:24:40 -0800 (PST)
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
Subject: [RFC PATCH v3 1/2] serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
Date: Sat, 19 Dec 2026 20:24:32 +0100
Message-ID: <20261219192433.98708-2-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219192433.98708-1-varadi@v-m.hu>
References: <20261219192433.98708-1-varadi@v-m.hu>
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

serial8250_set_afe() sets UART_MCR_AFE whenever CRTSCTS is requested on
a port with UART_CAP_AFE. MCR-based auto flow control acts on the native
RTS and CTS pins of the UART. Since commit 4a96895f74c9
("tty/serial/8250: use mctrl_gpio helpers") the modem control lines of a
non-ACPI 8250 port can be GPIOs instead (rts-gpios, cts-gpios). The
native pins are then usually unused or muxed to another function. If the
native CTS input reads as inactive, hardware auto-CTS stops the
transmitter even though the CTS GPIO is active.

Set UART_MCR_AFE only when neither RTS nor CTS is a GPIO, as
omap_8250_set_termios() already does for its EFR-based auto flow
control. With a GPIO line, flow control falls back to the software path
of the serial core: uart_throttle() and uart_unthrottle() change RTS
through set_mctrl(), which drives the RTS GPIO, and CTS changes reach
uart_handle_cts_change() through the GPIO interrupt that mctrl_gpio sets
up in enable_ms().

The problem was reported by the Sashiko AI review of v2 of the next
patch, which adds UART_CAP_AFE for XScale UARTs [1]. It was found by
reading the code and has not been reproduced: I have no board that uses
GPIOs for RTS/CTS on a port with UART_CAP_AFE, and no in-tree device
tree does that for an XScale UART. The change was build-tested only.

[1] https://sashiko.dev/#/patchset/20261214133342.69714-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 4a96895f74c9 ("tty/serial/8250: use mctrl_gpio helpers")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_port.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..b12aac3d1fed 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2717,7 +2717,15 @@ static void serial8250_set_afe(struct uart_port *port, struct ktermios *termios)
 		return;
 
 	up->mcr &= ~UART_MCR_AFE;
-	if (termios->c_cflag & CRTSCTS)
+	/*
+	 * MCR-based auto flow control acts on the native RTS/CTS pins. Leave
+	 * it off if RTS or CTS is a GPIO: the native pin may be unused or
+	 * muxed elsewhere, and an inactive native CTS would stop the
+	 * transmitter. The serial core then handles flow control in software.
+	 */
+	if ((termios->c_cflag & CRTSCTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_CTS))
 		up->mcr |= UART_MCR_AFE;
 }
 
-- 
2.47.3

