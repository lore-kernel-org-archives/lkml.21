Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411910;
	b=4R5ploqFL4xWqfhRnT4xB2ObVda7xPnUV8eB7MeLMtXJQBgCHsjBz8nrQYryYYyNXqsO
	 zZNj10EAOLwBmdtH8hy8+zLrsp1aUYG1gBfJ2oMbpOArpD9QS8zchIlbJ2yWvQf5/CIYP
	 1D14HSWCOEIXxtkueyPnUAH8iK9DOONdycz8g/BwTHJSfEcmb9VxZQ+PvOhkQhahJhvvc
	 jPi72nqFlzlj8MkQYn6+Ioqz/SrDP56VD/eyEe+IaQGfloK5O+icIRyDDj0HJdNNsMjuP
	 gwhZuDqBiEQCawAxLZIBbhO2LlrfFViDlabE8SgVGLd4MfYGydZVMkHRJqUw9sgBuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
	b=Uoy3FuXptck7bbCuoc7A+PG8kxYu8oHyDgzLUnjKIRN9pH6O7sBQca49ilRkpCHyJbRS
	 jfJYGTkJrkYDqZrd39lo+2tQTB4REs0EoaFKnt1wxaD1FkhwO6JkNSY0QMD1kjCU8J2L9
	 pZZGQgYjbNJENQtF5yUDIPV1tgMjTg0ZNDSl2TLyA7escRJDe76efP/Tpq1RRe0nBhs7d
	 O2rRyLl/wVjNXbQ/GuYRtyNPiJULy0Au4IRBsdBIN9jv5G8tsCgC9jhbDcQ6DEjFfb0Rv
	 INR3FllCx31HW/m5txPc1eXjZcInlWlLuq2e97axWOUjgZFD2sjmnNVIfjs8MqIegKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ6Dh21y;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0313606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0313606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ6Dh21y
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1174568e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411908; x=1798016708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=FZ6Dh21ydBajsw9yOuO1YaYSTAkPnPrVhZHkw4SFtajdtCnlwX3U/0IuH0vyaqERdI
         T0ncVfdiomXKzbBRJJDKQJyAhkyhSQFjKVLbsdeQrS5rdJpM9ptLw9yQ0RS4yV6BHqVg
         UdaWqQVBt2EsKTtKzkovuO0tuz29XgZNyBBiHGuZqiWOP18gmKSE5oJnID6/JxXvVTvq
         i24re1WBVHCaI27boUoVOHeafaHR9Y2zskS0QLDH93XQD2EVNfsxg/TmsXFAvkKvK46L
         +fD27Rw/JJbmAX1JwR4q4F0H7u6C2Bvg9TykW2CURHR3f6BIotRGZGfrBmi8OF9vwPWa
         DC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411908; x=1798016708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=xd2lw2XQznpUpyjsV8N1PzmEr+8gTYKgBiodOo7FY147SVI7HULP0yzelMvQ9C4yC1
         doaWRijvxomyffN7QupU4aFRjXYR71MxdwXl1KjBo3kiDPRqz/Lmz1DevZ/GjA8S+qA0
         oRlBsO7SDtApen1cSy27EP7EZpeGyz2TZzU4Y+lKMEsRajorNX7iRU6VrJlLFLfy9T9G
         GcdqqLN/uuNk+dVFs3a2fPlGrVzpIi85E2O6b45Cb2ekT0U2Lidr+ofyE4AMnuqxuvVf
         9Fo5jwbaQ2aK8XvenL9O7tnK4et+S+PHJdPRgajbgIj0UTO+iX6AEIkCOtQYZ0sisirS
         Tj8g==
X-Forwarded-Encrypted: i=1; AL+hErGGHyzuJz6lcpVKj5FhYeT8bAVnw8JDAyPUdBUyxxRwMVO4ww6r9yQjsEokzSuO927grbtzd8gGW57yms0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2UUIgogilBcEK0a3nDbPtcQ5zxOTlOXkwjl0F1JbBBcjf9HvX
	vv56jv+kGXLB7HrMNeeP4i9vAb1r6FubgitJsUt8DoU3gkDtt9OzyRGi
X-Gm-Gg: AZFdTZcCfrbCJUeJvFm8eUddM2VKuqfXox7sXL/M9OclzZB61ptL8AGePijxQkuvVSi
	xcm32RHgMkCTEAcBaqOYweoRwC6aGbw8QiWvLyQmKUl7HEzlnJnTNRe8GeWMPdMICsBphhJld/8
	A6blalbqodJl/E9+6lcCU0ozKdzAYR/R7REydvw4BJNt3xbuKjHfWozebv/bd1Y49rpBGSdTOk6
	kbMHAYBH3Noa3Vbb95OcQWSpWEVu6i2chuCjAhsZ2qC/Z9obuSxx0SxkFlasH9gTx0MqBNaGt5c
	x+LkN5onACWqlb3LUZ2SZaTVyWzURMzyvy6bVAe/gkb9/E2zU3athYT4o9lLhSvY4JCKmtQQd8X
	OVQHFo635NQICf5Jr3HYgyZ4t7ubxWWf/Nmp+T+1hdfj4PxXmHRRGac88gCiNU9MXewR8D+Ngzt
	Fl6FIGxQ6vjqfUhBaIMWs1Hl9s3HkTsJr0Cn5EP9MnNYRahHilwSZsN4gUBcauMHNsmiR0FrHtj
	2+oj/8P9BQxr9f19c9dU6w0tKfJghl9FpP8IMahYCZkNTsAbuCe/WOaaxF2jDN6peSfVYJhQNQU
	p294/GP8J4WNbdbtOHwJmn7tycam69mS5a4MFpAgy9kYMzjsMSsm8mULL6XBZ652SrJ2unGYO7s
	=
X-Received: by 2002:a05:6512:220c:b0:5c3:b83e:c55f with SMTP id 2adb3069b0e04-5c54dd34912mr447331e87.35.1797411907561;
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/4] spi: msc313-qspi: Stop the FSP command on timeout
Date: Wed, 16 Dec 2026 10:05:00 +0100
Message-ID: <20261216090503.1033030-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

When an FSP command times out, the driver clears the done flag and
returns, but the command keeps running. If it ends later, it sets the
done flag again, and the poll of the next command returns at once: the
driver then reads the read buffer before that command has run.

Reset the FSP on timeout, so that the command cannot end later, and
clear the done flag before each command too.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 57f9297e2b9c6..eec3a90b471d9 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -147,14 +147,21 @@ static int msc313_qspi_fsp_exec(struct msc313_qspi *qspi,
 	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
 	writew(wlen, qspi->base + FSP_WSIZE);
 	writew(rlen, qspi->base + FSP_RSIZE);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
 
 	ret = readw_poll_timeout(qspi->base + FSP_DONE, val,
 				 val & FSP_DONE_FLAG, 0,
 				 MSC313_QSPI_TIMEOUT_US);
-	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
-	if (ret)
+	if (ret) {
+		/* Stop the command, so that it cannot end later */
+		writew(FSP_CTRL_EN, qspi->base + FSP_CTRL);
+		writew(FSP_CTRL_EN | FSP_CTRL_NRESET, qspi->base + FSP_CTRL);
+		writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 		return ret;
+	}
+
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 
 	if (rlen)
 		msc313_qspi_fsp_get_rbuf(qspi, op->data.buf.in, rlen);
-- 
2.53.0

