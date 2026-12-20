Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791175;
	b=g5YjxJm8iIXosNmER0a103j+DuBJTKN15wjTb4ZwQQMgJKJ/deaF10ktg8Q7Al4/w0+9
	 DDsLjiLgptZ2r0mC8nRw5CTNjveo42CZYSajRxRBkK0pA/bWsmK1U6OSPRhOyQpUzMftv
	 YrFFTXV0nWGNmdXzprYTkGbIEpRhX7e0Ke0vhGLHyLBQMQAisGTAhio5htgXpuTqbibRY
	 Rapql4Y4msK/SXI026zw+hyfrvpfPIBDusprloVfmbg/n7UmK3VsSYRDRLEqaY+DYywJr
	 VgaoTH4jZ/ickhJe/qOh9ImdKpoKVGf1Cpcx+FBmHgVO9BLVe+Qyk3vH2VsrJyi7UmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
	b=YCWIRhme+beHcQpQ1DACxf5Go8z6lJJCeIeIlkuRqX+x8kVMQwQBTsszx5KpiKc9jVvj
	 x+HmO0Zo+goWgJz0T/uzHXqE2TFNkqpsm+yfgQWGzX4uT5OLSxBvcqg1yF8dfN85qhIZ7
	 jLtMmpb0Emq4V5l3aElRdP+NkTYXEcof8e62D/t/fk+CHxONokTO8Si0yCEqT6PXs7Q7q
	 tA0lGJ2YAccU92lnmthPg4cZy4lDtUDCmmLnWAiwpGMF6xe7PTjerot7ui8W75CidAR83
	 CFFk6XXrQV+tyXBXkUoRqC+Oi9nyvuwX8SeUYZT3jOvbK/cnunMjnbyiRy4ZtJPna/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CleLPcoV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6B8606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CleLPcoV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so16160005e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791174; x=1798395974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
        b=CleLPcoV4oOlk67Cr59MNz9CsgLVBYqMK1R8Z6YMutzHB74qo72luQe852DdAFhkDy
         0EtPxfJrDtptHu7noo5adPtejhLkXAlqyg0F3gd8DA7fE1RdG8WnUnxi39MZz4xhLJxg
         +3YpE0QXca5eW2V2mljA8yZhFB6B0Hx0QLUKIurjqXi61byWnHPHxYcW4f9/xLHmbk5u
         RLN35t1g1fp/uUdFKC1yqT9axeDT7j1gyHxxpcsZrrY0U+f/7DloMo/jQxzwWoM7E8Ph
         Ew+0W3QQaZPKLhR+yK7DIS1fYGe+m1FPwM/GEmn24r9+hWppoRTg9Vli8Vs3nNT9ha0Q
         0e3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791174; x=1798395974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
        b=rEyjVKsTUz+Q2q2TZsI1JY1DhNnDPwDkLR6NazNi2YF03ekTZHO/iptZ3jKFad9XAu
         FDU77BUrLqDJSbG7RGFqJGpFUkz7agRhv84+zI74vIk4uNPT3ls25MeyAJtiJ9cd2ToS
         8FjRYZl3zJSD3saxHqJE4+zweJjjyjAcJconUfJoKEJMN/xIp0ksR7m3te4xFQ2aCbLF
         OECh3CQNdKJ4A8Uf7d9cj4VdJN43ZoEa2zKyXZcutjywfBjG3RpRz2elNpx5x2eQ6IlW
         NdobOWpcV2ILgPNZ1YoHdptOkM/kx85UOvkXgbx6KS31YdM6zONtWyX3mZWelkSq3LIl
         Q1kg==
X-Forwarded-Encrypted: i=1; AL+hErGQqYPIcHlxFpjfRFkbDBz777A2z5TD/2zRxtLYUOLOXP2tyu0SmPcBDmSrGjvSEn/MFTuWmZVMK4I/1rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdGvdWxBO7i3U4wAlxsYxcj1+ZUMdQXjNVb5jVQS2vf9hM3mf
	4WxrOunSOohdFtMBVdIu1HiHls/8hyK3vJRtYit4mqWYwbqrc0npE0OW
X-Gm-Gg: AZFdTZe2v/y0Bejwr+YT0uRZu38jpibEQ6g3zelspwdS5ugPEqNjfkDaBEzHC75T1dH
	JdPCwIm/IFQWrVqJp1fqI2/lzAwESz4i9CPd82Zjnk925M9pnUkEEu0twe4YyXp5w17y8ogF8jX
	/14/HQ9rzmL/IuI27E4EDnKHztWNmrZqF709fAnVc2B3Vwqa31c7fj8TvPdAevOX4eYY+L1EReP
	cGgE69qq1IC+mKVwU3/fxSylQ+DyYGo1gd8ogatKezL+LAWMH7kd3VEtwvO8pyMQRSkHI9I0vRA
	f2w5iEkSlTgkbkoU+9ZWTEdmrQa/TtnkJ2soWWY9jqVnV3fpXzUnoBrrDrJl4E/ifj8FH2AFADs
	fZIPWjJrKHMk7zDELsL5LbU3NiuDQGNpObiNS1kehuvKtxgEVDZt/yZlwxXuCaTC8uvqinavgjm
	5XIB5okkgw2KDBnA2JITzchsPMy8nr6lJCugSW4U8NxE7kRyyHtUoyebmfKbUouYy16uUCxzlr8
	XaZ3SJhz2cSl6WaHyCokdkrkTUFZ7ry1ZfNOjmhoro37sitHc5J6O0GghTdys6ckQ6S+Gl5FIuk
	miGZsf1Yll0cqpgimG5Ok+BanXfGpQbbJfpXV3CgYpwJDAC/fw==
X-Received: by 2002:a05:600c:6385:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdbf05ddfdmr31358005e9.2.1797791173956;
        Sun, 20 Dec 2026 10:26:13 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:26:13 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/4] serial: sifive: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:18 +0300
Message-ID: <20261220182422.29287-5-bramwelbarack89@gmail.com>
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
through write_atomic() with preemption disabled and IRQs potentially
masked for the entire backlog.

sifive_serial_console_write_atomic() busy-waits on the UART while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
sifive_serial_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sifive.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/sifive.c b/drivers/tty/serial/sifive.c
index 44ce0567e364..4e8ed05e0412 100644
--- a/drivers/tty/serial/sifive.c
+++ b/drivers/tty/serial/sifive.c
@@ -35,6 +35,7 @@
 #include <linux/io.h>
 #include <linux/irq.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
@@ -832,6 +833,8 @@ static void sifive_serial_console_write_atomic(struct console *co,
 	__ssp_writel(ier, SIFIVE_SERIAL_IE_OFFS, ssp);
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void sifive_serial_console_write_thread(struct console *co,
-- 
2.56.1

