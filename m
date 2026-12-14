Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237760;
	b=FKuAzuMYaqQd3sVhSoAJNFntYi3b9BmfEYzK8+mTgUmoceWRLtvereYNI20WtqpSjuc8
	 +UBpLLTTi/Yt2GImZ9oa/Ed1211CaJ2K0fEMoJKkwEoxDgDgY4b75XrID+ws/BDR0dxIj
	 8lOQ7BkwGt7s91LXWsxs4DoXWBrCbCFtXUAW7U6iWwB51vEIY1UaNodkDszF2uEaMjsYI
	 xINH87UyIizhlIdJC5y1N/Uh/nZs3gVCkABpQ9W7L0ON5FFhetfKPquymcVNMrSNDMpJg
	 HPJvfPPBb3jz7xqh6tdFU3yCtVhdQd60MOlgp/KMw4Sjt0Kds9UiQQd2DbkICJAJCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
	b=lKuVB2Ehb1mC1OFbYmhklxuHdNWZhaC9owPZX2YP4tcjX8kpwieuh6eVP1KQiBjUHeKK
	 Iwgs7DrxfK2wq/biipvxfN+MX5T/Hfs8Uu3FmnQakRsqDBZmiE3La3jQs0OjvCm09uzWD
	 fXaRkzuMKwyJd8s9P+Wt1RUTqb0qb1KimHIWs8/DuNpPAOHaDjqdA8vOWBMLFXBYO1ZXL
	 /HdUuBvc/vAevE/VB55EmgHlLe+gJuBSx4xMiulIvXu3us0jTpO0miZQeziOZd9XNIY9I
	 TBBva56uynI7QR5dr3OMlQkVUSYYxpJE3gRbg6RAK6uXAqq4C6NXRo0anAFSP/Ej7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C826606A6A3
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C826606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b45386310so1720850eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237759; x=1797842559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=Y+V6Uma7yFrq5mwaEqm1rIdJwOvb6QMJRxrBFLib//IIh8P9XP/PWyBqZcQ0eMasrE
         XTQ6NRIlzTt0FjPNGBWTci0YVYy9JphRmo1nyLUxqLOA/EufS8RhZaLBSsXOdKWmBFJw
         NwXPmTSNSecfwDFu7AGGnUIRPOz+YubJNsHJrDiIbw2rKvpX5upFwwRAVU+6/gBEvrA8
         8MFe7cxeqaP1miNQKVvTLdj2YkJtaL63Pn1cXuZA43/XUKZsCRYKG8HNJVZeG1nBqQcu
         Q3N+4sWsY8bXozgaSle6npGmaAuLfUpx11cYlqoI8TEI5aSn9nEfRjDDGeIy1ll4olhX
         gbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237759; x=1797842559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=HqYxyj12sbhP/MSRAVhrm1GGWA9xPRnHho/lwccKyW2kiovfDmChZ+na0RalO2B9O8
         UOj5lQzUVqWRlfvgoN6pZkXIlyweoJKNAbVXlrDCwzkT7lhlQAl+iGGtCXkmDXcKGAF0
         Ho+YBlp3ikwlTwu1O7+bOMNh7DedN+NhTk93us25vKROZ8H5VtdRL/BXe+ZAlgJyuat0
         5r06y+f3IWibOT2q3OTzmZwrRS9IDujKKGqcPhBaNWST7IeLdDXb1kDJQSsO5z/FFP8X
         MqxkYzZo/xmvUaKHEuZRufIkUKnOdao/U3zHc2JjwGMw9fjLgSNaBplLyUm0JPsRPTgK
         4tzw==
X-Gm-Message-State: APuU4Z9l0+4zYICILEvyZha8IIUuMvUuz2goEyyKdYPgWbvvh3zhgT/j
	RP06PrV5Xr2FMvJeaowi+eZnCDTg8jz7XB6DRxaXKQ+b0TGKzr6x72CH
X-Gm-Gg: AZFdTZfgcv0Eqce9TtCY7kg5gLxE+sNh491I7fwIqxtY7WT0MFkA3ROexvgI7owg5Xl
	Y/QStjRSC4Jaqo7pc6kzjxoNom1su92Azu/5eIlaMZhet9rAokIXGijkpoR2F0hp4BgTMH94p82
	iF/I1M72cuJaUs7nJSK3a/fgWB9ta8tXw+22rPuD7fWlLnqHjkt2O/o/nqUcTa0suyygpOJqMbj
	3LQJf4ksMI72oSMn3DLxz3CT8CGPlZWlIssESYUQoLJK3HHrwWoJyxp2XoZUAP23IYHUAd2Cn6M
	NhTotDOjHHkI7A+McHNuQpEptTHvAhsTkMCvVY1rfxi50y2jsGhZrnb3O/tbxx8FxhsvKaOtsZj
	zU31FQg0meDLtvYMpVvOQrKb1HIf8w5plbqY8DrKejgZHdG464UVVuLvpK3dM6twy3H98YEiO6l
	ROhjdMFk4ASbG/hp6Ipvc4UyDgNj0WZJT7QHu2rnCpIb00y2P73HyN8QJeJJchxDTBoDSwr9gBu
	yFyO0KwtzIAzhUYUkDNmj7lQW4+A2FuG3GQsd7Bj+gH0ECN6T4dgA7mopNqTSXDSO6eyMiYmns9
	NcL8qePNkIbGZZJHq0CPXFZ5KVQw10SLa6d/TGrQQdwgy+8hCVHwRnVRyeh/SqYzx+wwHI0T47o
	EpOd4tJnR2MTup9g7kOj8MH/CTba2/9hjvbpQpfkgvxWZ9DeO1PnzYROtEhwD3tDHlJkw3Il5bZ
	fuX9tx43VSJ75kriHRiIGDlVDXmf0qR1ntGyjIsOiTUH8WDLR3SlkZQEtmn+Vt4PXP5wcMiNLvi
	RoV
X-Received: by 2002:a05:6820:290f:b0:71b:8238:4e19 with SMTP id 006d021491bc7-71c621f19fdmr5813679eaf.5.1797237759580;
        Mon, 14 Dec 2026 00:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:27 -0700
Subject: [PATCH v13 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-12-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4cbcb58cda43..88812607ce0d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -668,6 +668,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -948,8 +970,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

