Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533934;
	b=I/XMW2DwMWMMlENxSbhOE0x1A9MOFNBb8fTXaDaFUEwTmLLHsVv1DxmssbbxK39yT9xg
	 j0eW0vZNZd/RaB7QtyYAdHNGIXy/yh7yHQrRyKv0op/ZzzX7eb/+7VrBCRpS6R0EUfTab
	 WL6gh/HwWdGAkjph1qmsoNGLa76r+ptvD0RlT/0GPyncMMpyyNoAndgnCDnlM6YhPu0Mr
	 KxYXbA4rIuAsZmyWNk7mwsjkreQHr8tkv5BAwQzG10TcZThfnwuJ/3nmlKd5squFModcf
	 tGrGumAmKTxFrzToyOk0+iDrjjqwfO738aIxM7h/97KSK6vSD1IKko1gw2Kil1K9G6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
	b=Rg068NMsCgRAa7XpomM1pGd/A0O/3yt4WPMx+qck/XzaPGFYetVj/qDwm9aUP80sjGny
	 7eIWhOABzTBQILeOseMhzGIc6U1NfTEDuEgRZSg0Q1qL0+sL0+YVB6Yp7ch5x7uEwVxXs
	 kJgOEyStRjxMyb8phlt5ciyYPgCP0HzXoYaADHWplYJCMdjKbjmR2TQeQ5LJfBE9YCj1h
	 CChxMsDoqMz+oGzPEvRptIo/X76ks20SjmEkYTPGSP0TjxcHn89z/47ccyxN4m1TWf1fA
	 /xmaLks3Kik3VZ/pRjbj8ZaxFi0pB26Bk7kdaLblYO+rBqUYRfxiv0WGYSMaprl4irQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZJrPh/nu";
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B1C606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B1C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrPh/nu
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-720bbdbdbd2so535392eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533932; x=1798138732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=ZJrPh/nuM1XTVIuBSqNhiQo43LDoDGXXOG+4wXE0uBwHDggkkNluObdcRE+zs6FMjP
         x2N+HxlZ0Qdpz1d9aYsRaAbuUh894FapHwMVlPlAjxCZaZZzAHAT71s7FIfpmVUAeuCs
         AlGTwW8gz4w2iuXpgHMUK1Sfoevcj0SWHKZ/+tZTzlX3G44mjfgFhSfa1E5hGd88up09
         ocqm1tmm+GE2ZWEg4qYIBvABxOaWk2whAHabddcdLOM5PxZ7EhpYVe/hnik0QHhNnv6V
         6VofM2m4jR6D2Liw7o98dhd7ha5AL5/e6HUwKBvtQ2lOZgKc/VhOL4lqpdmRWM4xIzCu
         6zFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533932; x=1798138732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=PATmJMOlTGY0v+K2qCrhs7y4MLMdQN1IcggrDICEMMxcgBbzaaeWnDL28Y+98v9F31
         ilzy9ApURMMrA38cMl4DbhuovYTIGzbJYo0QQAUXDsoPfzRnvwLPM0ladmbTd1313quv
         gm0KcCkiSIMU6AQs6w1uWIvH3LSFiNOf9zp/Cf6Niphx+tw6gyUmxu81TSjdvOecil0P
         a51EtJkPG+a1V3v2jCgkdoInlysFP9cr2Av+jR2OCkKR7s2p4Sj5YvjPRitdpeEzdZzE
         aB6uLFk1ygMD+xKJX0ArSJWC0LsXwntExcv4Np7cXcIsbYp0uFc2s5lyLx+69sLcm9yX
         ovew==
X-Forwarded-Encrypted: i=1; AL+hErEsna5qyi26AcHa6QdK9ITTWgzehzPdjeWknehvcxy4Dubw57eKhHDAEdYWJf1H2mttifHLclQ7tfo5/VE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8faSKzrbFgeKyq5wyJ+v5oqc2meckIXhnta6qGznAq/S3tjxQ
	eKjy20AILbYl3Y+IsWn/y0TkYeCHQH/VfoeucQU2KN3k2eAeJe64Wpu0
X-Gm-Gg: AZFdTZdRyqOP/CAn1NqrfDfeWKpFEYdj62S6Ezqofo/ELCgwoFNdQWoZ4P+p0tD4uii
	OxB+cSZ7RRuEw5wPkrSplL0sM6xzGWjxZ1cU1ADxImjYt3jJ8rE5mjAOJDK8Tpm3I1j+8G86daf
	94Vy+f0LZ0ZPpdViufPCnnXPr9TBQi0vC6y0ClzS5mB51MIJb6YwGZoOQT4sG/0ouoT4B39H3rn
	NkrV6EpHkHwOeiHySmvcGrQR3BkDsQ6CaDjsgY43g7IW/cWUoc6x6WapeqR2WUKXiW5TqgeqfpV
	O+KSikEX99vIkXGByhze9UWhg71lBhh9j6w90PliPttGpenJxzXk8qSfUDGol/r0u09ZOVl1uBE
	8G/Ddhs7X2Gy+HOtlfmat05s20ViPyvv9XIIvLgpYbr1yxXVXRWN+lvkPuwYFpZpvtbmOn59PpR
	/B/6TQ8Uc5ghdkiv5NS9w37az6fEi0I6s9qbS+JktU7BPvETpQYhj81FcG3M1lwp8Dzjv+sngdF
	itXkuyxv/0AZsaHXOV0OEf3bIp0RVEPD1b5KHeCYvxan7ltCrpmiMczJmuMqdcNrzsmnHt4dIKy
	+wN/nVI3rTYu6nVnKxxV+fmMgoZIl0lhWSrGQyQwMAPGbQ02aYjJIaJss9EwaEpr8gsczL6ybnV
	Z+bswguSjaRw9V5adFQGyvtHqcyRmM0zMRfmcEWfZS+qcIq42jnTyatrOEiHffsPN5DPIKqAJy5
	9rCrLgrdiDl6unl/aUxDanoL1bxeedSS1a27O3ZShvuUY1jLhn+vao8HScTSYXKWa55cWMoT1m7
	zY=
X-Received: by 2002:a05:6820:604:b0:71b:845a:3383 with SMTP id 006d021491bc7-725da69cf2amr2013220eaf.52.1797533932199;
        Thu, 17 Dec 2026 10:58:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:42 -0700
Subject: [PATCH v15 11/12] serial: 8250_dw: configure the Allwinner D1
 UARTs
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-11-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The DesignWare component parameter register does not report the FIFO
depth on D1. Generic 16550A probing leaves all six ports configured
for 16-byte FIFOs.

Use the same sunxi match data as A523 to read the depth from the
FIFO Clock Control register of each UART. Angelo Compagnucci confirmed
on T113-S3 that UART0 reports 64 bytes and UART1 through UART5 report
256 bytes. The corresponding receive thresholds are 1, 16, 32 and 62
bytes on UART0 and 1, 64, 128 and 254 bytes on the other ports.

The generic DesignWare RS485 probe writes to offset 0xb4, which is
the debug divisor latch high register on D1. Use the sunxi PIO setup
with BUSY-safe integer divisor programming and software RS485 handling.

Keep the UART clock gate enabled during termios changes with SKIP_SET_RATE.
The per-port gates share the APB1 source, so baud changes use the UART
divisor.

Suggested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b29a78fe7cc3..ac93e47f152c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1044,6 +1044,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },

-- 
2.53.0

