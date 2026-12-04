Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377757;
	b=zn4UAL/vP1Ndqx9PZYmUA4xiiIVgZZ7uUP1zZXDLXD5ehIeFBPNIR58SLzDPc6mRE2VE
	 rT05u9Wx2pOx+PZ7ieS5RAOjG/ttIb77JvGFIKk3Oq7X5cpJZNqyPxcQkoA/49KY6yDC5
	 bbN9hcBY38BjjLIDhERldUTpRthMWijF8TH+vXKFGln8G64nQ07aRqRFJpMup41/K1irE
	 nBU8Alpy6NAs2M1aiO2/1uNKezhJ0Jt5NYDhJiOVA0Gcq3fWK4TwnOZFG3bU9uAyxxSEV
	 aBVtXLh3DLon3QCS6izFG0/CbT+d1/Zz+nDO3bRnkbTuCH0nPt5SFMCeBCtjOQbq2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
	b=J89sxNhlIicvnsByimMAcd/xmYnsUn/fFfipFwH2T974undva6B8UHbQPAr2Gx5qKNvZ
	 mhgAheTtbwrpcYCN4giwv26/3cKhaIn1sfYH2BZKHWBegnilnuGKAU6O1zxM5ZHFRDBes
	 JfRrhDoqOK2yXTQrhesyVLvMUOmOuLBYJasyeYTcYz/hIa/kjknOgw2DCRzaexMWzIQ0c
	 1LGNTIj4NmUdmIZ+sdF8bOtGEDnlVbzPu98TZRhAsH5V8OXEmiwQSxafRsLHMmd1E+sLH
	 PXmx4mqbFNuuE/pD0GPus00VFcphCbHJFqxTJASuGfER+PhjBttpdvWmP91kjrDifuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpuHraXp;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F7606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644F7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpuHraXp
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-85a5455bd3cso462432a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377755; x=1796982555; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
        b=mpuHraXplfVT0RavYo/7LAuYXGcEmFBX3umd6JMPMvcX5UWHEoBopwmmKeWV2YYvaE
         sBQl9am/4ReaDrNmigarhdBQaUGtOa/0ii0B4l4BBXWIF4Y48b8y8BqvI04Eh08kfTMY
         DwN2WqxW+249zLQLyQX/SMnf64phULRBF5THikECFwWQV3xsRt+YQ5P427NPlJKId+uG
         J3HdH1y3x8z2XBPn+OcEzoVkgpBdsjGx5nsxSzEvRLzOtPqyBJ6EXNbpFlEfkRPKBRw/
         eJ2UaE9RscZohny7zH86VPPGmY0sYUQAXnpFUWA74BcM+G5SgzTSr0GcBWTKnLhzPFPq
         Iw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377755; x=1796982555;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
        b=G6LZwxwl+oWTncLLdVWgCD7DX3vBLolEcSm2uslNp8w7vKrD7h5VGBYDP1rWVWidlH
         HZd52/nz59BumJ+PzPUjpc+ReuwpDEzqPRHA/E+dGR8ePJtBl6LvZqZ3uo2Is3/s+9wH
         8WzM3l/wxslOhCIym/V/USvUEevIOjmtors2ZKXF4c5qI1JHE3OLxaGqDUzGeXxeCYH1
         MfsMP64NiIGcrILZZUaobbXK6cehNDHpek2OcfYbpScyd3z/bA624TcVDS7KX0c0NIM6
         hICGujV4s11VXYZ+68nlQ7sVIdB1nmH0X8xw506nkWc0PH5NUKxQeBF4HqPdqzMByWIc
         KZow==
X-Forwarded-Encrypted: i=1; AL+hErGZ1XJGZNeYqRZrzEjxOmM9Ch7AEY7XtMPXIW2kNmtaAtQ1uamdfY++Fh9DzCnsuf50sDgES16f7PT3rqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n9P3rx3cbZ4hcjXdcPAhN4J8LYHtlrPFxn6rkt4yDYYg4j7wq
	UeD7tbZkFBs/sGWIOSE0lNswzRuLQ9BCy5ie6GOPlcBSFRLGIgnVfINh
X-Gm-Gg: AZFdTZeaLD+og128g4FBEGhCK/g3Sq4xDvEJkP8euFCcjBkzV8ftUArpoLT1KU/ihQB
	eUCuFUVnDc1EuW51NCx8AUReRBwXmCQyoYDOZM+kxPL/5zHibH5Qs6Y82tRwPgPwDCcWslqXRMu
	UFz9wlXiqcM2H/fRzy2UhEO42SK4o1WcDNs0cQLOzF5R3R70+QTyyEnlvpp/9N4dzDsPViqgNv/
	qlhfIXgyEOcPS68U2idGCcofRHNYypTzIUERdZ+Ch1GlPaWAuD3s+j0PcElcHLzrCatJfbRY005
	U5CC3HlqHqh2T2XHjLmE1D+eyXkJ/mfWEpoKlZ+dj7rPfCpqFObHLDIOYK5DQ34qrpNrn2L8P+t
	WwYBE88I5grFlr30TNDMW9oDygwd6RNYuCl64rs4zkHU0k0Sn1pGSHtFCJd8uE5zs4TK4uzerhB
	0xHKSLYKeao64r1z8ZElPM5mRejt8UVPoxrTbGKSbQgRjoGU2ai4m5IavhbhzntZc1pTH4fa9+6
	SqkxZDFUxkBbYS0q/aEHaitPA1SvHHlXI2sThh5f/4WsHjRpDZHDosJJyAjN2bFV5YJ3Ji/Km1g
	Ti2V9eSqde2bTNQmf8hunvJ5Q/j4fQuOVVqpvgGatugxvxjOhe9OVl8AjuDQcWXYjRBpZ4yqoVP
	sPASTIn4F32gQcmdabW8Opz1eFS9DUwDsQ2OE095B8aWivXicPUNXUF/5WUDx5RnTL56F973hxl
	rjyDrGWpv/w+VDNpPsr95MPMiQ+b/SKiCLpINbW9dtu5bkLHQGFt+umG0=
X-Received: by 2002:a05:6830:2b28:b0:861:580a:e3d7 with SMTP id 46e09a7af769-863f89ab5b0mr1487491a34.14.1796377755300;
        Fri, 04 Dec 2026 01:49:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e6241sm1729837a34.4.2026.12.04.01.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:49:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:49:07 -0700
Subject: [PATCH v2] serial: 8250: clear RX trigger callbacks when removing
 a port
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
Message-Id: <20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQQW6EMAxFr4KybkhgoDNl1XtULAKY4A4E6hjEa
 MTdmwxS95WSxbed7/fzFB4IwYsqeQqCDT3OLoj8LRHtYJwFiV3QItf5e6bzQvq1mZBlfGZGect
 LLWlnQitH7IFxArllsujNR6FzfTVQiuC1EPS4v/Z81acORt/QcjSPE43xIBsyrh1iifmhwpUOd
 o7tAT3P9Hhxblm0+S9SOJm8XrLmeutKrS/dp50Mjmk7T6I+TiaCnzV8AZ+gJxMTQJUMzIuvlLL
 I6R3IwZjOZNWyNsq3kxrRrbs6G3FGWQJ7H2KENMjkL0p9HL8YdyvJdAEAAA==
X-Change-ID: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

serial8250_unregister_port() removes the device supplied by a driver and
normally re-registers the persistent slot as an unknown legacy port. The
slot retains its RX trigger callbacks and sysfs attribute group, so the
replacement rx_trig_bytes attribute can still call the removed driver's
code. Reading or writing this attribute does not require opening the
port. Unloading the driver therefore leaves sysfs able to call into freed
module text.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Also copy the callbacks unconditionally during registration. A replacement
port without custom handlers must use the generic implementation instead
of inheriting callbacks from the previous owner of the slot.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com
---
 drivers/tty/serial/8250/8250_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 42319843cb5b..c638e10c43e2 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -830,10 +830,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_divisor = up->port.get_divisor;
 	if (up->port.set_divisor)
 		uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -953,6 +951,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	}
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

