Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553998;
	b=TMgbDcCWDWg3zox26HbNZ+lwUz7XgEfCA/XWy6f7QcVelWsdYDPQ/WLaBO3FWhb1W6V/
	 G5PcVjcDVYNQvIxgVPsce5MOldMJ78NyplyAcFi1TIVoor7bPAd9ajCAcbDGllQKuG43E
	 A2sSCuz1zVxkxomU4TKPu2vXG8Wq/Rx9Mdq+jfW80K3MexXNTS0SOtHYuHKK/mk/1eI21
	 nbpeJKfI7dOqSiNGk2pwDwAYc8vxZMTkEB80AZItRKtrna2C4bogi5t8tqxmuNV9M/C5h
	 sfbopY4cbbDtoJuRozATJ6LqImncBH0qoLqZw+hs3so75KXkgqbBS1Ok8zj1xI70hHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+D/CZU3CZHch2eLL207fujiLbcJkY12e/nf84dAa9Cs=;
	b=JYb0IerRI7DYzxjqhiV+Q7xz5tnnB/4GOB4mviQ26JA2gVxAQw9BaIALYAigauwzCGbM
	 EiQuTUBbiwkP4/FjlxGmzEoT4uuQ5TxNx94mUwaZjLR9RAizkuJ2jeye5fJWoiTOW557z
	 ARLECPdP2+fIPeP6VrRmaTvMES+zf16jg5dklr2yTWRpFe3K+b/2JFUY1WUGRHVq+oEzI
	 D8G5sMSr3KvjabffMmvu9CcZntt8DfCs5l3bnXOUkKx9NKj4dEqAZM5nvQ8yIkk9sW/W1
	 qsDxiN1ayLPyyWi4ps9HiHJMZ2isHilEA1glB9qF4c838lc2tf8MAuItttiotOK6UqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwtnhBLK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E488606A696
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E488606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwtnhBLK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f151f8c807so3450831f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553997; x=1799158797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+D/CZU3CZHch2eLL207fujiLbcJkY12e/nf84dAa9Cs=;
        b=gwtnhBLKrKwOyIVfHh/XwMofGiyKFK3BOopwG8ma8XLWPIibcxsK8qRymDi5bTK5EL
         sOhQ1l8SNVd35T/4OEMgvVOoHaALuO52nNfOw+xEUuvvB03xUeXX21zxxezadK4slqP9
         lL6T8IbwR/Xo3u15G+ljt2L1anTHToEcqTFXuNqwrZ4C2rSCPzJJwUvYLNvqpd/3WiK5
         o9wjdUi6wzD1wxqYRdtzVQKpfwe2UNI9fj0q3qWMC01HVR1fFSShO127D+g6scyrT5EL
         CmUKZp0xeYiCeUCMxk7HaQqSNvdsGTBjR+llLUnQW3FZQz2RUtTmSyY2sC050CyTz7yi
         PY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553997; x=1799158797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+D/CZU3CZHch2eLL207fujiLbcJkY12e/nf84dAa9Cs=;
        b=IUW8PYreuOj+zLL/U6TDRSdsKWAJrEnjZdvrPT0H2IDRkS9lBDFEKaFkmIexqCaWJW
         guKEWx3jqAE77lscx7W+csModxAmjkxIoCaxEFq8Skw+71AY08Ze4LyrW/ADumn9kvU/
         pv0cHvuL9lTvzaLRDpLc3YWr9HMzw8gA4KIBDyM3VPb8SvVw+0DzHNusLGT7KY5/F1w5
         cdteoUK9BgR7sE2cQHyowsl6L5BEli4VCsxCwNsSaRoEUPdFwIr34jlcugeF6LnCexyZ
         hVBRhtxamMpyBFNdHgbesQLLLDdAWcL0CL1WzRrcv/H2eOFDwpxWkBPWyRCuh0JyhU2e
         HC6Q==
X-Forwarded-Encrypted: i=1; AL+hErFwhWD59c+IHuHPnPhgmqRgYahxf7G+nsnDLbyLp8P9GuW09nJ9uiiVLE07dGD3TdO2zY9AYm0RnTF0PmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYP4KMi/psdVt6foqp4XpKB/FTikixPt8mjM9m0iQoxbnomEWc
	q1rvb8dbffVYCACVRL0nQiVeE1Bi78PfbvXz7OqqqGSYJTJWZt52y1ko
X-Gm-Gg: AZFdTZc9YY4MYMQUS4nD+QR3PXI2bt51ZxsQJqVAMo4K5pmks6Tk5QYPaYptdcXUzc7
	tFg7Exb8uvAZTE/Eebam2aSQ8jEY5B7+N3XMOf5D6ZCYCZskB4sWsborTOn8qIMXzqx/UN3yz2W
	bbh9sCUeH2CAmoA09ZvSHxBnlr9cxaj5FV7klts9QFD/8OuQStna8OEaKhfqkqVACZYIjb9q7ai
	vuizZUoKVmJf/guvzbJVSahnNiPXz4vDQVoNJetD0QOrmo1GQVReXNWTb7DWQaiKQYqQ9IMU8h2
	nwfnLmwwAxyj35/zeHj4IdalkQic7g6VEsPOtErwhmOLz9UduYPelaeRu/iJ+LZXUrFZHT7D06S
	5Nin0lmATnwIlm2RB8HEYpcFrP20l+uGovp5JO1yNES9HI5hzDyH/JA13CfcU+aXdrorYYtjKM6
	Ntf4b8b+wRMQces3NE0xjCe1Bk4MuoaL9ZpawtWTmSkTGP/vnJVuTxU32P//BaIvsCa1nyd46Pr
	BwhptybIJ6fsmWDOoayCyts2JK2qI/hjvCFXwIWETtbpWIeQke1QiQw5JdCDctFQ0jtR29Sd4Gj
	lb3HmnIobzbcxAbD5p/LCJYgs+GILkuTHWvujesO8CfPvEcJPRLX2nlmfQWqoBLZsDIbUgs/89L
	P63pmMCjrqHjFcveyykmnxkPL0nGh1KUjYJOkAh726gdcsRpzG8c9utdwNdZDFee8axmKRZnfFP
	Dy0E9jk24ht3X99v+0eWATjETKX3iJdNs34+95
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr375505045e9.28.1798553996662;
        Tue, 29 Dec 2026 06:19:56 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:56 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 2/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:19:46 +0100
Message-Id: <20261229141946.941129-3-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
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

Since commit 0c11b88883db ("tty: 8250_of: Use software emulated RS485
direction control"), 8250_of uses the software RS485 emulation (em485).
At the end of a transmission, em485 releases the direction line only
once the transmitter is empty (TEMT). A 16550 has no interrupt on TEMT,
so when the last THRE interrupt comes before the shift register is
empty, __stop_tx() returns and nothing releases the direction line
later: it stays asserted and the board cannot receive the answer from
the other RS485 node.

8250_dw solves the same problem by setting UART_CAP_NOTEMT, which makes
__stop_tx() release the line one frame time later instead. Do the same
in 8250_of, before the port is registered, so that the capabilities of
a live port are never changed. When no capability was set from the
device tree, start from the defaults of the port type, as
serial8250_set_defaults() would, so that UART_CAP_FIFO is kept on ports
without a fifo-size property.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time) and a Modbus RTU meter at
9600 8N1. Without this patch the GPIO stays high after the first
transmission and no answer is received. With it, 15000 requests out of
15000 got a valid answer within 180 ms, and the GPIO was low after
tcdrain() and at the end of every transaction. The same holds with
RS485 disabled and enabled again with TIOCSRS485 every 10 requests, and
with non-zero RTS delays. rx_trig_bytes still shows the FIFO trigger
level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
 drivers/tty/serial/8250/8250_of.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..9dd025534373 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -292,6 +292,16 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 			&port8250.overrun_backoff_time_ms) != 0)
 		port8250.overrun_backoff_time_ms = 0;
 
+	/*
+	 * A 16550 has no interrupt on TEMT: tell em485 to release the RS485
+	 * direction one frame time after THRE instead of waiting for TEMT.
+	 * Start from the port type defaults if none were set above, as
+	 * serial8250_set_defaults() would.
+	 */
+	if (!port8250.capabilities)
+		port8250.capabilities = serial8250_type_capabilities(port_type);
+	port8250.capabilities |= UART_CAP_NOTEMT;
+
 	info->uport = serial8250_register_8250_port(&port8250);
 	if (IS_ERR(info->uport)) {
 		ret = PTR_ERR(info->uport);
-- 
2.34.1

