Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419110;
	b=JRLzZ9hOa+HpbR/N1FMlKVwnJM+26rbCMTkDcuYiTX51klB7A/9kGWZuAY+T1oGez9UZ
	 q3jFJ4iNMCu3Jba0gNBABq9JsUEzvaZGbBfn6E95A3PCvXcpCeSv+voiULN8SRdAi/FZJ
	 gVRgdyKCJ8qFd9OVaN7GTFC0PimETv6sibpxZ7z+HRDaXgZe4S7fodxAYKq3M/7fZMfrv
	 yfn+FfjhgmEYlBbQTNdGBY1VgkXfsqgfo5zIJcnMSt7Ynx0eRhaVdTDq3/MlhD6RuKX6d
	 vMzEusuVY8OOrKJReGeEj+jbO9ovyqDwsDjhwQAZxexa4QpFkvlQB7IfyYntsLv5aSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
	b=jaNwNbbRtptAmDvVU3kJTWCszhDkuDwGv8vqmId3kfN5dt/8zg0ldGP03ZTCWQqnlGu5
	 s4oV4ZvLnr8FBAAXEN3YNl7nwzatDllMGeZvYGO+/LNLMvScDITTMYExd9iwFs5M8Apfu
	 icmQfjSe2Bse4iBhb4tpD2+YaXUeg64MknnsXjNZx3E+cqaKOMDXcg1GwAQyOfe3alLp2
	 QqhArRpAXe/ab2pPpjf9oXYHgj5OGwYcIpYOUQJGE5V+rq0xD+A7D/Z+eyWqPg12a0TKF
	 uJ33B1UwYxf17e1YM4gSQJ5+Gt514yofcpc85fX6xXFSf65X0S7okU6LMQ+AlAcifhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmTsyJ2e;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8E4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmTsyJ2e
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5037453f0so9536565ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419109; x=1798023909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
        b=pmTsyJ2eeWb6sQQLSRXLrdD2FosnbnwDB9vd5vgrAcQ+SSMTnhRZzo5qXq30V3KenW
         81+rUwXodZXy2f2K8Pokss/4KhjY380M4RBJoLdCOBorSs1yJqqEgwUGvg7EiwsC24i0
         3oM1uP2gZIwvB9MzIX90s9hbrnfNb+gDAuwD7+nj/29Muagl6oxCqDubwW0mz3OPxEZp
         7U8cjqcDsMnEYILpkE7mZlkhaZ0dz0aDEOqHRuQBEni/jb4rlI2j3YlKHXuC1teTGiVW
         3MEVyBlrmefkBASNSKIDWm6n1p4dD/S8oHcTn5xliU2/U+M4H9jWRYMHGEuy2FygQ5vd
         C8KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419109; x=1798023909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
        b=oruSIYvymdWFEUQtn35hquQ/clSCpSOG+U6P93QJDSsM0LRdtV/HY9tO4WXafzv6Hu
         6cuB10M05VARUEhD8jP869RKvxsRBAuwfgeiodHoWJsLfoiIuUrTXwPiPLwT0w2OVwnp
         eMOXYOUD/OkoMywYSJlBcKAnSifJ0IoDA+tC7cr3sAyv2MOqHMQSbpmUfgSa/tNbfiNy
         odjer69Pd9OcCV1JYmuzxlkycPYV+X0AN71Oblp8fLXa9EoVIGt/FLr9X4pGuiEabjZh
         4QXvnvGRhxxJdV0i6eMNRmGMlg2XNvC4+19+LauAewU+tk1F3vXS94fZo7XSt0Tyg/Sq
         S2mg==
X-Forwarded-Encrypted: i=1; AL+hErEdpeXmk85lnxLcKA+nSyI46QH8doM+yDlIVqWla7JTx7Ix5wHDWKC0jGT8ZezAcfgMw3jMhL/F2Tk8/VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpp9hWmoEohnHdyxdYErcwALPgrc8eVfUsglaY0/FPCGZ9SkVL
	TYZJyql3sLfNLk43INtGa1LQH2VXV9T1jeyE5VUBU87WgVc6syxhZfiO
X-Gm-Gg: AZFdTZfGA9FELKwDT3DIQZm+cw4kEz6ojoD9eqngigecek9Gc/g/eQD8LZFSKXnnRtE
	VS99DEWlJ25tt15NWKj85Blg2Fml5bkDvFoyHLES/l2wbCWe7nSR7GcIK4ySXzMYh0tlgWRFdr6
	NroMGXeSDE39IWhVoPqXgy39OOWinBOFJSmkJaBQKwlHUt3k9EkqII9yhfygzMnwY1qg586fknD
	fWMbXQQgwt+D6pHAnMA70IJaJC46wFpeWUPmQEfEdPGdrMHeeSyyAJKVQn8W8F+h0FA5tpLfPwA
	5nfogxvHGUUOqQCJfa9vUkurzfRf4jU3WeNHFK3DUNAB8T9DeBMozuk7pR8PeEOshkSpNAsE83O
	TBFeab547RTk5BSCxSSxgsuk2Wx7bnbrXSY9/OPhlzhBnC5gZe/dznzlMhdaRGArB33uAjuK8/J
	+2hv1DYM/VmWei1q33IaWEYqjVSoEcLwUrzy5M5AQQHH+EUBQoCsbL7DeiqT9QIxsICv3Dqipj+
	zzNJdIDOrjUW0KoJgtG4uvqfPDy3PsMi8Ht6dzvRne1XxTwpt0godpQf2hVHN9EKRnnBjtayLJy
	RBnbovr6lMD27M7v0tFsc2YqWL4fS8j2noyRO5M/aPDYqk9sUjDSY7yiSwdTegaGTvlT7FW3UaH
	gpSxcCAKzqgBFlQrjzc6DRg+mGeZlmfYOPvP4F2kYON4jKvQOIZdP/NzRa+A=
X-Received: by 2002:a17:903:3886:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f51f21f466mr21060575ad.26.1797419108846;
        Wed, 16 Dec 2026 03:05:08 -0800 (PST)
Received: from akhil ([59.182.243.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm40699995ad.45.2026.12.16.03.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:05:08 -0800 (PST)
From: Akhil Arul <akhilarul324@gmail.com>
To: ulfh@kernel.org
Cc: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Akhil Arul <akhilarul324@gmail.com>
Subject: [PATCH] mmc: alcor: add AU6625 quirks for DMA, UHS and the clock edge
Date: Wed, 16 Dec 2026 16:34:58 +0530
Message-ID: <20261216110458.234251-1-akhilarul324@gmail.com>
X-Mailer: git-send-email 2.56.1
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

SD cards are not usable on the AU6625 (1aea:6625) in an HP Pavilion
Gaming 15-dk1xxx, even with PCIe ASPM turned off on the link:

 - The 1.8V signal voltage switch fails ("Signal voltage switch failed,
   power cycling card") and the core only falls back to 3.3V after
   about 30 seconds.
 - At 50 MHz with AU6601_CLK_POSITIVE_EDGE_ALL set, every block read
   ends in a data CRC error.  The default-speed sampling edge works at
   50 MHz.
 - CMD18 DMA reads get a command response and then a data timeout,
   at 25 MHz as well.  Setting the AU6621 DMA boundary on this chip
   breaks PIO reads too.

Add no_dma, no_uhs and legacy_clk_edge flags to struct alcor_dev_cfg
and set them for the AU6625.  In the mmc host driver, skip the DMA
mapping in alcor_pre_req() so every transfer uses PIO, drop the UHS
caps, and keep the default-speed clock edge for all timings.

Tested with a 64 GB SDXC card: it is detected as high speed at 50 MHz
and 3.3V, a 50 MB file written, remounted and read back compares equal,
and removal is clean.  Reads run at about 1.3 MB/s.  ASPM was turned
off by hand for the test.  That is a separate problem: the PCI core
refuses the pci_disable_link_state() call in alcor_pci when the FADT
says the OS has no ASPM control, so the reader still times out on
this laptop without it.

Signed-off-by: Akhil Arul <akhilarul324@gmail.com>
---
I used Claude, an AI assistant, to help me debug this.

 drivers/misc/cardreader/alcor_pci.c |  3 +++
 drivers/mmc/host/alcor.c            | 10 +++++++++-
 include/linux/alcor_pci.h           |  3 +++
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/cardreader/alcor_pci.c b/drivers/misc/cardreader/alcor_pci.c
index e76fd4b5d..6669a9210 100644
--- a/drivers/misc/cardreader/alcor_pci.c
+++ b/drivers/misc/cardreader/alcor_pci.c
@@ -38,6 +38,9 @@ static const struct alcor_dev_cfg au6621_cfg = {
 
 static const struct alcor_dev_cfg au6625_cfg = {
 	.dma = 0,
+	.no_dma = true,
+	.no_uhs = true,
+	.legacy_clk_edge = true,
 };
 
 static const struct pci_device_id pci_ids[] = {
diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 892a62a19..29031216e 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -694,7 +694,8 @@ static void alcor_set_timing(struct mmc_host *mmc, struct mmc_ios *ios)
 {
 	struct alcor_sdmmc_host *host = mmc_priv(mmc);
 
-	if (ios->timing == MMC_TIMING_LEGACY) {
+	if (ios->timing == MMC_TIMING_LEGACY ||
+	    host->alcor_pci->cfg->legacy_clk_edge) {
 		alcor_rmw8(host, AU6601_CLK_DELAY,
 			    AU6601_CLK_POSITIVE_EDGE_ALL, 0);
 	} else {
@@ -787,6 +788,9 @@ static void alcor_pre_req(struct mmc_host *mmc,
 
 	data->host_cookie = COOKIE_UNMAPPED;
 
+	if (host->alcor_pci->cfg->no_dma)
+		return;
+
 	/* FIXME: looks like the DMA engine works only with CMD18 */
 	if (cmd->opcode != MMC_READ_MULTIPLE_BLOCK
 			&& cmd->opcode != MMC_WRITE_MULTIPLE_BLOCK)
@@ -1056,6 +1060,10 @@ static void alcor_init_mmc(struct alcor_sdmmc_host *host)
 	mmc->caps = MMC_CAP_4_BIT_DATA | MMC_CAP_SD_HIGHSPEED
 		| MMC_CAP_UHS_SDR12 | MMC_CAP_UHS_SDR25 | MMC_CAP_UHS_SDR50
 		| MMC_CAP_UHS_SDR104 | MMC_CAP_UHS_DDR50;
+	if (host->alcor_pci->cfg->no_uhs)
+		mmc->caps &= ~(MMC_CAP_UHS_SDR12 | MMC_CAP_UHS_SDR25 |
+				MMC_CAP_UHS_SDR50 | MMC_CAP_UHS_SDR104 |
+				MMC_CAP_UHS_DDR50);
 	mmc->caps2 = MMC_CAP2_NO_SDIO;
 	mmc->ops = &alcor_sdc_ops;
 
diff --git a/include/linux/alcor_pci.h b/include/linux/alcor_pci.h
index dcb1d37da..62ab27969 100644
--- a/include/linux/alcor_pci.h
+++ b/include/linux/alcor_pci.h
@@ -257,6 +257,9 @@
 
 struct alcor_dev_cfg {
 	u8	dma;
+	bool	no_dma;		/* DMA transfers do not complete, use PIO */
+	bool	no_uhs;		/* 1.8V signal voltage switch fails */
+	bool	legacy_clk_edge;	/* HS sampling edge gives data CRC errors */
 };
 
 struct alcor_pci_priv {
-- 
2.56.1

