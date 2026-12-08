Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753442;
	b=Ytets1hFmGFMFh3etYjjSXlZr77zzTvA8AMF+0xHkICK6eVUqs0wYXnePLLuD0uU6cdT
	 OoOKzzVjPes8v6QC5ElLD64ll5AJhma3QXO2C+U70pEEfhDD1zq1pZ2SqN1IiLXxVoNuz
	 kHLyNsnknTDfp3SDfoiZnV5Mjc06n534L0Zwg+6472/DP+KgUqxO5SuXdqqFZgzgI2yFD
	 ZouqHJIBKtsApSQ5wj8R2LKCHG3B/myp3xpBXmQKWe213HiPLdRxdZYbBgVJEl93QtLlD
	 zXzqW/dTezBbWVPY+lw4x9tVgke/P0nKgaczWzpQq9y11UILgdxkSxM2s6MfkFae7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
	b=iYmp/yuXBYnrLdNH/dv51s7L0cY/9eHAHKB8K8vAhOxtCv4vfh/uuSzrkQL1Tu359AJv
	 DITRceZUe5/F5j29Shwd2br5kbsbKFY3JFTscowHy67jVTL9PBXwPcZtUlbwXaAEDvVIC
	 /wlhzjHjLlrDXHYXC2HHacDfxY7ONhoPDWG/Uku5b0moQ7rAgOfaV4ZsNAfWT+NLdgtUF
	 EAcBXXKK9M3FUtzJ2J0i9q/ltob49rzDojFeIjxUPWST6xiIGeFkKIsSMv0wwIUdcEpnO
	 8oHdCDWouWO6iku6mJMoRfNi23TLWWNKkcyMbKCLCb/sGh32zsNfUipidNgBzdlP/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F1E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1h8dr7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so55675e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753441; x=1797358241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=mQ1h8dr7uenLy1gWtdlqwzWUAjQOJGVRNa4G3EEkzOtWENNNk14D7+PdPnCDREvM66
         tAyDkydVfKkaIMMowLTW5C5G07ky7LfjvAl+JSitsl5gDN5L3NyjBXn3xbHbPF8Bx882
         QGBf4uwNyldZzBRz3dGbCv+bfc/hz2O6jS00mXbUC+EvHQioJpDx7KmSCh9VUJaHXl7V
         GxpMu3DOSBo0GJ32rAO805BpAXmgGZzR0xZBy9UhBbtSAGPJPxKGplqPExZRYIFVST7P
         RlNiZWPXrYic+0WcoZoLGI8yEaENdRxDLRGpzVNx6a37OlVvTk08/ZV9fnb2+IsqvcPW
         pBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753441; x=1797358241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=HCtrbi/lVrSOT6uomvwj0SvB257XA66O/O1USzLbS4i9rE1BPmq3MP/EW6NYzmWNPl
         NHnNvJCDObc9W0OVFqtclqZGi0XHnGmWMSagMCmFSr1oNwy8OpFY0HZxAb3N/t0gjKha
         CTeYNJ74Qk47HeU3dDfVr+XaDwkp/wJYxE2ivmzpfkg5hjUpB79HXBIEruBQVErAA4ef
         liqfFIU/YkW62B52ncsvIHVtZPkUjwA8auKW/rWucX3raTChhQmfZ+avh7/W31pvhqWE
         RUh9tAnVA4vQNIyrtw2VL4Ifg6TcQLHI6HQ4nwIWl8XEwDSxJIfjhvaaYD83Fc45Mo51
         lxUQ==
X-Forwarded-Encrypted: i=1; AL+hErGkKxQHSbtDDpiQAZMVnPZSQoKyxGkTszI0kE+h8AcZgheKqrXJTcEJZkecmlAAomayEXYkqyXB+HukKEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mbJRia8Z/S4W1IE4SGnkVUJMndN2EBxBC934YIoitxR7IknQi
	GJHHG+22A3SwZJ22Zv6IbisBK0yyCctrgGUF6yMbcuOCCjWGH1GtzWrb
X-Gm-Gg: AZFdTZdnNQ27UJfW9luY52c5BG5aY/4euT9C5OINlc9dRkLjkLu0cUO3O4RqiHaWYEW
	blf69G/75+FJS3wvrswyedYW4js/0XBdleDV3/NMHt67aLDfnX26Ir1jDUqOzp6QbfU1feOQVV3
	9AT6tmuqpLmtMJsn4FDjm2s5JClQ2MZL2BtatPpeYuv9CraM6E/A2Un5cqL95Bc7yJBFp+Vt5CI
	xmVvOL8ecCoGhTrjONXKVCqX8Krr1sYtz9mPg2ZThGGIL6DB0sv7g6BpvaknKV73M0RjwmGTKXW
	pqmJap+4uO6Obfw09ATKrfrw0PCXEWhcljACOL+0tq7IRIrAcKWSd2VWKAJnQWQtS9TI2Red9ie
	lBzBu9ABRthFtiloeGyC+0ZPGlTEmGYy6Ys4WEDXp8i62pzeCPmu0P6zoq1m9Ln9KqK81ShBdLh
	SEU7jj1YshP0UCgBgkpokD30f9Jv5DKqImNER5E8bqDFKm95PIDrNqcwA5iMp3uUl1aOsehz5oZ
	5grK4DtmdbN9IAfZZ8dFhOpZFsSdoKbjsuYxoJisXnNd+rjEyjZ7KKhUcrohhJQhXXtgM0Z0ukq
	izh1Htcmx+q4Xb3EzeeX7BDcrOSknT5ziAc=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr3024115e9.30.1796753440675;
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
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
Subject: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Tue,  8 Dec 2026 19:10:33 +0100
Message-ID: <20261208181036.1795541-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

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

