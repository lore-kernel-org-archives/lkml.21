Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391750;
	b=CGQXzvFxjbjsgyw0jAWalaKyPw3GBF9P2ZgAg7bQ7zkB6q5WcTsPFBkVVy8CujKhlWgn
	 xJ20BmoeqRpETKUGTWFk81+IIqt09/ip5PsTIS+RU0hMOr/tEbPsp9Q4AkF0KIQE3skJ7
	 nAFDntcWCViK9Gdw12zKdDjYJSgjBC/h/os0LzS7DbpzxjwaNX3nFFTyTEnWecRKFzTR3
	 +Yc5sz2ZJ29cHVupFlNvF8JeeWL9Z4Ii2b0s8jCq9i7ei7ywqHmUDJMpHX5lYVcW/pxvd
	 2yXnnbpw9BYGk4F1wMezIZfnqd3YO9nuDMynUX76/YZcpwYsN9HGlJq4WheF05eZseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
	b=SCSUQ+9qQWg0dlU1lIP4yx9UuR/0zyyweOii1WXB75D5eguJEQCcxNnthnIFyLITQ5ze
	 gBHv+yOg5rvwjtnJQrUVt+X3qzGLT+dZ3Pj53M0SRTIf0JuFNtLPqA0t5N9KDTmjJENcy
	 WNaFptzPmVZ9vqLiYVIYiMssaHpgmD1tTWE1T+rE4SLImhgTwYAH9JCF9Ux2mROciOXsY
	 S6qLKdXnKA34twUzL5So+rcNaWE6oJ/lZm/+YivIVzsCLZYNG9WOZoixiDFZPbM3FPnq2
	 C/UhleVvYd1a7a+30fXuWGXOKEeSBmOfz22eZxQ82a66TptQVloRguVmh4N9WNeQOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DBC606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DBC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-85a5455bd3cso882103a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391749; x=1797996549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=Rrvn32EHYDzxTTY6GfZcGy4HHoEERAd0EN0Yu4qTlRpQEvgX6zoKdtCBPOiaXMa3uR
         m6YnmMPEOLpZeFx7Y2R8A4U+je8UxMBgafEYyqIW1InLBFu5ZVdr3Tv+wt2xbH9ETeNI
         bt5YSbC5w8YJcUszaC1/panZWIDSFuwUzrJHbbPlPE9z+VDDbBEPQ9HzkHgQ9W/gX7zF
         ku5qV16Yq5M+bxuPLpuUPXYobT+oqBUIWWxIKwCxNnmZ5CoAw8sOHwHS3PehQRYD7xid
         YMI8We9rXS1ovib45pUhAx2fGPmIWtGJfO5aRjNkCtJtZlZ7ADIFg1N7Hgzb+hmjgkR7
         yrMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391749; x=1797996549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=gy2/1E2HIYZn2IavPhLadIx1sRaVR+AS6iYbjIHvgGO4FS0k7pEpHPqSIZ/gg+Femk
         Vqh20vVXDn/ldbns9YPkJm2FiuvYXesUU3AxqjzGLpXeTMNmyxafrAx2AwbF6SYPoc4b
         mr+yRnLKmo6UxxEe7z9GslEdqv+RNY8m55R86Y+vdIE+zfK5ucEGZ2AfybEiAr6Yepu+
         9BLGBh9uIdKQRVlNoWO1aB4qhPS/XqBYOcAiooH04ZNSMpZ1dCS1wTUYPGxmgpAJCOQa
         dSvRPmHGEqh7sO9lC39F/zuj42C+KwN+tTcayTI/Q6C2REeIBLTmnP+J4Yu575s3DQ6g
         tDUA==
X-Forwarded-Encrypted: i=1; AL+hErGWevARNEXt+laQiX+jgWbmA9eIzEmTIT0AOZpWjoX8N5J2LpEgANkck8/dOmOpCqrhnz8vZJJ1DzZXqUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6nTLqTnda8KJ8IT7J+gX6lI1noAgw6Lc+sgEVmYWk368BX6Y
	Jz4JgHhgN6FKHmbNcXKSFYXwgsk8cJwitgIoPKGwQEJ1+Gx81sRr+Jg+
X-Gm-Gg: AZFdTZcv4Rlz+F6sOuFarWVBtSFNCDanJzFh4MzOb2+Q2Mge2dLDuwkL7gJvZF+ko/c
	P1q4A8ljdiTWHteXTm4oXuJABS3VLwzbbr5Do4pRuU4PTG00IVj4sZxlrKHqlsCYSWSMwH70KhZ
	JaCJPTSQ2tXAyHdGto5Ho/v/+prKn9x7xObPZcl8CpYelgQfhCWwi3AzdQwpzYYVjXttfjvdMIo
	oAgKZKXugzinYy4tXkRiTgXIzE3I+mT3y/tG0Ul85MRDN1Q6xmN0nXxGTDmxLA2lUAVBDqSPIjE
	3ivAbvVzkOuWurPsxZhZ906wkgP7X9YL+zsJlJlRle6crifFvo6ZmoIL85iHubirEMyIWf2I6I2
	enPEei3MdWI+CZpy+VCGdGzdVWTeNHpQWygCigj55SS0WlyfmsfvsLhs94YmzuFU2Tk3cR0eeqd
	EqgjQwWc7sB9DLjb+FlAd2BBjqxpVwfmxC+RL1ShJEiUadQF2SNxWcENRlxLWKmrTIF2sUEbGPB
	3fCHTmhz71gF8DdJ56WUbwbsLrPD4BLKlwwm57n8jG+OexN6HWx0IbQkqYi12x9LQBj42yaO8td
	KsApROQ/SuP9nFonvyYi4ykf0/YUSjK6GLGpx7b4hYiAJt3EzN339vTR+xKehoh9/Nr3/RiwqFu
	tyQqGdZMFW5bdVMlTc1Jqr8XBVvgATZR1dmXPfIT3j/GMoeMt7/F4d6AnjNBPZGVQ/Y+tvUglzI
	GxwMLdCSHRPelm9nfsa/zG5qkJX6KVQ5JB9GtagQF2FBsFtkh398JeuheJB8gyBT1hjCfBgXI8Z
	KM=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-8661cc8ee3fmr651927a34.20.1797391749234;
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:59 -0700
Subject: [PATCH v14 02/13] serial: 8250_mxpcie: bound the RX trigger by the
 hardware FIFO size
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-2-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If TIOCSSERIAL raises the configured FIFO size above 128 bytes, a
write to rx_trig_bytes can select a threshold the MUEx50 receive FIFO
can never reach.

The driver checks only port->fifosize, which uart_set_info() can replace
with the user-supplied xmit_fifo_size. Check the physical FIFO depth as
well as the configured size before writing RTL or updating the cached
trigger.

Fixes: 4412f9d0df9d ("serial: 8250_mxpcie: implement rx_trig_bytes callbacks via MUEx50 RTL")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mxpcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3be75d2da1e0 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -261,7 +262,7 @@ static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);

-- 
2.53.0

