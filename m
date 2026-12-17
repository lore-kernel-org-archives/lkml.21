Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496836;
	b=1duTEZTdQS8xgXc80tU4Gq+a3ieJWEX4BIEBFfM4KnOoyGXKzefxhdlf5bQt5tJReLZm
	 3s0NdK3rg4fyZZIrm2reLKUNCc9aWxmVST385ArRYHCC1XXasx8Da7AFBPdkKQ1J4mFwR
	 8zVFHcta/RuUWlwXJV0PvzBNarUBsCXndxOie5UFPx4GgAUOUed28ZPHdvhrn8rHevTQr
	 lVKpRhizSMRtjKDUU6lp6m8S7SL4vgkp1lNzk8Xz48GZBscwu3vZbSxhAqJ4I4JmI4zCT
	 FVhU434O958BdtAGVD1l9EJBjBrYppO44n335NxgwB6lmH/Y1JnHuQYbpM5oYO1GJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
	b=dX8fFCQ9byj+VTFDN8Kot0GQeJhIPkeidMEQhvXo0Cxu9zOUFOUhI9VAJ2ojrImT/6/c
	 uROjstxHMCVaQ96MqGJuGr8mih1aP6JCGgp58+iz5ql3ttYbTyhSNWzxOO166SXilv3ee
	 DbbiwAN0iTOvVd+zaPwPcx/hZ4x4aqOvXM/DIhOC+j50BhUlr/bEkT5dg+8yRKNtuOFl2
	 IH+GZqRtplNhc4TNVVhCsy47QUgckd0EP0R3Vnho6hJgHJHTZdrqCFozhv52zcganeAqq
	 fiy09/tlcDkFDDkEOuhhIDo8F27l0xBymprwf3J06k69ZLjaJQvZOKi4ns2mDrxjd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ol/t2YWN";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222BA606A6B6
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222BA606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ol/t2YWN
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc28257948so3645765e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=ol/t2YWNtcZoqoWssRKriuczvKcnzuUVcPjXal/rRsdxm1IxxVdpZbmf7kzrf/LyV4
         rGRF33NRVPfYezdSXdaV1snerkvtus9MGEP/KX7bbHWaUpFAHozjzJn3poBmiMy8oGUr
         gcEtTYKHetSTBA0LXDlyqsE2uR7MfH8a4xuXUtEwls9W9sM9MFJahwMsaovJoqs2r/fZ
         p1yNV3LEetm7D+bx7zq5COhNuazzVMTmF1wJwp+k+kA6CUFouGnVf8XeO0JVCD7wWPAK
         wWLyxWYlvyKRXZVg5o64Pczxg/W6dp830WMOVv5EpW7I9K/qx8sbEDuVi5ZoT3wK/tWl
         tSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=pKoWeAsmmqcMIr95/bqJcATxxwkO1Y5VmZDXU5o6Qi6YfkDoLuse+BWRUpvRq9xmCg
         tz5fODrnvFXY6wbmR7CYVCUeZ3nlTcQg9ejRWeCb/RAGfuGz8kIhH/MAQsGh+I7Ow0+B
         nxxmuYyj5FWYOptjZx+piZ8dGxl21/0hYcbYf+TzASoo/25nJyWC5ivjcgZitSaB4uhK
         b/Reuxmx5aL7ZfzM4DuvARw772gZkxYPgzeyByaRZ0Cr+HMGEaCfg2B+9VHg0GqySduc
         6T2Wr4JV8BCIoDW9UhgGe6Q4yeC49hz/1a5CZ9sK4tlW3vhtrtZ6vPzO9y8o97xFw6yJ
         v9Zg==
X-Forwarded-Encrypted: i=1; AL+hErFCVKEY54GWPQupiSWRH3DTgMUPARymlx/OzjhJxFC9v/VCJvQWem4tlLemvE/q7HWzOUZZUH8ujM6TfcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb09pIAN7VCK5YIqMbWu7L7pooSpqEL8n3Z/al04L0P88VUcbW
	wnOD23+jfJWL76qNBrRchXM7FJ3JQVRyh1RyhU1g0QVULwLS1O4JPwZz
X-Gm-Gg: AZFdTZdK0h20d0vX0cRaaZZTsv6k/lozTwztyJN8L1AydU045rlxHI+SZbvJJieL8jg
	4uTBiKEJ4hGV0ZDrdxYZ8Cjfq6FcxfXJMoPIxufOJM8egEUwAsUMA4vAcyA2Ne61LUH5qmmk6Fz
	CoRv4RueDLX2Vm+mPAfOFLOKG0inf+d95WfK5rQVEgNc7KugQi45Y+u0LRAYTwBogl0zm6Oc7BZ
	ha3Vl2kLGDoCgy5b2or3Mm+wc8cV9lEKlfG20UhLa+t20BymvM3Dxh8ooZri6EXZnL9GSVGPlqV
	1LJu32VYoKBwbnuIC2WTBkhmaFrgvRxIeNQRiZ335udHSzSB5U0ivt9MAsYLQ8x1BLPf7K98SDv
	DQ1W5jGni8z3HEHac0ZCZ93afYXZuJqqpWxFI2Gc4X7uwuYXkv8V0eHSOn82wbzQNu6iYP41ygb
	2xIlFMuG6jGcf1S9vqJwNvm2687OZO4O6r+NEt4tp8/kTejQvDTjVPxzEPphZj5TyUJT143N561
	FMvGiRIXM4HJE57sRA047tSZyeCi6riHfo3F1dX2bFqyulbTE+1//+8LmxApHmVsME4nH0LkVjE
	twS/GQZMiCImWZNnipe0CRQg7kWiSlhOlTnDT9FYMqm0FEnO1y3Fhl/mtl5me0sHpnyIU1ODLQ=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0

