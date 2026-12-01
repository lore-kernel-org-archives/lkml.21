Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128308;
	b=K+RoX/rkPGRJL6mkOru+HcB8c5C08RksGFzBWzPFgdYD7za/1HTPQfHVRvDmnHR4gyaP
	 nTel1HXn//6Twr1cEeI4wY+iIJ0alyg1w0DLxft7ldlU4cMB3eApRl31/QZy9EGyV1T6F
	 IVccou2h5dAA1XKCTrZjK3f+lOuE1xDvePwtC7dt18EG4f9IP5Fv7kGaRiNtv6NpmF9Ax
	 ELLbFZISUxJy5gtiD8N5F6RpQU4Vxvy/DW5Np9hSsDWkbh9jLUu/W7rCanIKzWOhQvNR9
	 /7YpWCd273b957gRmZp7Dq6A2ok8jkKGNbkHV5VnacuharCYeY5pUSj32VliEYDwmog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
	b=TeOJVU6VgpkgFl9CxantVGlfx/WzbOTBkljvan9ZYkttILFGnEgpezalb6uw1QnytEnJ
	 p7OIElWRbSj0WhWmnCc+pRkaySFzOVB/O8FictDWxqoHwMbkgQ1+rl8ZF989h1ffmCWl4
	 emVYZXIWcayVma7D5nnF1p7qXfSZa9lYtTctS9+aOa4cqxKvPxGFR8+g5nQ6p5mV0OcCy
	 pAr/QOpXhDV160QqIaczNN7W5URWSFg8ZR3aSts9W4Jn2JxO94zwYIrslL+dWyQ7e2JNG
	 nqH0CuGq2xGfpPUP4YlARXjcDql3a8OgrDBDRGNvy/QGuj1ZadyM/fpk8hS+JKALzGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLrYpAti;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC89F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC89F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLrYpAti
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04b676219so63022775ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128307; x=1796733107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=eLrYpAtibZnB3CzaYTW0K8UaLy5bot3EiRTgt2KOjndnsbX7DeCiH/oxB3WWeNdtf1
         JLWIJNJBtOl7Xvm2QZfTUK+JwlZ4oN8Tv8TVPYrICxUEvQhrVwFoAHSSab2/ulANnDFQ
         RDIsv6PJILVWp8Ml1mzorimchAvUEOxEKjjAdGqFtTSLHLgRsuCP9Bj94IaZsdFe3ihv
         FL6YFlXus12D/Qcvketnq+aCBenBGi2knAFoMF6M19Z3+osucOX3rD7l6FtgrkP0sLJl
         jaEJXYWut6YYrPeNI/Vw2zOq9Fq1W2T54TkdVIRAtq8w9pRVGXy8pZYZxXsxKLavWbiq
         XVEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128307; x=1796733107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=gbDeIvgIrDH684B8/V6nccB9OY33vmJ4jxjthWOrH42ZSI8O6Rj2aJYcy6/xdEHcAi
         TXkn9qF6t9CMemY2z2bgNwODA7P15joLuXLLJwoTHDDiAHrJ5QpNGS4SXAH165e6h0x4
         DMtRADOYbUL2IvU70A+m+BZWrS5awZ7cRsLdrWfLl+y0crLew1UBpGfym+2zOyDaQAGj
         fQ59CRgQ8fdGZrmuXQl8jHAIf7Vx0epobZg5f4P583x85L7grf0uURzitrRgSJerr23j
         nLT1eTDIFts32lHOnyZZNRH0qEVNKPW1Sg6Fph6Zol6tGLps7InEgeBydgMORZR/Sv1v
         KU8g==
X-Forwarded-Encrypted: i=1; AL+hErGy0yuTtCrhJSh/6vN+HwG1zKIyv/sr4mliMbYnSl55VjOEvHRW400EEVHUgnOt+nHIv7dbcsQ0+iG1G+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RxhLFTpv0SWUmFVoRQFcBFJe1/yI7sVaG2Ns8q5oqM/5nhPZ1
	wT1gz9S548svEatDoeu3ZhR6BAb36MiGweW6epWk4u3prrBWdZeJF50k
X-Gm-Gg: AZFdTZefFaLfWhtl0i46eM5cm55fdnxwXYy43a4ekMIpXCqcJ9u1ef+k4xkt+ch8qDx
	3L6uitaybdZfdIBf2ucTED6b2eeZ/9tF5U5EBfe6qxh2CQEp6bOHouNMv/6Zee2OxFb+AXmR6+v
	lhVc9Eh7Mzf1B99AO5D5KsL8Jhuy+LqwtXX3I46uJW0Ehw5EHd+YVvgGG7S1u47R72T2UnRhjwj
	tcpJkKvHQ5BjN5Mv28xxa6S8ona8PvwhjRnu2ozVlNKO6PDaG4xDqBLucaMrluIWL31w96XYdLw
	fXWI9Z3BShFK6qHs3ZyP7eXy/enwrA7/ApT/PVTk4iJuC+SnBCDomrmu051PqnF51Y81NYwLuJI
	V/2D/T9dtQ7anpbKEdY4+0cJl6p+ASSu9Xdjwcjot19vRDur5S8+w54lIAJamk+nRRfhrakE1Q0
	0V3CLko7Dknryw0+oyDo/Xa4K+FBLxqaMC7sEWIiKVSLIen56CfiVIlYcYtssw1GAu6Bvr4nL+h
	TH3nOdvNex3Kizq6jsmSiIsRKaQyl8hwTgW1MeUGu9jVpr+8USb9Nw6t6+YtX7B+X2UaiNMRh6v
	rGbS7Ekme7lfr98UhzY7nfvwidZZHNWVrnSD24JN1PfVKg3XkWk=
X-Received: by 2002:a17:902:e80b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f03f181759mr406064065ad.34.1796128306828;
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] mmc: meson-mx-sdhc: bounce multi-segment DMA requests
Date: Tue,  1 Dec 2026 20:31:30 +0800
Message-ID: <20261201123130.814-3-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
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

The Meson MX SDHC controller takes one DMA address per transfer. With
the default single-segment limit, a sequential read on a Xunlei OneCloud
(Meson8b) typically reaches the device as a series of 4 KiB requests.

Allow up to 64 scatterlist entries when a contiguous 128 KiB buffer is
available. Copy fragmented writes into that buffer before DMA and copy
fragmented reads out after a successful transfer. Keep direct DMA for
single entries, including when the optional allocation fails. Bound the
block count so block-mode SDIO requests also fit the transfer limit.

In the previously reported OneCloud comparison, 1 MiB sequential reads
averaged 13.11 MiB/s with the original driver, 13.05 MiB/s with DMA
merging enabled and 69.43 MiB/s with the 128 KiB bounce buffer. The
platform reports a DMA merge boundary of zero, so MMC_CAP2_MERGE_CAPABLE
alone leaves the queue limited to a single segment.

Link: https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Use the scatterlist entry count to select the DMA path.
    - Use a managed page allocation for the buffer and keep the existing
      single-segment limit if allocation fails.
    - Keep the buffer at the tested 128 KiB request size. The merge-only
      comparison is linked above.
    
    RFC: https://lore.kernel.org/r/20261031200925.3364-1-yuanzhenpeng210@gmail.com
    Codex assisted with the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 86 +++++++++++++++++++++-------
 1 file changed, 65 insertions(+), 21 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index 1f8f8f0fbdb6..c32564d20659 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -8,6 +8,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/gfp.h>
 #include <linux/interrupt.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -16,6 +17,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/scatterlist.h>
 #include <linux/types.h>
 
 #include <linux/mmc/host.h>
@@ -27,6 +29,7 @@
 
 #define MESON_SDHC_NUM_BULK_CLKS				4
 #define MESON_SDHC_MAX_BLK_SIZE					512
+#define MESON_SDHC_MAX_SEGS					64
 #define MESON_SDHC_NUM_TUNING_TRIES				10
 
 #define MESON_SDHC_WAIT_CMD_READY_SLEEP_US			1
@@ -48,6 +51,9 @@ struct meson_mx_sdhc_host {
 	struct mmc_command		*cmd;
 	int				error;
 
+	void				*bounce_buf;
+	dma_addr_t			dma_addr;
+
 	struct regmap			*regmap;
 
 	struct clk			*pclk;
@@ -223,8 +229,7 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 			   FIELD_PREP(MESON_SDHC_CTRL_PACK_LEN, pack_len));
 
 	if (cmd->data)
-		regmap_write(host->regmap, MESON_SDHC_ADDR,
-			     sg_dma_address(cmd->data->sg));
+		regmap_write(host->regmap, MESON_SDHC_ADDR, host->dma_addr);
 
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
@@ -361,24 +366,59 @@ static void meson_mx_sdhc_set_ios(struct mmc_host *mmc, struct mmc_ios *ios)
 	}
 }
 
-static int meson_mx_sdhc_map_dma(struct mmc_host *mmc, struct mmc_request *mrq)
+static int meson_mx_sdhc_map_dma(struct meson_mx_sdhc_host *host,
+				 struct mmc_data *data)
 {
-	struct mmc_data *data = mrq->data;
-	unsigned int dma_len;
-
-	if (!data)
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	size_t len = data->blksz * data->blocks;
+	struct device *dev = mmc_dev(host->mmc);
+
+	if (data->sg_len == 1) {
+		if (!dma_map_sg(dev, data->sg, 1, dir))
+			return -ENOMEM;
+		host->dma_addr = sg_dma_address(data->sg);
 		return 0;
+	}
+
+	if (!host->bounce_buf || len > host->mmc->max_req_size)
+		return -EINVAL;
+
+	if (dir == DMA_TO_DEVICE &&
+	    sg_copy_to_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len)
+		return -EIO;
 
-	dma_len = dma_map_sg(mmc_dev(mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-	if (!dma_len) {
-		dev_err(mmc_dev(mmc), "dma_map_sg failed\n");
+	host->dma_addr = dma_map_single(dev, host->bounce_buf, len, dir);
+	if (dma_mapping_error(dev, host->dma_addr))
 		return -ENOMEM;
-	}
 
 	return 0;
 }
 
+static void meson_mx_sdhc_finish_dma(struct meson_mx_sdhc_host *host,
+				     struct mmc_command *cmd)
+{
+	struct mmc_data *data = cmd->data;
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	struct device *dev = mmc_dev(host->mmc);
+	size_t len = data->blksz * data->blocks;
+
+	if (data->sg_len == 1)
+		dma_unmap_sg(dev, data->sg, 1, dir);
+	else
+		dma_unmap_single(dev, host->dma_addr, len, dir);
+
+	if (cmd->error || data->error)
+		return;
+
+	if (data->sg_len > 1 && dir == DMA_FROM_DEVICE &&
+	    sg_copy_from_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len) {
+		data->error = -EIO;
+		return;
+	}
+
+	data->bytes_xfered = len;
+}
+
 static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
@@ -392,8 +432,8 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 
 	if (!ret)
 		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
-	if (!ret)
-		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (!ret && mrq->data)
+		ret = meson_mx_sdhc_map_dma(host, mrq->data);
 	if (ret) {
 		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
@@ -633,12 +673,8 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 done:
 	if (ret && !cmd->error)
 		cmd->error = ret;
-	if (data) {
-		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-		if (!cmd->error && !data->error)
-			data->bytes_xfered = data->blksz * data->blocks;
-	}
+	if (data)
+		meson_mx_sdhc_finish_dma(host, cmd);
 
 	meson_mx_sdhc_request_done(host);
 
@@ -828,8 +864,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 
 	mmc->max_req_size = SZ_128K;
 	mmc->max_seg_size = mmc->max_req_size;
-	mmc->max_blk_count = FIELD_GET(MESON_SDHC_SEND_TOTAL_PACK, ~0);
 	mmc->max_blk_size = MESON_SDHC_MAX_BLK_SIZE;
+	/* SDIO uses max_blk_count to split block-mode CMD53 transfers. */
+	mmc->max_blk_count = mmc->max_req_size / mmc->max_blk_size;
 	mmc->max_busy_timeout = 30 * MSEC_PER_SEC;
 	mmc->f_min = clk_round_rate(host->sd_clk, 1);
 	mmc->f_max = clk_round_rate(host->sd_clk, ULONG_MAX);
@@ -838,6 +875,13 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 	mmc->caps |= MMC_CAP_WAIT_WHILE_BUSY | MMC_CAP_HW_RESET;
 	mmc->ops = &meson_mx_sdhc_ops;
 
+	host->bounce_buf = (void *)devm_get_free_pages(dev, GFP_KERNEL | __GFP_NOWARN,
+						      get_order(mmc->max_req_size));
+	if (host->bounce_buf)
+		mmc->max_segs = MESON_SDHC_MAX_SEGS;
+	else
+		dev_warn(dev, "no DMA bounce buffer, using single-segment requests\n");
+
 	ret = mmc_of_parse(mmc);
 	if (ret)
 		goto err_disable_pclk;
-- 
2.54.0.windows.1

