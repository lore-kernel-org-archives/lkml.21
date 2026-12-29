Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580292;
	b=ibMqq5+7cql5/dY+Kv8gUz1if/zjObuuQNu90V6kJisoPetI68CuFGMHi6JoUmOFyZG9
	 +4RevAnsCkt8Di73/TcaASpmR6VOWLVk+tshrqpYYcnN2eKNyRlC8VdKRhx302bLk8O9l
	 1ugbHOApsDtCUA0N/0jlD7c5qX+ALMvS1a3alEmbvvu9TiBSmNP7pkeXCjZoSAhjXdURU
	 nKXgYHv/irhuBfbnBSvcZwmKiwa8ILBd17jSAjLHYB/uh91ZcdTC1Dd0LGLPfOzxKfi1A
	 qCbaM9quexQ68wLarp0Nm9dxACzQ/n4d4stET8t8jjh+Nw4owyICM7lT4LuPYbPsUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
	b=PA9Y4z1jKXoUIH7q+CRotBcR5IhWpf1VclDZ0DKpWGRdxyeFgyYsRCHklgrlWg7zSpjV
	 hlBDpXm+UBGGpAG54AhSRPNXgo5CYkItdrfKTacPKWPfRcEWYixOOM0ombRZEqthispEj
	 boQz/2XOF7DjOcsjIZKdy/u51EDC5qwBFnZkBsDCadtzHS/AKSTxN6THbwR5UwkZyKPWs
	 zshvXYDjwg27uPkUZtfZ4ZqJjOlCD0myvRLNnJB5+Px/25AY5CV6UmUkK1IVe8SEZif9s
	 zDRINER9bHhSs7b30INcJh+GXes3jEk0JSL0azY4fJys2zmzo+ks/13ojA93AgsQckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wKrOPB0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA29606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA29606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wKrOPB0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so47525585e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580290; x=1799185090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
        b=0wKrOPB0pUYUaiM+PEWPTxYChaNLQ8d0WBHFYKFlL0eneLNczyQyhiSvxsVi3FiZJa
         xLOZK9HNpQ+JjiUeYUxo871L8f+LkcvL5u4ArXm5pv1I9mO6jxmInEBVMdWJzyVaOANN
         mCQ69fCzi0NIEe7OMFX+DbsztB6WD2/NMEHhtaGnWcjEfvFqDahIppDT0H9+n/K+fmfD
         Ab2dayLDlHA8Bo6PQkcENuQ1ynVNPOtYcgH9BA+/B6ez0fkYJlbG/citm9y7SOIHrA4F
         PVRT0j0m2NJ51JRVug98VypoZU4PUbjYdWzTbVXAtH3obED2rAKGhfZ7L+aDfcXPDvze
         CF0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580290; x=1799185090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
        b=C/h7E+jp2tIrdB2KgAnE2lPsaE4XU6Y/eIT9vGP+6zLNszdAklCSFEfUEOjJZOmsNS
         C8zIcZOCEq1OBa5p9Z/0kNmn1b0ZmSvNRXHmmCB+jwFRIL12+oMa1IuHNHVbHTtRaxMh
         JqYfUyEa4Wy+IIl2ZZoPb0Uwng7uTad40BCdVpQ1Oi4e1U9ros+oIMJ+4JBL9C4OzJcV
         pDB6mEY/8d1S8dpNWdESibKEOTVXvds3/aAhqbk20UyBRJmI41f1QYUh//kPDXanobz6
         LB8kFuuX01e4ye2kKczarepqAjsTpOPNC8XnNHEwZlgrtb3+MLCUqjSi6G/f4SVZj0X/
         /qoQ==
X-Forwarded-Encrypted: i=1; AL+hErFvUqcX2vRdk60oo8qLXtcnw4RgUD1zYaJByk9WbbG14iFk60q7jWL1RIANwOQXKIUkGwHx0+F/1j3Q4gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvx8DZz0XI756wwbIiD95ZTXrSaIGyFyzxpWl4AeBAPv2OEH+C
	9YXLJhdKCkZ/+QEWE/4o5Qc3D6GIh9g5kfRdXSSpo0eYeHdbzRwBTIyY
X-Gm-Gg: AZFdTZcVXO/1Xl6XWg9BLsUuRzrY67n7dPp3f2dinSMEnndhrUM1W2PPIGe8NGUyYLO
	DXic4uZHhOVe5UTLKnd/JIturPJjw0pKkvl3ZWR2J3fTPhzXFhGg6gNaAEl9q7bafADHzCrM69w
	lIVyByABL8MXRyl8XoPMwgY9ZWsR838k1IcubJYeUDbQ36Br0P7vFj//g5kmYE9fhJYR94fqGw/
	zD4d3fDpW4Ue/TfVr7oh2+bqTNU0AKs0mvUe87NpDnX6hXCiqlwPkxuh11i3XNO3FWxhuSs9xVI
	64DpJfyU7AmshUhsmC8jJbz7j2DkmEdCOOS+Hrfg1cyofZw9IAB/L1SlygyVN5x2AUph8A72ywb
	rhBk2js/XYlpTx3mip/1pJzYGrSooaMHB3dVCT8nnOx7Usr47yQNm9XERNQaI5Zz95Txl7ObZSJ
	daeIAmHmCFh/VYKoMYVmEs4rDEwaFCah2173gcAnemWO3As0M8NAZ4BZq14wiuscKXzR7Gu9V1B
	+otoUE1vT0acgikXaU6ajpcW4WKqs7Vjem01i30hiktNAn9wjIfiC8r1YqvfY+L9B2ADYXlDK3c
	OCL1Zk35hyGpClsxpo3OnAt6KcIkFPnPSSXfZWpgJ33kbOegECRIvm0+bItWlTRJbVTP8eo7enb
	VBuJ6t8ER4Xg=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr378569465e9.32.1798580289888;
        Tue, 29 Dec 2026 13:38:09 -0800 (PST)
Received: from localhost.localdomain ([196.235.226.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm44799515f8f.55.2026.12.29.13.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:38:09 -0800 (PST)
From: Salah Triki <salah.triki@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Salah Triki <salah.triki@gmail.com>
Subject: [PATCH] iio: adc: ti_am335x_adc: check dmaengine_submit() error and propagate DMA start failure
Date: Tue, 29 Dec 2026 22:37:55 +0100
Message-ID: <20261229213756.34264-1-salah.triki@gmail.com>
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

Check dma_submit_error() on the cookie returned by dmaengine_submit() in
tiadc_start_dma() before issuing pending transfers, and check the return
value of dmaengine_slave_config().

Propagate tiadc_start_dma() errors from tiadc_buffer_postenable() and
reset buffer_en_ch_steps and total_ch_enabled so adc_dev is not left in an
inconsistent state when DMA setup fails.

Fixes: f438b9da75eb ("drivers: iio: ti_am335x_adc: add dma support")
Signed-off-by: Salah Triki <salah.triki@gmail.com>
---
 drivers/iio/adc/ti_am335x_adc.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ti_am335x_adc.c b/drivers/iio/adc/ti_am335x_adc.c
index 79885f50f3d1..c296a9298827 100644
--- a/drivers/iio/adc/ti_am335x_adc.c
+++ b/drivers/iio/adc/ti_am335x_adc.c
@@ -232,6 +232,7 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 	struct tiadc_device *adc_dev = iio_priv(indio_dev);
 	struct tiadc_dma *dma = &adc_dev->dma;
 	struct dma_async_tx_descriptor *desc;
+	int ret;
 
 	dma->current_period = 0; /* We start to fill period 0 */
 
@@ -250,7 +251,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 				     (dma->fifo_thresh + 1) * sizeof(u16));
 
 	dma->conf.src_maxburst = dma->fifo_thresh + 1;
-	dmaengine_slave_config(dma->chan, &dma->conf);
+	ret = dmaengine_slave_config(dma->chan, &dma->conf);
+	if (ret)
+		return ret;
 
 	desc = dmaengine_prep_dma_cyclic(dma->chan, dma->addr,
 					 dma->period_size * 2,
@@ -262,6 +265,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 	dmaengine_desc_set_callback(desc, tiadc_dma_rx_complete, NULL, indio_dev);
 
 	dma->cookie = dmaengine_submit(desc);
+	ret = dma_submit_error(dma->cookie);
+	if (ret)
+		return ret;
 
 	dma_async_issue_pending(dma->chan);
 
@@ -301,6 +307,7 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
 	unsigned int irq_enable;
 	unsigned int enb = 0;
 	u8 bit;
+	int ret;
 
 	tiadc_step_config(indio_dev);
 	for_each_set_bit(bit, indio_dev->active_scan_mask, adc_dev->channels) {
@@ -309,8 +316,14 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
 	}
 	adc_dev->buffer_en_ch_steps = enb;
 
-	if (dma->chan)
-		tiadc_start_dma(indio_dev);
+	if (dma->chan) {
+		ret = tiadc_start_dma(indio_dev);
+		if (ret) {
+			adc_dev->buffer_en_ch_steps = 0;
+			adc_dev->total_ch_enabled = 0;
+			return ret;
+		}
+	}
 
 	am335x_tsc_se_set_cache(adc_dev->mfd_tscadc, enb);
 
-- 
2.43.0

