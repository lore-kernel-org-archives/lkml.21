Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378263;
	b=ayHxr/2jTsrk1KhhTgVFmc8cDBPGbo0g5waa/b54ejtM2Tb6TAwN4KJ1V4ljWSV4aiyC
	 mrU7HDGR4FgCthVFSozVx1OXO9wjcEU7kgf/C/PAA7EU63zSdE6Q6PlcIZMfo8+Yedj7e
	 ZNVVm6iFFVwpwWBLwWdx47Ra4XLsbNFnQYTKqUJ0FVon8rwP6o3viMcLt0i++E8BxGyDO
	 WGYklLqSfGkz5w1v6V7WehRUAK7NtzW86BCo1ddPLnpK5lzmBivLYfkZwBNQaufRxpVSi
	 2fwfXze3DtsBDDWAvK+X0fHK9Aq6puV8SiyIFzN/S+uxNnXcddkK/lSlMTCS+P0gAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
	b=G7Rage4TnbXvsD4de0BpQAxmVBXmeK/t8GDr0++W1kRA8d6mKyHpCkHqhHas2xq62XtS
	 kiUWkV7jaJAe2vdIdYQ3p/xSRloM9tfGZDENdCX7UVJdDijIDShSqBt6L9yN3nixKzarb
	 SGL+VQ8yQ6xcRs2PUiE/Ws2SrmvLlqNmbGD16+ExGVPka7Z8bkEkRDtNyXmXPVNieCIFl
	 WrM/Q1+FsL74jS3hFJkLwWZ+7eFGuB4MDHkvrXW2M05GruiNvbIMPJZAfiW6S98WUETH9
	 2TzPUoo0TTQQFWq+GuTxiiMXt/r6zIEPE++mm89wySbbfjhQEupMkRyI8y7UxWjmBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLwTYMt8;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CCE606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55CCE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLwTYMt8
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad2c6491fso1153005eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378261; x=1796983061; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
        b=vLwTYMt8/W8b5s3+VYdHYsMASFagFhaVrxxBlIa/GCaSZk5Xw2aRtmA4jAe/rXaaAO
         VFti7MbAIR7GIOec8OvnAyuskwyFTGGyj2s2QUFt1EdvhjQcu2cMGcHPuc7WdsZyAOFq
         lmVuqZd01kampbgqSBgETQYvw2Pr15lRS3CBZUoJWKjye6ZsYu7LOSUWWUcbBRb3hCmd
         teZNreCJHekdsmJ/aifYIHCD+1+vsVQH+xfZkjSU1PvbWkO0U/5L+Ugs6sH401s1INkg
         3Uf0clleFFgEZDw8e5/WA/Pfkb7OVaCc1zXPyy+XhqyIi9zvIgy3KEov/owKWg4jNr4G
         UBPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378261; x=1796983061;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
        b=SRs3oqI+zreMElp9Jb4n4Xab+RtNlqcDggEcTn1vUPvCB2WFhZIfASlG8fjhtnCys2
         kzUl5eGaJKN9xsBFl0p1O0ThkvMhz8FoezgkrPRBCTQlLLZuJGWFsq+FpHQQbvAyk1Fp
         zMEQOC6Sk5LIv2o/1Q7ezLT0MhaPzLE9Lwom66/3KZAikdekeWn76G6v0W2xdcf5NPBO
         FAfpw5dep6jI55IBG0w6d0ZeiN+VKAbtxzjU+LzSPV4GNhDhkJAPsO5YA+gAVZlbrIY0
         0c99weMbSrvc7MEHCp/Eh74sfZ+5GD9sJU++wqgWEe3ILDRfSUISYqhwkw+2FQAz4m2D
         GR8Q==
X-Gm-Message-State: APuU4Z/J/+fItUCoq7sEDI94pyGEhuTMuhNftND50rr6wf90FNAWx5aG
	NZ9JVjADtdaS3L8ehj8j33RkUnp2XHGrzwg9XiRAlbT2BaU/sVXVeujZ
X-Gm-Gg: AZFdTZf0zYvJ9YAMVx8AiIAf3VeaYyzQ/6T0cK9b9sPUWbHjKh3ZAC+jqVBVdW00U8d
	j69Ex4D/TAhTQoIMzUICrhKRC6+ftfgk17uhI81qyjmCM/EA84p3T7d46CNDij+6Mhx7f1zS25C
	R1IKPzvMxHpzHYcjGQkfE63Wxkx435nY1bkUdLEXWt3Blm0ZJjErksbKUtU5A6Xcx5vWP95ZPuA
	yLAPzXcLASpkoyy5GvIn6DlJUOHEnszB+x4GKYslAewhaVNaUxAXVwdxhPJYelOn6wai9xHVSBj
	MZH/9xjQoH2A9u6YAYVUAD89BRCQ7HCvp/fG/JwuuGBBJpFbCw80wWh/t29YQOZ1FsCVtD6YZNJ
	iW+ZJTP2SDjwSGpIF4eJxWLXLFfLHAkh6+6k341S7ORk9b/mORDpM0NGZIAgZqFIXUKotQb2TO3
	ycmZKZOn90BfOpEfSKBfwqQPAka4YQvbGqsbsVz71+z4LpZ5KtArRPo//ZzuXK30eoCUIVYDQQ7
	RpFtEXr8CBthDtyAJ/UPWs7MWSrRzQLo6YMkb43GZllcb8VPoXw5KyLAlojibWUL5VjB6sl8u7J
	m0DP1uVH8D8MlANtkpU8oqFKdHJ859c57aPgqXI4ldW7gl3CnNI7yYCAGrPSu3ywY/+hQYQVhyV
	DiYVH4T1tU5shm9bdZwLvRd9+nUuu/u63IOfROMLLnPfuoMHP4qgkbt9iu5whOya+p8KgxxcVDN
	B2Z9b0Y91TJRNOMbwlzUn1Fzga86gD25jMoVVTZ6ZreejvJFH0JJTAGC9sOW3Qwy+QepBsl8WlU
	6YZ
X-Received: by 2002:a05:6820:61e:b0:71b:8112:ff69 with SMTP id 006d021491bc7-71bf20875a8mr783223eaf.37.1796378261215;
        Fri, 04 Dec 2026 01:57:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef100275sm2010878eaf.6.2026.12.04.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:57:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:57:35 -0700
Subject: [PATCH v2] serial: 8250: release the transmit PM reference on
 shutdown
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
Message-Id: <20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwW6EIBCGX8Vw7oiy21Y99T0aD6Aj0FW0MFo3G
 9+9sCa9N4HDPzP88/08WEBvMbAmezCPmw12dlGIl4x1RjqNYPuomSjEW1kIAWFVkyVIz+QIlXg
 tgHZYJghmpX7+cbCV0Ku6qMu+x2p4Z9Fq8TjY/bnmsz119PnCjpJ3mlAyICgvXWdSiejO4wWHO
 6W2sYFmf39ibmWy+SdRPCUUWNVXOciLUtWHnqQd826eWHucSB6/1/gBdHKeSOQRm8wQLaHhXFv
 Kb+gdjvnsNV9WxUM38dG6dednI81w7VHfTEqQR5n9JWmP4xfDup10cgEAAA==
X-Change-ID: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Transmit holds a runtime PM reference until the transmitter-empty path
clears THRI. A hangup can shut down the port while that reference is still
held. Shutdown clears the interrupt enables and stops DMA, leaving no TX
interrupt to release rpm_tx_active. A suppressed DMA completion cannot
release it either.

Drop the transmit reference after shutting down TX in both the generic
and OMAP shutdown paths. Their separate shutdown PM references keep the
UART accessible throughout cleanup. The exchange in the helper also
handles shutdown after the normal TX path already released its reference.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com
---
 drivers/tty/serial/8250/8250.h      | 1 +
 drivers/tty/serial/8250/8250_omap.c | 1 +
 drivers/tty/serial/8250/8250_port.c | 5 ++++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..4a7d26e2dbf0 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -190,6 +190,7 @@ void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
+void serial8250_rpm_put_tx(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f125332..bdef7c4b6b20 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -795,6 +795,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 	if (up->lcr & UART_LCR_SBC)
 		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
+	serial8250_rpm_put_tx(up);
 }
 
 static void omap_8250_throttle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..d8a5ca46d9a9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -672,7 +672,7 @@ static void serial8250_rpm_get_tx(struct uart_8250_port *p)
 	pm_runtime_get_sync(p->port.dev);
 }
 
-static void serial8250_rpm_put_tx(struct uart_8250_port *p)
+void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
@@ -684,6 +684,7 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 		return;
 	pm_runtime_put_autosuspend(p->port.dev);
 }
+EXPORT_SYMBOL_GPL(serial8250_rpm_put_tx);
 
 /*
  * IER sleep support.  UARTs which have EFRs need the "extended
@@ -2486,6 +2487,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 */
 	synchronize_irq(port->irq);
 
+	/* TX interrupts can no longer release the transmit reference. */
+	serial8250_rpm_put_tx(up);
 	serial8250_rpm_put(up);
 
 	up->ops->release_irq(up);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

