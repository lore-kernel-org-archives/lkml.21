Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791146;
	b=U4zROatmDA7+fN84t4s88ETap5EAuxf4gbnMi35IP/4LJfFOSdZei+EOuJkHIezAfb+M
	 1Yl03zpRJNqBGodddefYacqEgDNBsVKu4Jg8uRaeEDnxs3zG3wo2mm+SSV7csvTpPYAeV
	 LApcaV8AAyihc5ekanb7C0XEYgmfc3pKZXl+OjjXjFHat7VXVY91d3ii4IpmKyZoEk+0n
	 xQvsrSR6Kff36uFPLeRo3HmM2GdCtg9fgQdDxjMNBed1aJVjJbawPgfR9su0s1Wk/wxOv
	 WoNX4sj9sR++mYbvJSnQ2OJRubFnHyP8Gn+UMp08MjABs2RIpHZydzOq1WG3AjREB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
	b=Ts+WELGHiQee9WD762h0VmBNj3a2tfYtxfJeX9onge/ZhG7CxvZ3ejE7EEoqoLG/WyaB
	 s19UDtSeFaKcmijwE2N4MtaHXCWQHx5adYE2ZAoSE68Y4IXnN2zCh6D+RojQXHjWEAF1M
	 D6D4SUrcnPbiOt3OcE+UVdgFBY3dvSFBfOJ4Yxj72SKEJ8eKifRG3DGC50C7+u53AlM6y
	 rtNNFivdb204YQsPk7eKCrZWNfPxmXXloTkSmrHFbjVXOWvGc6xv0A7xF28mCGHXxkbZC
	 sWJnNusu9SBJ6JHAXc3VpX6AhO6fo1ZlkPBNCzHHZsI6eimuUe3vbdqd0eWGSc6TTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAqmKvBp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602F1606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAqmKvBp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30988465e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791145; x=1798395945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
        b=lAqmKvBp6QrRXxsuatj9qMxmQvsUTH5PFx/eHDOCYrOJA8AVmSkpggrfa07Dr5EcwZ
         22+JYIkejd6i03kcsnrvDgasl1KWevBs3FbPES1VIRtzkYe76EbRAs+A7wi/x6Pc5b5c
         mrQQIRhOUnpz0w67qb8A88ROvJal9oZw8VZ6LNM4mueUoIK78UfsOES95DOmJVI0Zyhz
         A2w6kw4nxi6zHFOIbsG9Y3hjwNlnBF0iKHsrWawuQ8Lb8R4pmEOi0vMHCGwWEMRvTgnp
         AhEbtjBjVxytUPuShpyVqE2oLY0qzgO5Qgl+ML9RoOkT6RSeHC8EKPnOO4cIvBUakztZ
         KGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791145; x=1798395945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
        b=zLmeJXJFcpKi9R56zpQUttxysrMSLm+lYmgtdjjPpdZ6RjkHZ5JrWzAuAU+QCKfjTs
         WNDvBlRcM24PUK+MJhYjg91WDJjE/Z+AoIxHGaYggI5mpNF9qAHg7qGGEwgjpypbEJnR
         XgmURykqjgEwMLSz0tMYmkR/ptY1DxLpohjRYM5Pa505+Dx/3Nn8vBJe4g6RMdxW7CIm
         7rYF3YUni2xbf9PEo4NuVDo63Yf3ey/ImViqj6HTiijqlzfDyDq0KkogFCz/sz7cgil2
         YzeY7TvFFNBIay3IHdE+UDwZE4xnxVKel1e/LvXdcZ1d1XEGclfc2kvto6O50lZMHJa2
         dbpQ==
X-Forwarded-Encrypted: i=1; AL+hErGKO0GXFTwa1EOZPdEDNRQLdkkr7h30NxpWyBeuK8PRWAHOaCvKe4cYVUYB12xkbo+XeInofvO4UjHvtRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTekB7j2CpIK1SIwqiVEtBfKgjA/W25YU2F0WG1DS02/i2qTAc
	WH1VKHFtf1TeBMm8pubQypeoQSZs5KL+BZWk5wtz2wye2p1el92HANXK
X-Gm-Gg: AZFdTZdVw15oxVWIOBFKV6553f8HA+KWEcbTb3P/D1XzjOromDu1aJ52ygdP6CaQT6X
	CoVpZ/bX6QX1g1EhVulzzpSvJ2zUzolWWGR0QwBJ3qATF+9yIRj1Dbe5mLuiowb7qbdEN985q5O
	JXEVyTG/oI/9XhJLPQ8kvaAD0V2yn4UaH/mILwT4+X6tT6P/dxWJRJhJeBlgpYrAvkJxovpVt0i
	KuV8J9K8zFuPXPsJdRUB+ffv1mvO2ON+kkIhCPAuuFrvKQ/sRT2f+UspwUQ5Ts8DqB2AhMJUnNk
	Kjy/7GjgVEwNkwDeG5J7sMAP374dN8EEvRWcvYUEw3ovrDP8JA5XNEXeB20qbsy8hCFKNW5Wrs5
	bqtpyggrYImZbYxUZ1mfx1EbvMpmwLh8aq+O8FMx3iiWqEdO/Z9oWH9bbO7Ec60Hy5cgEzHyayO
	I0CANwjbpkMXGhM1YaQ5Jx5edkANTf9tAI6SzVtpFSJXaGwgCZxUqTP8NU+X9hn9REKEReAQDVY
	URCcRoL70coMcLIzQhDhiaSSmUqERpf6bdOl8WJX3BfwuUmNnbTBHVRC0MoSFDQd8C1/kadJFA/
	QjGjDtDk5m4a8DYYRHsY+wz/PzRreGfTVCUON+sk1EQxRs9vzw==
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr84697505e9.8.1797791144543;
        Sun, 20 Dec 2026 10:25:44 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:44 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/4] serial: imx: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:15 +0300
Message-ID: <20261220182422.29287-2-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon prints pending records
through write_atomic() with preemption disabled, and on arm64
potentially with IRQs masked for the entire backlog.

imx_uart_console_write_atomic() busy-waits on the UART while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
imx_uart_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/imx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
index 4955f88187f1..3c7fb3bed6fd 100644
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -23,6 +23,7 @@
 #include <linux/delay.h>
 #include <linux/ktime.h>
 #include <linux/mutex.h>
+#include <linux/nmi.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/pm_qos.h>
 #include <linux/rational.h>
@@ -2183,6 +2184,8 @@ static void imx_uart_console_write_atomic(struct console *co,
 	imx_uart_ucrs_restore(sport, &old_ucr);
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void imx_uart_console_write_thread(struct console *co,
-- 
2.56.1

