Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659169;
	b=zszZqICP1MWfL0JmBHq8Pg8MUpFCvGQL282EYJMnhH8R8h4cBE+XzK/XCGS1ESNxK/nb
	 5Sd5lT875v9TTTHy7H4Y9hRJ/1ZpTv7kDDfGIq+j96F4y8eRA4AngRFfFxXaXyO7S0fM3
	 KtWGj55RUEn+WhA1RHkBa7fmnNogsLgaxmwhbYM1p8T1NSw6ozYJdACHPdk78TmbBEOe9
	 ofnTYV4J/AGabxOXYAA/PXj0k3g6n/TqXGUsQOmdRq+pj0JHY8Jr7eIiSfKjhGWXEUdlO
	 nR0fWEAyHTUembOqB4xERdhm3qy6uofyeMnuDcMuyHeLtRtmgtm+Lbv1lq6QrWyK7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
	b=u7mcRxtcM7akila4l8KZ3OGwi3R7yVLUNrcBicuY9ZDFyO7lSfi+aS2gQN5UMipUM1p2
	 wWt9N8mzF1n7KpvWw961FO8uRCQk7FWkDlnr8AMrSwqKg4tPGuMoU4FH2R3P0I0W1RWFV
	 ReKQa5wlZYUf1lAC9QBb15hziyqNSP1GWeEzw5ulT6CA73hoTmUfKYI0zj0HilcbeEVLD
	 zg4BkQTwh0q1dge2yR4sbJpplkg/n60VR0FT1ZlVQd1ujLQ3QShEmA0Cdd+qY+NpzN49d
	 IaB6430DEnACeRjIVB2StD0UrHQKzO7htwf90ED/xR8nNaOraZybSunKbThqkKcL14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D73606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D73606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so29110465e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659168; x=1797263968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=i+eJmF6lmt8pu1y2Aqs+lYzCxsCXFeqSuHClqMQbO4YN7qxvzLQ6d/oFkIYxVQ2LMn
         /sZbOFkqeNq0tQzoUVVETT8y697cjf/Q3vCIYEZdvWTYjZ6dRcWUngDTeNODSOPVbMDI
         PQWGCbvoFYj9F6rGzFp2E3s856JxbcL6GShyeEWdxI403hXSbCBXo5GTFgzgIu0+OR8Q
         Y3IHJQLm22/8AwiNn058IvoSZy0tUnjTjlys6FQb9FFK78wY159NiOPxyXE6GrEmGGcP
         NrtFtjQF6DrMx+b3ziKIl2Z8vXWJ5WjPXUKB5cND8mH3ds85tvx3lObxJPojIxU4eH+B
         EpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659168; x=1797263968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=wF07ch3c3hwHEawujAUSyAWPTwH9NhSYdLsiin7GRw9bxokfkJCv8yKhFDnsqd2rLu
         H6a51V9LdwV6aW8lsH8CIAnj11mdXtfP7Gpmz5sGWHXgpTC45vRqSmPnRZ6IBTbcYtRh
         baTRp0i7QizFl2b3JzCY3EVWfOc95GY+NKh7YSQMitncVbpyfoXm8E/qpBQPiGCyABcM
         KZqoQXlxN7usRwo9P1npLs61SMhozfPIhj33k3hfFpZlAEOnC2gPINSERoy3p8AAeya2
         ARvDQARoOwG84X/sili30MXJXJgbXuoarVpW+Ku7F+W+o5J/PHu/fJtdzoN1Jr8YeWPO
         ersg==
X-Forwarded-Encrypted: i=1; AL+hErHp5JXvCT+jerali4MJIcEPgBKO0ZPx0Q386tB5XiexTL+TtFpgPpgrwLOHQ0GYms0BAzgbaYaWKJqIGKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iGMa6MjWVNhUlFFjKjYQ/E8EBKg/enU6seZ43mDnbKQO3FLOQ
	evAjVNoqsj7/QLg4whVulGU4b24yOQE3SwltyP7wJeL6rhSFa6Vd0ZwmxYLH84W4aro=
X-Gm-Gg: AZFdTZfmS8S2JT0TFhC0y0M/ZFFxyauCy79VDdYsKbIE1A7xEAxPmUn8Q4Zj2m16tZA
	OO+C++lwn3bP+uYNW+2xAmU/mwc3L+TfcmzQ5Pr4e62VUSHJ2uTAh9Ym9+pm4VIXnfcT/MkM+3X
	eH45qGTyDgXrYZhM9Qxryrrbu/brF1HRl472XM7agTeNtpbnnKs7s2MUj956y2dg2wm7nZc4PRL
	YSS6jOTWobULxN7KByU40q0D0slRMsCpvyQZlLlHxRfaDlutXiIvfCZ8uH0m6x8ylmnKGF/5vsh
	Am0zYY+3vkKxttjZ+Auz2LeVo2JtGTjx6/eBOjmT/hzZYJkL8/nAswmdWTfXzB+5kBPCyXfVaIv
	CFZr1DKa6HyoI899vE5VsMM1JO7Dsc6PnyKUPF88BPYf2ulqLUd6wHN/Eb7KT1/5BP39e/fGMkq
	Tc2/xQ8cHKJwSihsm+TWdTsBLrucraaUEC/idUHoPk1wiD3/YFYvDS8I4hrUXA8XGBMeBb0kZ7P
	Z5ogOzReTNQ3DL4+F/5nxA9xSVY6ApHy/VNRRw1ZVsc9hHmwsNeWwUbwCjzpM4J2U9rI+Gvinpy
	C48+CwcN8lFtQOF6y68nPl066QH7QZLTV8Wd1q1L1JUDbj3QA7go3aGOq5obU3hRviQ1kmzm6mf
	cKupj0tkGQtW0+TAq6ewsiVhwUNyE8ReV/rl4dwNM/3f+w9X5DuXv+9Xgd5lyz6YD3dNBYZsXz3
	ZEqg==
X-Received: by 2002:a05:600c:3f0c:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bbeb8ecc6bmr221765755e9.27.1796659167871;
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm391112145e9.12.2026.12.07.07.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: [PATCH v3] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Mon,  7 Dec 2026 16:59:24 +0100
Message-Id: <20261207155924.1192573-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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
in 8250_of.

Set it after serial8250_register_8250_port(): serial8250_set_defaults()
applies the default capabilities of the port type only when
capabilities is 0, so setting it before would drop UART_CAP_FIFO on
ports without a fifo-size property.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time). Without this patch the
GPIO stays high after the first transmission and no answer is received.
With it, the GPIO goes low after each transmission, the answers are
received, and rx_trig_bytes still shows the FIFO trigger level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

v3:
- Set UART_CAP_NOTEMT after serial8250_register_8250_port(), so that
  UART_CAP_FIFO from the port type defaults is kept on ports without a
  fifo-size property (reported by the Sashiko review).
- Set it for all ports, not only with rts-gpios: em485 also drives the
  native RTS signal (reported by the Sashiko review).

v2:
- Rewrite the commit message.
- Drop the code comment.
- Put Signed-off-by last.

 drivers/tty/serial/8250/8250_of.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..bc7c19f92db8 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -298,6 +298,9 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 		goto err_dispose;
 	}
 
+	/* Set after registration, so that the port type defaults are kept */
+	info->uport->capabilities |= UART_CAP_NOTEMT;
+
 	info->type = port_type;
 	platform_set_drvdata(ofdev, info);
 
-- 
2.34.1

