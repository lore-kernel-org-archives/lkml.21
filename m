Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374822;
	b=bZMqsS8880QCSGb5spdrs8zA/jz0FxUysWcHoKYItfGz2ew74unVsR6a4u1lXH+MOjgi
	 yrjmRPKXyw3dCN0Ns1LKsKKW0ViKPXel+SzzZ/4FlqsDeQO+6LfdAPvKAOvsXZK8uGSrj
	 vo67tT0FlrlB5S5huVjYpCB24zLdHKVlLuPdttkPIRKeJlILXuqmqDVzBcsxu3GVQSFeZ
	 yYbvlsHG56V6MOwRfK5atiI/tc6DLJjENmiMeu9IZREnquLLvGN2LyAU7L9RbB6xyxtlj
	 eNidrDOWRyzietBShku+Au+Ap5+ZsqVquVfcyn+av7VgCZSD8pD2I++tUaaOW03LvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
	b=4YThbI8bderUeiSbiBungYSl1ZsiSj90AnbQDrptptMaigNjeDK4P0pgcxdFoaWvYG+j
	 7RGlkYdLkNF/cCvl/O1hy7s7qonzjI2Xr8NwC2/6gK/U8QCZEq1BKEcpg1/+yU2kQVUUe
	 CCEMAn0gXgQIyszjCGF44351pE69izw6OvYmcS3WCacZEYjl1f4nfOMuLNJ+sq+TQTA6s
	 4RtXsimNWT1L6GI95CipjA0vfMg5ZtY1ygMwDyAlFnbG3Xv5v1xLj9FJB4BopSSwWmawF
	 mhkXgW7aQ+nyOrRDJ9w+75mMGxviNN4QA2rGYVIySUz4YFf5QzkP8vVmKDYOXA83tTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2679606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2679606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3383975f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374819; x=1798979619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=l+Gky16uLDSybTTAf5T4A4/l0QdBjjmQRTnTNt7XU+O+jp50kcIxxGtejFVMRse/ba
         /dE2CCxT8RMNeQK9+KjTp0gdfU+ZqzZcKZU8+BF3q1x6lb5CZqJCWbJZ5L6pB06wZRxh
         Ucsg5CERGmGj0ayymYdv01Xxo4isH03rgNPXM7MYjMAyK8lvdXcwT0EzwwIHHFHTKhn1
         wmIMPdWqncrQP3KOkZr7xgVaczY/vOnbhrydGfFMs1sySJ8CFkPFIS1Zd25ZvcIcgHUi
         zohevob+AQcMQR0nRd/u8Ko+anTzO0FTv52q6N4eLwPvivePjCHmLSkjGnqYwcSBUSbU
         wJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374819; x=1798979619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=s4/Y323wRGZu9CltxQy8YmpOxo/ByU/EoCHHPFOpOggcNyFRoCc41Tubggkdt1iRWf
         601qmJjbH99QD1FALdeUXadWzFdPl8vTdkbwfi7dCrwOG2ZA4FiIBf6oQ+4/KlS9bY7N
         t5DXviBtsrL0ExZn9X8nY9+cNuBpfKlWlD2OEyFlQGabLILvD/h/bOFra0RKUgBSJ1Lr
         Gdt8uBzKTyu2IMqboRYWdzTWipnzk7cRLLCcXwSOm8PGRys+2I3uFR5Hi1b2j2cO2+lV
         /yAqcvlidC6DjsIXTOO4zGVNwshIL0ozy3VIv2h6R4RAJJxCiv5JE7CM7xPgiMwAqpm1
         x7ww==
X-Forwarded-Encrypted: i=1; AL+hErHe7vkczaouo0YCFZ7W0bKIDez6QP67vCs9jbiSEXdYF5FlXqhkWcG66mFyNlRqCsvhJ6k2rizLOZpjzz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQsjvqmznPIgLNUFofjfLkt90Kpsevf7qXD+4Y71wVgo66WBpi
	Ejdf1cTRD6av5irhopzRc8eeqCRvIVOhoKaQwUvo9EfpojPBKDbfarR8
X-Gm-Gg: AZFdTZdqImwr/BE6ON0n8ZCJ2xXUhXUYsaxADnEk3bsCndetGMpbwgWBwlPk7H3MSw7
	Le83BTCNK1AHO7zVUbMoBSU15fcFu8Uiha26wwUHune36nON5ULYDewloeNyGj3lFtXkvpePYzW
	tbzwPb+ZAB4l/I3cpNSBzyPkDZvUEBQ0sDAn0sj1HcZoxwUliEDTVxixt6WCji1TCpoIXf5B3f7
	OiTvPpbHHGpV+dd9naxA2bNju6XM06jiOkr4FZYgtYivCrQyW2wSrF9iFODoWsuIeeSEZWEdDQQ
	VI8LdlZjs4x++av66C1bS8m9IiLNy1LCwKwyp3f6zYjQC6rCCrun8vVq3gOhPGfBrI+72SJSVC7
	x2+pL8QL4zD1rZXp7ufqaZM++OIjI7LaisqBa56qShff90s9rhqYs7ygfKyV2J4Cgs0/rGIUvWZ
	5D5y0R2KKvY8x4ap6EAxcwSTYKO5z6cVhBw0bjKnqSmzgY1Tv4zd7+hwYY/buZKN7ld5OaBMwCi
	yE3wSJ1NJSZ7X6trAuYTCjAIPaMqacNw5izjJnnx8ZrotjU5JDQyaHH9huFtT3bGZVWmV+/5wL9
	AfcN589458++fgT8iEGDhuhYGwiJj+t5xXuJNDg887NUfoQHGHlXS9+vnOl2QPcCO1JmUsbNArd
	TXPV4pL0Oru4pi65W
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr26028336f8f.11.1798374819139;
        Sun, 27 Dec 2026 04:33:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.80.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36183308f8f.33.2026.12.27.04.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:33:38 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Date: Sun, 27 Dec 2026 12:33:17 +0000
Message-ID: <20261227123318.615-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
The controller has already switched to the new rate at that point, and
the download of its firmware stalls.

Raise the limit to 4 Mbaud. The UART is clocked at 200 MHz on this SoC,
for which the driver already computes an exact divisor (UBRDIV 2,
UFRACVAL 2). The value is only an upper limit, ports that use lower
rates are not affected.

The limit was found and this patch and its text were prepared with the help
of an AI coding assistant (Claude). The test below was done on the phone.

Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
---
Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
v7.4 has the same code here. Not tested on other SoCs.

A 4 Mbaud limit was proposed in 2012 and not applied:
https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html

 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f..285e2b9 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 	 * Ask the core to calculate the divisor for us.
 	 */
 
-	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
+	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
 	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
 	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
 		quot = port->custom_divisor;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
