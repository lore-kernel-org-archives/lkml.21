Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686409;
	b=gxflV1ahHAE4142G3vhwK2oXomjHOlMJViiYhacVVT2CqGJ5NbDhna0fbkqv78q119UT
	 URhlp3fH3ELEStSFaqpqD8cGTH+KElzDPVZWL1UYUhORbL+8aF9U/iK0TXnOp94oXMzBs
	 BwFUbNIA58+eGjJDctMZ4kz8CloxxM8dI6v62Nx6bzBNyjj15AlJTkoNAsMF1YwD2aZOG
	 V22i9ndTcOddEn4KBV1LtXRIr1Ktjkxc7QNoDv3ubytm2xfhbG3Oq/S1cvUcNRcpSDkfB
	 BKr0M7gx7MBe5rKbCrOIhhWLsMFNVlNTwLJlYwDziF6bAk7ijEM7Pie36A8FMv53EAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
	b=sJz7zgKtRZn/D0NuujasQldnqqMH3oLhXAjhgelzODVovKmDuiRSnusMznTiQfK8rwxY
	 sYi4bUMqdn74G/6bOdcXj83E713HXqMcYPK+Wf5ct6HUUNFeO6ts/o15GZ/ZJruCda+0X
	 /ycn8Kj7y8LVnaQlTNBoMCoEF8Pd7f6iq8Txydp/OTPmzTfs+btWGJDwT8fhgkOs+I/J/
	 yvjAepS+FmQAzS26pupW6jgkRoteRth/vz7H1jUKrytBECwcwsGVgvEbcI8ZoCuVEvYxb
	 cXb3Ql78C3rfi2J3S33Ww+OJFI/ojgIpaGL/2K8ygjvQ4Fwb29U7zw3IJIz2fT98xfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fw/ST7tT";
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B19606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B19606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw/ST7tT
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so849381a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686408; x=1798291208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=Fw/ST7tTsxJvnjLfJTfigYTLR6TM4hn2jpqvmwaWsm94xqlm1ynriwnK7SBaNxlizz
         IPfHsIkMLDa2xGkbZRxbBkBM88+J7KikQHRHBpzmgfYX1E3zyLP73aR6GovvPfuHluIE
         x3ERyBO4z2YnucpSpzmjnIkHq3ta2PdXqPdjgtThacd/kE19hft3RKcu2kLjyfYvRRKb
         oWr714pQn9rzaLXpGdRJXiHW8MttNvJL8/dvKQ9qFDtN36nG/pQXr5ofabKO56bI88k1
         lAr1hjNC4g4QdPqQmFFvXbOcqep+fNIyhqO5NqdlHjRHB/CeTnIf9055/YUb7TicbNc6
         bVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686408; x=1798291208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=u3CI2wuECs5Vh1qIS9uUmpkHecj/1fW0xS3AMz/DvQ/ZLK2oDjApMxFJ+6tiHzHj5F
         z0jXcQgUUToNYCt8LD0nPemMMXZGtXSdAYB195k4WKoe/7BmqT8Ip1Xe7NIvCIP3GHJJ
         38CXMX0GiM3aBp5iWdGNXqQXF//crXpScueUW6Ez9zOxvBgJXBRgvZeF8ITTIi2pJfLK
         k/1kmB/vqW+CoWUUHL7Xbw15VPlMwrEIDMddUijyqH2yU/AZLfQk/DhtjhfaImPlyKWJ
         1WHQzho18qTYxB7ep8ouk//RV9EC6x/7qY17CvnspruNswpBMmqKofGOCpE+PgI/mvYc
         X/yA==
X-Forwarded-Encrypted: i=1; AL+hErHLNJHwrX81OnglUiyP0EH0B8MHhGTliRER8+wEd8Y/apCmgw14zfiuKzDkFuxLtwK5nMVdQimYWb0/BU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiHYqZTV578aYIRwFyplzf34V07zUmkMJTFgeR1aWKCHdeQ9Ov
	ZQVj1pvsvdg/XDxW2i0anVPvJYp553Rkp0Z7iUPS1A/nABSBlil/A6Np
X-Gm-Gg: AZFdTZd+0fHYx/BeiPj+u98Fyvi/6lUSEH7GlqFMW/n/jP8pLg6xnrxE/ftND1VvqZV
	CM8UXT6SXnG9VxDSXqrdzgl+eOBGuklt9K7A7oqR9BF9r7ENiD3/rx5ab1F01Zy5pS8qgzFxIga
	mSCILbYsCY0+bVF/7OEIahF1bQaeazn7NTQmCVVci9hzxi5vLqvONLTgwh0U/AdFNGQ8aWv+EEm
	L4O5EaznHRfVOTIAYZ1zG5QaoE1w047lWOkiuPS4PzNxCHvWpdRHd8C2ImGtejL+v5SCOCy+8YB
	pwRCieXpjAWxoKtbkavX389R1CSHSmTidRxAsXWml5zkIS/AWo0kQw7HyPhPbb+psva3OHRCmNL
	GiI9Yh0xq5r11Ksne2dC0F+wNxI5Dpu4UDC1nZL9rtUsg6lj7o1UkUQaRz0HY/wmxO+oFybZNoH
	dZ8/5jK4DFNeDUOhEpx/aH5xBwJNoJgU1EqTMkHy3gNgOMXTUZ1/HHlHyjywBBYIFFII5kOyMu7
	+s9rduUnBNeGHlNK6qUL0J9x6Rwb75XRXN4O/n0Jk73vimqyfArcZjqOwgdY4qWrirjm6pMctYM
	ZURoVgLRg9bDATnLQBSv8HkZ6kns8FePqZdfgqVw3Fs2LEVwRZMDmig4m6c=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr1632569637.42.1797686408029;
        Sat, 19 Dec 2026 05:20:08 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1552022a12.15.2026.12.19.05.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:07 -0800 (PST)
From: l1za0.sec@gmail.com
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com,
	broonie@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] spi: microchip-core-qspi: honor chip select level
Date: Sat, 19 Dec 2026 21:19:59 +0800
Message-Id: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The SPI core passes a line level to set_cs(). Inverting it leaves the
built-in chip select inactive during transfers and asserted at idle.
Use the requested level and adjust the spi-mem callers accordingly.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manually")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-microchip-core-qspi.c
--- a/drivers/spi/spi-microchip-core-qspi.c
+++ b/drivers/spi/spi-microchip-core-qspi.c
@@ -164,7 +164,7 @@
 	return 0;
 }
 
-static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
+static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
 {
 	struct mchp_coreqspi *qspi = spi_controller_get_devdata(spi->controller);
 	u32 val;
@@ -172,7 +172,7 @@
 	val = readl(qspi->regs + REG_DIRECT_ACCESS);
 
 	val &= ~DIRECT_ACCESS_OP_SSEL;
-	val |= !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
+	val |= level << DIRECT_ACCESS_OP_SSEL_SHIFT;
 
 	writel(val, qspi->regs + REG_DIRECT_ACCESS);
 }
@@ -508,7 +508,7 @@
 
 	reinit_completion(&qspi->data_completion);
 	mchp_coreqspi_config_op(qspi, op);
-	mchp_coreqspi_set_cs(mem->spi, true);
+	mchp_coreqspi_set_cs(mem->spi, false);
 	if (op->cmd.opcode) {
 		qspi->txbuf = &opcode;
 		qspi->rxbuf = NULL;
@@ -549,7 +549,7 @@
 		err = -ETIMEDOUT;
 
 error:
-	mchp_coreqspi_set_cs(mem->spi, false);
+	mchp_coreqspi_set_cs(mem->spi, true);
 	mutex_unlock(&qspi->op_lock);
 	mchp_coreqspi_disable_ints(qspi);
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
