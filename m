Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076930;
	b=Y0pKE3lZBn8gV0hcz930nsTNDRJD5SLJa4dVlSHcuAtNapyLR/OmjnepcycC84QN5mGx
	 0iFTZVMnkf92Ui4q6ai8Wk+SGnfZyGiGm0sZxSi8ZNfRkRJZHIhlKeSGwtTH/noE93S0V
	 SRnGzinGdqlFqcPfX+oNhWxOCnHYvdnaG0YI2b1jmpGCLB7KqnQip5HjXeWroI5RN3rH/
	 snzK7B9ETfM74jkbjPDtu4fuaNXWYJMhm7XtO9uLVSk1fCR9BWx+8+HivekisT9VNZg7N
	 YR+TPCVJAuEKnvpYRssh3yv/VTlcETCcABMEsESCLHRqTrFKczBoZnjxk0dxU7U60Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
	b=nqz8J5Yw2noeWlcHMZXERQb3Get7M13kq+KzVZMXlSUlO9P1vuq24rSDUwlV1sKDFOyE
	 nbcee1S8n+xtL9RVdKvvgjAQ+FHyn19+kRhndZN7Uc7JvdStcil+K2DsjUqCjEr/+W2W9
	 0WAIQyqC9Q+AkYOvkm+X1X1dv9+52nLAUzTizzL6KzywRRTlBt11WJNl3mKu/mtup/jaV
	 VAuY3DL2tGJyAWFQkbnc/402S+pbrpe25UlsG44J8DAA6OeeKIqvKEETMgNg0HjVGFly0
	 aENXr458l9Tn4NPt1NKvgJEqma9nhzIgkY4XYbvjRzhkW1Or7Yc6awsJdxNnD4IMxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6Jodbrg;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6A9606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6Jodbrg
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02f04a426so15880925ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076929; x=1797681729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=m6JodbrguC19W6RgNs79B81AU3wkoDbJHIeq+jzCx6Psc1PDegG+AAteFdCvyrBA7M
         UBNBzSaVYnZx4GrTuAvfRZYq4nyd4lsEQ617unmSrTUSqnIEBsbQDYLg7NS8QzgR+rAm
         cdtXe1E06qNx+cF130Cz3mXMnFKop6QfgT+N2Sp2eCo61tgSnhtIXfRiZ4mU3ASIW/Rk
         6E9u+pW+w9QudQ2Svmc5SRN0NqMK3OtFyDBlYw0XDYshq7wt7Di61afrQTUN3PEZ3W5D
         y54IAilYTT+IvAfBqCmForDQVQpeTsBStoCbW0qHyNbnk/3bB6K70pemv+YmzrVRZwGz
         b36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076929; x=1797681729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=VKz0KGVf3QSVfMnFA+KRJ5/d7lnecL4e0Qw4p1ZXFoNz1f6LFJR3J2p8b415L+vZWV
         j5P09zxhIwA+hyPhfvACN+uTCZlz7UxPSr2v62K2HgkSaX3vcrsWDnIT5c2ydLrj1vWJ
         VvAEC3eFDyBU3WocItxuEPNOZ9+OuJVBFEnWYMItMKIjrhOo8Cwf5/KJE4HNhReTkwWX
         ENZAd4yJYea/vk0Ov39vMILtaNP8mhcyW5rIvGAyZf8d6Il3IHi0oB09DtySVjqdJbgJ
         B1YKHbltp4Ro+1v55zDkonRDv6sVdxqvfzjCzflP0bbQZEGkS1Yr6cAIFHBTxlaSutM5
         y68A==
X-Forwarded-Encrypted: i=1; AL+hErGYFfKR0+E4OU/oK+MR5DhSsI0rCtgvOlD38UDfDwO3jnLvo2NnPmi37cM44y9DvtFV9M+DvlYsPthypB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgAYiSUK5Dkbo+pt9236jnyMNJe0THJNthyxA06YBqJJO1uVvw
	cr17a5MUV2x2HWkHwhQLlYoOJT1WNyHzILRSH8HdfP2xEk7V7dfNyXct
X-Gm-Gg: AZFdTZdNR76ZuZgYVfqwAayKth1LvwQ+KaJtDQdaXS6rtw0/OVrTocZIq24YWJeYoRM
	w9QQ4WKN4LuJ+v64RjjXhD6fFSnPIXsOmGrQzCtYPoV6itM766rmt0be+lxJpJeipHe4YFXFdar
	fZcaYBiN8AJ2XQvAqjsKYu15r/UdzYRsvea9CjYfITx3qTJO2bNYULFHLIhP9U1iafkWR0IEoQR
	/tBgpyHYiVVwfPMLv8e0lAIUUJ1LXBPtQv4SEvLbJ1SBBWAyzg9oD6555MQJYfgi6YuC2NIwqmy
	yNuWeH5AQtDeELaMb7/2smG0SWlw9xYstNfW+IuPYRHcM2b43InckhTAPOaTBbStP1lC1AxOPL9
	/dJTwrF5dBXE2hQR+5vVJt5WAb8SB2lBRmjsIWb8yWao5RX3lYtgkPeEXRnKeXSs+LIOuoEWzoL
	I7T2MeAPlnqeKXAfeTxlrF+tVg/LmOEcPSUIngbQPg2lG/2qAtfhs7PL+6o2XfgtOMQpwoIAl3M
	oEzNXsTsDnMqDdOMWAMFWRaZm9wjsiryHnF1z/40LYFaq68lNEXXPFsGWsB/eAdNrij5NAWS6ue
	B8cCV7HssP1QTU3UAPrTlcvt3WLaqn9V4EUtKoeqowctfEZY0jcuAzwRZ1a04TZy4G6xcg==
X-Received: by 2002:a17:902:cec4:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f49f529827mr12827245ad.20.1797076928729;
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078e42sm1922175ad.22.2026.12.12.04.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Sat, 12 Dec 2026 12:01:43 +0000
Message-ID: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
buffers (cmd and buf) are passed directly to spi_write(). Because SPI
controllers may perform DMA directly on spi_write() buffers, passing stack
memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
when CONFIG_VMAP_STACK is enabled.

Replace both spi_write() calls with spi_write_then_read(), which uses an
internal DMA-safe bounce buffer.

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..92836075e2c7 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 	cmd[0] = ADT7316_SPI_CMD_WRITE;
 	cmd[1] = reg;
 
-	ret = spi_write(spi_dev, cmd, 2);
+	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
 		return ret;
@@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 	for (i = 0; i < count; i++)
 		buf[i + 2] = data[i];
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

