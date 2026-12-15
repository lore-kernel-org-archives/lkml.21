Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339873;
	b=fxdZqfCVG2rnhPZ++Pugy9qKLpNws+fe/u5m4I0oChw6/i9Aoe/sg+edNipJUKH5MXxj
	 zdcV2GnFmTzTKIeG+OKnOCKlri3FFmLasmI3SEoC35258VRrAzEpitZ+yEVEflYomqOpG
	 CgyttnBHZq8EaH7bkEQCTu6DKe2pY851UuI4lZP7ehLqElvWGXvmxWBSF31QvH9F3WM8G
	 nKOM2y7KjivYdePU179VLt3qNrHXNREoWEtUYfNmUTRmMyX2JaUsCe7BGekRls/+AL5jS
	 cTo2ugr2tXZWXhI+ja3Vr9a5i9YrcTPI439N3hmrpbYKDZUc9Sd+N9DFH4UXXKpTcEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
	b=fUZ8afQ5mboOQ2nWElsz6qbniC/68ZfiRsuPJODbVUy+QMfkvffaRW/pL6g6a7g1j9Cg
	 Zs/uCtsTZkVtghaCbCnWnxDt+PvyxTj6o+dNdCNWsRXkcmL1rd2qjAs41e9LZFxGwR/0a
	 qEmbm4W9itvv1xlrPkG85P5AOfRANiR/lmZE/NhM8xWw+AGhwDXUWUdfVabSM8FwbGWQz
	 RaINg8f5stcBEvegBZ51qwm6Ik0+5raLfheI/rr6fVwJdo3x4KQNlEln9rm4jYfGHz9w8
	 aG4UGWVrIUGkXEVEwmB2m5z9BR5HDn1s1FEsYnLPG44OA1N7ZCsvEnS4QuTrZOkUy6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quyE3Y9M;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCA8606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCA8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quyE3Y9M
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ccca948203aso334594a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339872; x=1797944672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=quyE3Y9M0lc/7VjTyYfO7eK9qAVh/nzX9e2WB1I7DSLHrTkzAZmpqLXnOHNwtpDhoS
         P+F1e3CvG6qU1Kbp/IcrtKuHLlWQqEyAA5PgC+kkKkVGag6vScSot67pqoEXrTu80kj9
         kdcXLOgwIIiC6vu7E95Clvi6pF1Bv6zladauHgPu8KcpPXCASc2BBlXxQZTfpi+87aB9
         LCjar4sdDtezquKbgTfhKvTyud5lMYrZ6OkQTTmOkxl54PMUlWEBMrjFWDmKYEzS+/9p
         LNLsSxIn9ZZ0uUEFZXIgBV6nIPmFXP+anbqTnSqZBlmaX7iD2w5oUa7pjiN2BGMcaFRi
         YjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339872; x=1797944672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=bzx6r+7dw6Y1n6VmB3lxxA0dvqNenbIrsln+NOdxfPduz3ihJKY+Hp69TcBgNGrL3d
         VN8YuU1TVivlWjY5MwsGRGp8ODd92qVy6GKPdijgT5fJR66veJhF7YUOvyUU5QASds6W
         TgndEt/vFp8jnDYcwLWxQB+2Famq1PY5ncci/4ZBm7EqkIVIXUUma7XWew3VRnFHwyhy
         iM6ghpRJrYpAH+lU9DNCaY9VtYTtsugBoPMMqqKRuInPhf3LhpggMPnNCw+rUIWOyUjS
         CBSba1ihDymzFy44GtVH6Z5ckRReq4EWS+Ar2s287rBCyIpVVnWT4YyMteFFyyMDmm4G
         jZUw==
X-Forwarded-Encrypted: i=1; AL+hErFTYQFlhjMtoxH8YuCU1tDvhtzf1bb15c4i1E4bb5Y12VfJ7gACILJ7jdXR4AE1A9PbOrYSvSWogioMs9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbl02b5lA293zGowZ1YPI8BpW9/7UfVueZQ+HTE/TMgB6ewnlk
	QukRiVaDxbFK8IdhSqjVbYfcaS2FDvAr9wcgiZ9rMOGgfrMRCf00wGW7
X-Gm-Gg: AZFdTZej1MvtGmuuEvFzhtTVLn7oCdtMXQqDjP4yBwiVeNnISf2BsaA/vLoaHfPgJcB
	Lk5Cmtskvnl31SVYu57J2BuUzs0gSxDLkjAYy/pdVMgNOyKlW3jWNu/BQwK2ESqeoFsDoDm5Vpj
	tJ0ePhXNXajj9CH8POnr9mntIaMR6xJCmww+6HG5guJ/UPKZbD/cmhLU2mKBQpDa5jYBK82E0+L
	5EEBrDihDvmOnRh3IpC5mJq48GF8rnQxSuFd2lK8HaJ97VZFjwH3of4ALE5cvKiUd0cteBvx5Fp
	/+G9iozTTEhHHLVmIfbauaXFrUlTjd9DHowiHpESZi7r0FtqrQKqxnvIQee97htuU/KNpAz1o6i
	S+RmB5cgVTKfGVAevSDp+oG7V1K8ZnaxbVimklFKbB63rdMscWCamZuUBAS7Mw5hXD95sHMvsJF
	2EAygE5ZHB6LpMdboxz9JMcPPHQF8jDSdtaOlX4bIbO2EUaQTDkq75rrnSHIRYO8E8zKq4uP3Fq
	QcKMVnoh+oOBzfIxABOfMZrMckZcF+8/1lrBUrppkf7vLp/4XmxAhElc8O9dLsMUQ+UkxrkxVLL
	XSb9p+wspH/jXMQxGPhl8+/45Ss9FgfdZ+F2HNUNXf9DrFPh3qhNcTTdZDJ4MLFU1NG4vg==
X-Received: by 2002:a17:90b:2b4d:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b931c3bffamr1803834a91.52.1797339872143;
        Tue, 15 Dec 2026 05:04:32 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:31 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 2/2] staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with spi_sync_transfer()
Date: Tue, 15 Dec 2026 13:03:46 +0000
Message-ID: <20261215130347.3369-3-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

spi_write_then_read() uses a single global mutex and bounce buffer shared
across all SPI devices in the system, which can cause lock contention.

Add an IIO_DMA_MINALIGN-aligned rx_buf to struct adt7316_spi_state (kept
in its own cache line so tx_buf and rx_buf can both be mapped safely within
the same spi_message), and replace spi_write_then_read() in
adt7316_spi_multi_read() with spi_sync_transfer() followed by memcpy().

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 33 +++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 64b3d41b3fb3..592b1eb10800 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -29,7 +29,8 @@ struct adt7316_spi_state {
 	 * DMA (thus cache coherency maintenance) requires the
 	 * transfer buffers to live in their own cache lines.
 	 */
-	u8 buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 tx_buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 rx_buf[ADT7316_REG_MAX_ADDR] __aligned(IIO_DMA_MINALIGN);
 };
 
 /*
@@ -39,6 +40,15 @@ struct adt7316_spi_state {
 static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 {
 	struct adt7316_spi_state *st = client;
+	struct spi_transfer xfers[2] = {
+		{
+			.tx_buf = st->tx_buf,
+			.len = 1,
+		},
+		{
+			.rx_buf = st->rx_buf,
+		},
+	};
 	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
@@ -46,23 +56,26 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
 
-	ret = spi_write(st->spi, st->buf, 2);
+	ret = spi_write(st->spi, st->tx_buf, 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	st->buf[0] = ADT7316_SPI_CMD_READ;
+	st->tx_buf[0] = ADT7316_SPI_CMD_READ;
+	xfers[1].len = count;
 
-	ret = spi_write_then_read(st->spi, st->buf, 1, data, count);
+	ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
+	memcpy(data, st->rx_buf, count);
+
 	return 0;
 }
 
@@ -76,11 +89,11 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
-	memcpy(&st->buf[2], data, count);
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+	memcpy(&st->tx_buf[2], data, count);
 
-	ret = spi_write(st->spi, st->buf, count + 2);
+	ret = spi_write(st->spi, st->tx_buf, count + 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

