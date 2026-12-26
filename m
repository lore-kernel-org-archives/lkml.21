Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319430;
	b=dlLqdijhL0wPaVXsXRiT6/1Pdw5qTlHHMTUZe9i4SBM3PKoQQ1kzXsd5iRpwmCwHY0by
	 3Zo6xuB9dNsvdhmsN0/pFiBHrx4DRs571DDgXulx2KQ5ztjkqhenFaRZ8tKdUxj8Nw68o
	 odPnSeqhdF+DJAG18S759VPPapgXm3xuE9Cni0qO1trvcpAIq4sdWzcgyJdtOGjfSPCXz
	 PMMbqZOp8Ph+PmguyxjOoiATi3b2vAUZO2HrXH90w9JLy6umsT4TumnKXsoFkG8p+f7oT
	 zuhRcWdDN9/gc8xiiztcGjnhYIzcDVEpvqlcJVZWa43rCxionnw0T0yuG8kd8a3kxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
	b=VoNDlgsNCz364Mt37LZmUEyflgo8ES5rAxXWvOfGUVfQYaonZ7vfs3rYAJsplI0Gppj5
	 dI4B5SGpYuRcdivx7sUH1tTN/MHSCmTFTc8k0nmbfD0tYfOqbB3BGYkoE8ZvLNoNDoWGb
	 C15b1uvnkOvDgyJlDHq9FitTbczxWLchFAfDR1BBi4+nYXPE65K+FnXKk2/iX7jeuVgIq
	 HwHYBoF7cwzn9Kdj2M9Jd+yabYbekzZCTxzGgZuR7mtAmpLpXyeerdkOk/crhds5UXKOm
	 gclNhpFrdvsG86pqKwti6ie2/zSAASwxjFBCRl+0AURKyICG1cqRcDtvN24tS+t5y+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGKF8oBL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B9F606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGKF8oBL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso3105907f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319428; x=1798924228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
        b=CGKF8oBL5DLhGrmAYMDvkovkFJbzBx79UToHamFgMcxEGs+RG7HhA5zA7ictjBOdPP
         AbhCoPbpPn+5ibhtdT6KnOuw9VDclRgebURb80V/gSUmXe1tPh4EVCOgxOGGpmI4he7t
         DfXikTmh1ua1zMUa7wAQzHPhiTW0unfpFJz9rA7OYqjbFpdNmRdt/djevXTYigju6kt7
         BPZt82cUFm72CTyTrpXRVDCsyXUWnhnWK474teU31DOy0rMT4Dx6Hmypj1+ykV9m0s+c
         r3+024KzFg7FFugDITDYgYNKgxmCpTMzSgo948un5xceYf9UzIshIZQDRUZYE1R/oIB0
         qUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319428; x=1798924228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
        b=voPGTZ/pCsoAjjmW/3iVg9mxd6AGDaZxpmt8gGTDnKtsyEuzHR0Ng7e0q7IjeKxW4H
         ew76CyuYymlsddGw4UtPc50LlzSzATv2C++j8Xz0HDBcCIcaO7Ro5vcPxnQHTLTJdSaQ
         1C9R3KmTW6OoZq+QznrAbwlyQmz9e4yq/H9idBCYz2L2HFJZ+CXnIGtelKGOD0SBHUlG
         zY0HbG+Am7Txf8UraUQei6PZRZtvjn1ZQQXHPaEmH8gErfDaArevhxozsU3yTY/A+bP5
         WaHpQGHw4Gkl47dED/oy5jWi7PQhznIOQBq8UTnsf14Ib0dhMrDt/igAu/qDE2a5AxO6
         Fk8w==
X-Forwarded-Encrypted: i=1; AL+hErF05PG6ggmSTrZYMj65vzmxG4Nlw+PhuMzmWuGOISIaLFQ+1wEi7LNZ+idsDBOZyVr0WYiEe4YlGC49pqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsMnD6skTemEgzc3zy4DNqyijJ7mAMVuN7xDQ1rMkI7+J6PZ3x
	Np/uXatrLSIvDqu4PopU4C7f9vsfPu9pwKt7HxNrdD9zyF692yHjYCTN
X-Gm-Gg: AZFdTZdazZPIRaVtWuP9K58B+xSdoen7qh3bTn0Sb3o1NWzxpgJ2y2F7TFsC9SXRbXg
	n5JLQvIKXletAYRq+79VQjD1xYA9hFoYatgAb/XcLeklnBd4gg+LaN/aSbOuspCRWj75hlUXVmt
	QknqZtEYQ6BELhxt8AI1DEHjDlARCWuI6Hqi4MogzD3AhLqZ0c9Sh3USdocJJfl6IgiGM6H00AH
	Qcmm8Vr2ahNZttNHVoF995uhi0AJ/UKivgUE+xTCymZotqrxI05v3+T7BOano+1uFQLB1DErLBw
	eR0o9n/Vq0Lzb7iSRj4PJ3SQoWURgRqlqnCWYn4lhZ9ttez6jq+q3LhOGsYQ8XSSz3wPnfzRRD7
	iKliZxFardUIWqJbz7B0Oda0tQiPtd0uQlzm1/TKyDN+pKSwXh0tKYg49CJzgy7kaU+Rf+cFCYc
	TrnPgoHjKy0l2TUrDZp0Hl2lUQI1DIuFqNz1/A0XJr1wt6o6sxUnZ32KFQJmY25jyIp4VS0GwVS
	t220fAsjIeQDS2TR+1OrSB31+Q9JCQAxs7s+ENl3haH8sToofF57jSJfF+QbV564lEMpncQieHe
	Do13mIhnMrZub4pM24I8Ara9JG6cPOECypaTCITnh9yg8IO+9w==
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr26225124f8f.49.1798319427451;
        Sat, 26 Dec 2026 13:10:27 -0800 (PST)
Received: from TPE16G3.. ([37.142.158.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm51158093f8f.40.2026.12.26.13.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:10:27 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Karol Gugala <kgugala@antmicro.com>,
	Mateusz Holenko <mholenko@antmicro.com>,
	Joel Stanley <joel@jms.id.au>,
	Gabriel Somlo <gsomlo@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] serial: liteuart: Disable UART interrupts before request_irq()
Date: Sat, 26 Dec 2026 23:10:22 +0200
Message-ID: <20261226211022.302303-1-9884070144v@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel fails to boot when the UART receives a character before
liteuart_startup() runs, if the boot loader left the RX interrupt
enabled, as the LiteX BIOS does.

The interrupt fires as soon as request_irq() is called. At that point
irq_reg is still 0, so liteuart_interrupt() ignores the event and
returns IRQ_NONE. The interrupt stays active and causes an interrupt
storm:

irq 1: nobody cared (try booting with the "irqpoll" option)

Write 0 to the EV_ENABLE register before calling request_irq(), as the
driver did before IRQ support was added. Characters received in the
meantime stay pending and are handled once the RX interrupt is enabled.

This bug was discovered while using the LiteX framework on a Sipeed
Tang Mega 138K Pro board with a mor1kx CPU. The fix has also been
tested on this hardware.

Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
 drivers/tty/serial/liteuart.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/liteuart.c b/drivers/tty/serial/liteuart.c
index 021c69f473b3..22efb0213804 100644
--- a/drivers/tty/serial/liteuart.c
+++ b/drivers/tty/serial/liteuart.c
@@ -185,6 +185,9 @@ static int liteuart_startup(struct uart_port *port)
 	int ret;
 
 	if (port->irq) {
+		/* The boot loader may have left interrupts enabled */
+		litex_write8(port->membase + OFF_EV_ENABLE, 0);
+
 		ret = request_irq(port->irq, liteuart_interrupt, 0,
 				  KBUILD_MODNAME, uart);
 		if (ret) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

