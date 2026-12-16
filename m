Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391752;
	b=WiUW/yKKG0bahbnM05M8Ow99mns+CZerI1gqazpvEx9LK6guJXqtaZfzgSLqBkpcGMLJ
	 suPCPePSYH1WDG47T0zNZKPY3D31Pkh0TDJivHHILqgUMpQ0WlPgcHgV5joWa8KKri2Rr
	 Fk6hadOoY726Zk1Eib6yzVuFAX08xwEap8v86/hm2UvBCBvu14HoCH1GzWAsVWJ3BchZR
	 Hj5YYl2mSdL7U/1zzx834jDek+p04nTbz9if6oUEMzvfJOkScWAR4RGnMkBMUKw83tnUI
	 99sBOyNCRmQHHHm6ze2mA/ZOQ5P1P4krcG6no4JAIRjPf2PW7iL12mvhkvOTHArDb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
	b=vS+kOqHUSbKO/qnK9dUW558cqx5uZ5VS5+bCrBOrDcJWKFolhK2aqOstGS+xVSNdi9Vq
	 SsrenHfnP6TBx+n9qCNvt4a8Aq0LgQYLRE3qPmI/pAZxlIFFMAkC2kVyKw87kphA668V/
	 h1+IqngMvxYnYZAYXttGdeT/9kmQoNnj5xfqdZghSyDNUhDQxbnGbA164siEJa8RDHhyr
	 KSdKJe++RYCFs4uYH4poi6IBv+Jp2e+DKBucI249VV+sSMpXDVRTrQyL9mc285EUuvARk
	 NglohpAJBcg75zW+DXxSYh7DvoBD8L2SfwV2smoaEpmZLPxZ9gxqxMtqVLaQwMWlcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB45606A692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB45606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866146dc791so745514a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391750; x=1797996550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=VYmyGgmEKbcT1oKKu10oJncIk+GLB/sB4sE6HbcLr79+C3K6hOHXHueDsawAJV6ZmS
         pVfDq6QfhFBmbZ4O1YwmHFG9BdEoPTz74zldbtcot+J30x3zOWpnVDvetmmGZhJuuFko
         XvJKN+pDVs7oR2mdp+G5U9ZZ8oMSDE2XOCv2aehELuPDjG+iBJI0qDaCkuMAosGAdHSp
         COobQWGYyjT7SBcLOzLd+gS/Yhua11rsUyoajt99A5iwOdcMmZS2DqzAw7gfRyCNzXhM
         S1r0YSAY7zo4Piso2saHpzbNHCjCvATs5XM130itwwkDFXc+3gg++hPTC86UYgnFY2vn
         DvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391750; x=1797996550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=iCaFnoqU0n27M07xNWEmpbaXdS+Gx/cZJiXgA/AXOLQhoXWDJ1jAFSgpIp9AhIvoGl
         gVlN05tsn33JmWlI4LTT9oRQBBOaF+w06bo62Ux44de5tjZ3ISrLXUkILN4dJQ+2BuwS
         FHPHfxmUJJ0WEEbQLXskCJb8LCBh0ciAn5xr0R/GUycRgEr4Y8ak6l4saOoqnU7oJuaL
         jpmEfwxTfjyquRnn8mK2/1xpHlGy8uZzdEemoa2U2JGcRHLsc0dfZSKKJI6NvRahVOKv
         BGTgCVhU0EEOyk6NO7ROEbiolT2uFFw8cMQZNP/Vo7pE/6ieN+MKatcFXockbSeULJWQ
         LwjQ==
X-Forwarded-Encrypted: i=1; AL+hErGC9zb1n17dZQQHsgT2RR7q9VZjHr8kycwkRQsR+Bs2Pfqas8H1dCRzHLXGYbJ0FyA4596K9Plgscf5gfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFiJVoJNiE2ofujNcqCihGrWPjt30c3YLw6oPano/VwkSHNtR
	xhKVSkFGpHiq0JOaPypKr4Jih8Pptk4F+F5fLc+hlKxLM5VKpYvHF0kX
X-Gm-Gg: AZFdTZfbKLgb+a+XR1oJH200+PZwjLrNKm+gJ/FiUByp7S8F76yEuROsjvAO80KOKnA
	cFEqk7a3XUTW3oA4OrNinjsjCD+VGE/96GznGe/8VVZIWmJez7f5x4Ty6L3TREXG/+ZySd3OlyC
	I8NK4y9Luk8BvlaW6sMcvY4VhJ9K9CwqvfvRFGVF7T1sT6V6H54ivLqvuXUqFFc7pLw+ebyDoe4
	hYWlmjbxmdICWeI4Qjbw2JyyhFWo6N8cTfwGN7tXq6M1rcUy/DutwROkxJA8K8yhPjgSRAS5Cb9
	9SP+9qfO+VEsFuf0CRfTTC1Us3k+zrZykL64P9OL2SPE7G7s13cn7Yj3OlPrlKA23Wv8dEaTjG1
	/X9lotoa7WG/c95SWpb9XoH3tNasYBDHP6NglTsSNunEoCGjV+megUVdvPMFEBIKHMca1Uv7OlI
	gA3C0tFORMxsGcnmBYgA1+NTFuaWEoBJrn1oyhB2Qz4HH/rz16CTS0hpEJNdAJbp1cvoYY77Ekc
	5PlEkF/io1K5HcxWG3NXWYpD5tfjGk8XW/1UXIEzJ+rzcH5pRL3mpWQeCXnVGYMUX4gyLDhZG2B
	YEGUuNj63AtIvYIGF28MmzAkon6DD2xUeYNgXaDht025hPcgNFtc89Fpr9ESxdQbWb5yQ9JTdKZ
	HnwpL4ezQ5S+oJDhm3AruLts9Lq2z0LYWariqD4RmKN7mG3/rYqh0Mgn1a1F0ZiSOtHlceU/sc5
	53JiS3YWnsFn5fO7xNt7771Cj53gMeo8cnJcNf4TVLVhwr53kh8z8eFPLg4bRv8pIwLybE2+iw1
	p2RghSU6OG08sfiNEHp5Ps1
X-Received: by 2002:a4a:d0a7:0:b0:713:d536:1d33 with SMTP id 006d021491bc7-7200147ea7dmr403519eaf.46.1797391750291;
        Tue, 15 Dec 2026 19:29:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:00 -0700
Subject: [PATCH v14 03/13] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-3-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 5414ba6ecb36..06cb9dec0db6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -834,7 +834,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 0a2bc8a3c91f..31d0c58e1d80 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -220,7 +220,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -262,7 +262,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -282,5 +282,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index ec3043cad899..7a823362e884 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -99,7 +99,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index ef390fca1ef6..b1edba4a5731 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

