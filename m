Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894645;
	b=0w+rTBfjEScceGZODyaInpCkCi4oCQellofPZqaivHkh31Alivj8RPu745Cm9FsQeI9c
	 8t/oeNU8g4qm92lFDe0aeEtfkYT74Xqu7Npc0ALEiFIToRSxfY6lh1AoKpx0QDXsS/7IV
	 Cj8WgrnxIBN1cjh7B/tKh0k6bW9jMYuntdPYpe/1CaNlqdCeAwBiuRonfFN2suwrIDF7k
	 WjxNoFunV6JqltZT7/2OBaUphL26SgQjFbHVsVORvsAG8kQKyEcp3471loBGy/Qkt7VoN
	 EWblt01yXCwJWBcQfcJganpOoHK1WzgGWzgWP+JWXz1V05Ko2oESfuRcDdE0m3t5j5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=ADgJbCfKUc7GVIHYdyAVcEXp+wG6PRtJGvxQ8gZyNmqWry1W/J+0nIAUK9MJXsnyzurY
	 I8HRlNmYDc6+yaqMM/UsdOe2O1TPL1wFjh1JfZ4lzZ7u+7JWt84CgH64CHel9RDe7a1az
	 igW7QHgRVU3sHNIF7kkvnsYfp8tPT+PZZsr7s5gZG/EswGoe3cto+wGojaJNvcb7243lw
	 CmlQIjvDD4qY6+hmDSepXr/g1bdLi/+22YaN+0ZSARcpi49k51ZrAn95jvebIegpyVk/S
	 WNq+e53pwXu6ZCrkRXjMWTmMR6sJzceeJQj3vXH65moPEL5wSGkr7rzLUtZV9lRRkwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A156606A6BE
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A156606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629c7cc36eso1177883a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894644; x=1797499444; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=XyRMpRMJD1mhyZ5XujfXa+doYpKqNZgkBGMl7PDpUaqDdRGHzNTYmsukBUDbtEuBT8
         w+ZLSnQujSR0EzEOPiJIOjCjefY6xYG451P+l/MkcZrkZTox6TiZBA0ZXHxmhiX5lL/k
         ut7QT1MruFgLBA0Zn07u+fKroCo31pS6O6BU7T98oY4Ovj+U/Kue20wboG+mh/M6Vs1e
         YX4fgzIHAvporC3YEn/u9k1UGeuNTpSE3inugqpGxpu3PtK1X2fNOw9ke1MaGh+HWza8
         2oZHOW63vH0ZIRzrfR9qYLppt831tQm1RWHyS69GLpfFkAZSpM1+2/au4+J/qCf+iTbt
         z22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894644; x=1797499444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=zz9kqlBxoVUvI1A6PTulmZbvGcbIa7+AfRl3dMUXyK2lJE+ndQIUUO/sd+rEGY57e6
         JWcqZP0EjQEyRjTsM7ZY2x+09BlGCTl3C+DFm+2UBypvOR698CdeY6BQE/qDKBVV4H3E
         2db/Nx4C0pyu5S7np3AbVJdbKqC8zTKcIqFBgvykdNIavVwWz7ejZz36kQFn/+gyD4z6
         qfR41kSX/l6CtEgN93dpp05C9D5iLqY/7+Wz+uv0HJWgGextJzalx5hz5hJx3PJz2k2o
         /PfA2htJ7hAn692Duya7rjhrqQXfKn/a0+YvEY0BvvvzKWBzFgtCk5E2gy2ObGIM0xjn
         IBRw==
X-Gm-Message-State: APuU4Z9r5+ryu8+PJe4l3a+acEyBz+KJAmLUWa6GoZkUk1NPDP7sHP1T
	S8BshYIadg0/5amkw6mSezACWNybocv2u/OLPXv1LGyWJGxg7BGapOa3
X-Gm-Gg: AZFdTZdaWy4WiMr4FWWoTukQzBaocOx0QPd5DZoj2CvvUWCkvrt0f8WxWZeN++dinGh
	8O9jBjABNvlpVtdUyZcc+m/61F5/Yuplsn791X8xfyeUTzUa4dmSVMbE3iiaUP4NMfzMCqiRpiZ
	Lc1oWUpAEjKWUgyt5CdHfOutjNgYOTskr2MdK45YwXIMv7TzqYRwXKjt84+mV8KbMArPLxDWix8
	VdjRqRfVlua86c909t3UdCIyKqQ6AP4yK+VPrlrp4rQ2rUjl4wSVUniv4YDMsk1UOnqBsZsyMQw
	1bcTFIK7UfcGfaZNs5V0pHSMUdQxNykrhiD5D6UTRiBmIagUYR9itPmzrPh5uMnPK87zpMqRxlg
	6osSWSV/gspzsoUrybr9VO0Kr/LLr0wJL81k3sMyXHddMfvSDP2nayUU+miyJ6YlHRudZnQckHF
	m5/elc5iMEcIisrERv6H7AkBURINXVXmLqynBkEb8ioyxvVqX/39NJmd6q1CJeDgxV+sKzIwuU6
	CLEpBcIkOKZHFsCwj6mtZYbuqSZfpSjRPhXfM3F7nsb6CbJm1ooHCMtjujRkXQ9FW7SM4juabMX
	Cv0FFXtM4jUg+G/hmvSoNIYsoBxyTDxdWbASAL0wbP33nSeKxWh1E81ELDi8WYnA3kTcg2HkNAO
	d+e3D3zUnK+OxGCdGIZGsevgKu6DU7quPcsPF7H/oIsHKo3qoBi1Ig7zhz58Xf9mjIHetiBU/4S
	iJYMdisij74Y7PbC7xe1XTDfUvnKxzflZrYQmuj7G0Qy9LGGgak6bCXidflFk1glxVHwoN5ibkf
	70=
X-Received: by 2002:a05:6830:4492:b0:85c:4897:f2ff with SMTP id 46e09a7af769-8643c3bd64dmr4566989a34.25.1796894644220;
        Thu, 10 Dec 2026 01:24:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:10 -0700
Subject: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

