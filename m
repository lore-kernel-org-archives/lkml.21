Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664229;
	b=gxXgdTzYTPUbeja6Kt/Y4roUlpCBR7liME/P0EROHBAAmbX1ufx2ZL41JVWuEtZuNAge
	 +NbHzhp8K3DFWQwTIiASZ/66eiQHtHqpFxFkGLDGdkh9dS4xSWFoL6AABmF0f57fQFvDc
	 19rPQAFt0YfuQssUqsc5t3c+paNIZTPmpH6Tp9s31JJ9zJf7X35vlYy7c4KPIM1QM/xfH
	 X6lVSqwbCbLhV6SWMz2nKiJ/WPcYrzzR4lRtHDnc+weKDW7DijbdBenurVZNzimHm9oyG
	 uTFzWLjVSgqJINctTDRDvOS0g1mK9fA+VgsCyyTcD3s32UGokhO46cIVdEExh9S1buA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
	b=W5Jm2PtJcwtFYhbGeG8gY/7EfUCtusVkroftmbxj6zG+ABwrDgZbEkj5x0wveVuICzIG
	 UKUP/RwX0hmTo2CU7ZpFFPCrSEotroE5z/LP2qnPAEt6NhlX6V6PahIwKGJU1WCohxEO9
	 ruNkuN+NTDJH8gzuNMGCrSIqmhxeBm9UtPuxgVnG7MKL7OvnjkpysgYbZxpvNTAS0JFXk
	 avGcOYFABNwq3t/r+hp2+wdfXNdAFwSEMgJvqeSonqKwME30rTOj7Ccao5Oh8ouf12mgM
	 2PcRYXSh6SK7gsJ8RV6fCPshx2vyI8V677V5ZVRdTBYmhZInUdxA7eONV5UeVcxaP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BE2606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BE2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuerE6OP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so25906495e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664227; x=1797269027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=SuerE6OPh3m/Wx7C4ZxcWBFCp/4O0D12L51kCpuZL3qGrXTAK2YoySQZwPO2U7ctjO
         ZRBh4xox0DsU9uJ7nCwIh0TBzOm3zLFbsyqvS/AnFJSG1xyBR79Hv8fZsZHbSUxIYu0f
         s80zhR0kB/2BXb5ht7IHOtyb+npXazrtrKOVoZfQk+CxYyF6h6bJFInyJlJl756esZZZ
         OkpVIurBTJFL2fqN/zRbwBpCkpq1iuJ3y5cIqI7Bb4ErRuE29jmu3CpBZkeeTZnfufjQ
         VP1s4rn1eK96RsljFibFJAFwZCyDuQvDL3yFS9wHuY4gWOLoCEsuzUXQPacAOSNhvMwu
         QITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664227; x=1797269027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=qHvYVDzbmfA5dhP+k8JNw6jOevr6i7y2HBruCFvmjI9Tp2BAQK1ptMpqAlRepGcU9C
         iI8ItRDanC5VWy2kNGBLgJziACYEvg+y5uA/CMknw8nRpxViU5vccP7UlDKQzXTSJwUj
         ypuIbJREX67lu3RZcLtFt2voI8xRgWqzumFtHZ6wNjWHhTvTAIqi9fvq/kGzBDwDGL5D
         mGaVfTb7Rz5bjf1DMpFHcTGsDTUcdD+Qi3eickuwwvozf3Ze7KcANHqf7nBTv8JUndz0
         a8ODu0kW4dEsB7R3Mb6cRqODghuH2Buke0DvdTWpCvAOCZFZV+UTdFFzXIqvmW8IaPpI
         75Iw==
X-Forwarded-Encrypted: i=1; AL+hErH9bKNLaa+Zs5H8T8eZ87o5fL6zIKW3s4X7ZSF8XWhLZEIVzrX5aDCOmP5MznfufT+C/3r7myQX2Jsk+Lg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H43yRnuzIGmwKZnMxHPcRgDgGlDyR3f9mJzy9ZBziDlQjkMHt
	u5amppPYGQl6gLHJH2e5+zE6kUQklsAuMKQ+xW/mmWNbJj3qY/mdhHwvNuDOsRw3
X-Gm-Gg: AZFdTZd9i1AllHNWNwq2ZyiKrN+gW/D9XJg/PtwGhk2JfSO6JkZr+opuQjI7wIXkhgE
	H4/K2D9BLJ07D1JdocP5ZIrvuTALNrEPNvUVhZLrYprDGgo9b7Kow3Y2HZtTv4CgcAZgK8cBmAy
	uxqoU7EhNlFITEUcdRkP8PD4q3VOYUP3+izNFkSOz9/q2khr9o3N9jM+L3fpUyJsf+XfE4K58FT
	GIvC98hDgtKpT9K14fdqEmObcQ5Loo0rUc9GplE3JsukXN2nqlnR5r89tT9NxKQyW9qSSTSeraC
	27XIPe2bn2Cp0rzEOCvtJHmM0k52x7b1WkC8Lds0mowUOYLwbrzh7XQfclcQmNuZ1jCAQ3VODY+
	1ApHj46wm4Dt26HAbsdx3oc3Pe07gRT7Z9fusz5UntzAwvqugq6wxH/F9fZD4CqMjWModo+sO27
	5XaJ87+LOuA6fKElJRrWOlm5axHU/dCiZ3VkXkrXMSgkh0pp5i3wU+KNMc8dPXLMFrbDiZyuzNG
	vhhf831KNX0WfRsyvn8tvLVnx4y2STbm9EfM7RAIqhHkxKOVm5jg2vykHazU581CyT+opsQOMiT
	e/2ijg3Wn4Xgf/vQuMXCJWbkhIXVJRSVSOY=
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr219084985e9.2.1796664227245;
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon,  7 Dec 2026 18:23:41 +0100
Message-ID: <20261207172344.3616028-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
without doing so, for example a DMA write whose address is not
acknowledged.

The stale status stays until the next DMA read. There
i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
and returns before the address byte has been sent, so the read returns
0xff for every byte without an error:

  i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
  i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
  i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data

Clear the status when a transfer starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

