Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161672;
	b=orjcm4iPRXgOayVjC8UH12ccZKSzsfjqME5XyeJjnS6XOvbsTMbYm0f+lNHlJnkg6SWe
	 xpv2P5eq2T5yXdaZSNVTZ1lMmYCNbVYrOoMwcgMtdytrBPZEs4D2rPXSQO4TJM3YkSoVO
	 g0wnmzKi8doutw9hGGe5eYa7NLEpEZtuVMDrtHJcAeB0frOnwtVarRHo+AsiI6QbTia0B
	 /IvmE6pg4do1vIZqXExRGuRO1b+Qxfqiit41AGAZZ8VQWvHmRV+VGseW5zDErjQWmq+E/
	 iiehEK0q2oVk0nWqDzvq65Wf+DvrLpC566fUxNQp/Dj+DHsUzfj6rd1odukjfB/eUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
	b=YgaKxTuXblFBdtwmKqG1mexRp+xCw8nfAWiAEMefQ/cOdBTTJB/wIp51CCeAPm0qVKpe
	 3Bt/1VVY+yH6GiiMmkb2+e55jRkG2M4sjAtSrbr2Gsm9vU6MZGLywGjQ2+JDT8KHcHEZe
	 mOvBCCenL3XDTQx/TM6RG1Zc1kB5UEYTtibwCXVaZZuHk2Kq7AFJ4HKfpi6Fb2C7pHVLT
	 ZPyIIdDbq3yIQlbHGaSU3deJwofCgR6ot93yi36qxCwMOvzuVKZ3yRLSCuyD58IEOaTEG
	 AcCW4rkTzEIWqN9zVrRnhHeRA587pWVkU3u/gbCQhuS1EbS4hUSAK2yHdXW+sIVb9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtZbzsCQ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8348F606A688
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8348F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtZbzsCQ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c530a7692bcso325654566b.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161670; x=1797766470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=NtZbzsCQz/yBGeuUAzwKCmCnDIwjGAg/KcIRtIsohHJ6K9RvxCmS8aotnF7UW4HHJs
         G7H6JtTa4IWLL/VTuq+vUbsN1InNJIudAo8uVLQ6Ud1oegDNvEXntWw5vZfJ6u8emqy+
         Zi9X3dd/+36AaTXkcjKvTI6jZYJlUSksNV7T25f0gE02dBa4HGDeu+8P/k7f6cYeU88c
         WLyA3pgM3VQJmjIRbkeLsMkXQ/THpQZufQFHSW5CO/NGBtc//iJwm5IUHAbjkAXbQoeJ
         eGy8pDUS3wF/WWZp0bhpUO7K1cnkgfTE7arMTvx+r+RxBZ0fdBlgc2uA8oJ5yei3JRho
         gG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161670; x=1797766470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=jdHnkSnv/on2+zl3E0djwfA4pBTVOZDGJrosmc1wr0cNQFqYpONP/NvTo58BRhA8Dw
         TnfNeE5rC0m8VGpH0CfeOdMWf7cyu39E0E29a1jm+0G3CiMTQykPxAQG2QcqPNU7rZoM
         rgSct2lS+PnQH88g7JIEdv1joU52Y7/fp6TxYNjA/UbG9Dw5AFb0J9gGue4S7lHuXYLW
         PesTK3P+eyfTQzxLHm+Dmwsxx7X+RxZMqwjsPFgLwwMj09SEqZKY6RutBncDH/Yg/rhL
         X2+TLn+ACuDc3Sf42EsJsOEZchAcCJAcratM184ZCsVWi8Io/R32ZShszDz3rgFTchPQ
         igAw==
X-Forwarded-Encrypted: i=1; AL+hErFUE7ypIxZCyUTT/oV98bR1ALaSGCiwSVmAnvTnMYdjgaBZohCWmzSiO4EPy9pHTQlKzR8wpF08hmUEoFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHctNKjinueGslzKdq88nVKExJSAfiHxtjAJ/kNRZn/MdF6Coc/
	Qz5Lrv6lo5fWoP1dt/dogMX0j7YmlFJxzmvCNwZg1tB346UceYmPuJ5n
X-Gm-Gg: AZFdTZcpl+giQh6qwYLrBNW0LXJ86xuCKDsexxw3h9iHMa5jtF88t7w5TRGhuai9+2J
	vx1OYZ8nqhH0HX+m8LoaJVYHU85ctd3c/BLg6kRSsyNK32qYA/UeaDtStzV7zpzWtMq6l9Z4d78
	XkpJgKjJOruvov5eG0bboyvQAvd8mEG+MwWojrtAu1uRyBZnlxxOLt5/XDLGtZHGwcvo3Csprcq
	d2wktWhKHDNTWuTz+5s3I58FbP4NZqHi0OirwcmP31jkuBiyzuFjMmva+mOG5QIZDto7XmJULds
	4Ffcg1ZsGhSCZXIYKAGGk2IOrxCGS8GgbNtCNdIJn9lLqreTefTx5l+PQ1Cl67BxNWQrEkkPEQX
	ZxO1m8hNjRT+fI4Qa/IxOa8BiLFeTwgHyr4KakbB4dbpXtnsGKmoAIJYwOvn0ADomJJCj3YGBJ1
	YS1b9abzW/JWoUFjKjuE84Pjlw3eoSzF10jpLvzUy32FmkkI/4T2f4bLsdkgl/vMr1cNO+ZNwCJ
	kJOXPDvTaYM5erhkvVlbyL/XxPpLiE3NcOx+LM0cQ6ALw2RZ1a9XDg8b87B3mQ+qaOWvtz8EMOj
	h7p/X3RJF9NciySolC/8qfWFWuZZ
X-Received: by 2002:a17:906:794a:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c55f3b63958mr205252366b.33.1797161669886;
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm57087566b.38.2026.12.13.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 07/25] bcma: Translate core addresses through the bus ranges
Date: Sun, 13 Dec 2026 12:33:42 +0100
Message-ID: <20261213113411.2139181-8-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus the enumeration ROM gives addresses of the
internal bus (0x84000000), but the CPU sees the slice at 0x85000000 or
0x86000000. Read the first ranges entry for this bus and translate the
ROM, core and wrapper addresses before they are mapped. A core outside
of the window is skipped.

Other buses are not changed. Northstar also has ranges, but there the
ROM already gives CPU addresses.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c   | 35 +++++++++++++++++++++++++++++
 drivers/bcma/scan.c       | 47 +++++++++++++++++++++++++++++++++++++++
 include/linux/bcma/bcma.h |  7 ++++++
 3 files changed, 89 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index b40618a4fb43..d42777b7df8f 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -205,6 +205,33 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
+				      struct device_node *np)
+{
+	struct of_range_parser parser;
+	struct of_range range;
+	int err;
+
+	err = of_range_parser_init(&parser, np);
+	if (err)
+		return err;
+
+	/* Only the first entry maps the bus window */
+	if (!of_pci_range_parser_one(&parser, &range))
+		return -EINVAL;
+
+	if (range.cpu_addr == OF_BAD_ADDR || !range.cpu_addr ||
+	    range.bus_addr > U32_MAX || !range.size ||
+	    range.size > U32_MAX || range.cpu_addr + range.size - 1 > U32_MAX)
+		return -EINVAL;
+
+	bus->range_bus = range.bus_addr;
+	bus->range_cpu = range.cpu_addr;
+	bus->range_size = range.size;
+
+	return 0;
+}
+
 static int bcma_host_soc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -233,6 +260,14 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	if (data)
 		bus->embedded_wlan = data->embedded_wlan;
 
+	if (bus->embedded_wlan) {
+		err = bcma_host_soc_parse_ranges(bus, np);
+		if (err) {
+			dev_err(dev, "invalid ranges: %d\n", err);
+			goto err_unmap_mmio;
+		}
+	}
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..a351c808f4d0 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -153,6 +153,45 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 				       addr);
 }
 
+/* Returns the CPU address, or 0 if addr is outside the bus window */
+static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
+{
+	if (!bus->range_size)
+		return addr;
+	if (addr < bus->range_bus || addr - bus->range_bus >= bus->range_size)
+		return 0;
+	return addr - bus->range_bus + bus->range_cpu;
+}
+
+static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
+{
+	int i;
+
+	core->addr = bcma_scan_xlate(bus, core->addr);
+	if (!core->addr)
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(core->addr_s); i++) {
+		if (!core->addr_s[i])
+			continue;
+		core->addr_s[i] = bcma_scan_xlate(bus, core->addr_s[i]);
+		if (!core->addr_s[i])
+			goto out;
+	}
+
+	if (core->wrap) {
+		core->wrap = bcma_scan_xlate(bus, core->wrap);
+		if (!core->wrap)
+			goto out;
+	}
+
+	return 0;
+out:
+	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
+		  core->id.id);
+	return -ENXIO;
+}
+
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
 	u32 ent = readl(*eromptr);
@@ -419,6 +458,11 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		}
 	}
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		int err = bcma_scan_xlate_core(bus, core);
+
+		if (err)
+			return err;
+
 		core->io_addr = ioremap(core->addr, BCMA_CORE_SIZE);
 		if (!core->io_addr)
 			return -ENOMEM;
@@ -466,6 +510,9 @@ int bcma_bus_scan(struct bcma_bus *bus)
 
 	erombase = bcma_scan_read32(bus, BCMA_CC_EROM);
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		erombase = bcma_scan_xlate(bus, erombase);
+		if (!erombase)
+			return -EINVAL;
 		eromptr = ioremap(erombase, BCMA_CORE_SIZE);
 		if (!eromptr)
 			return -ENOMEM;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index f71e96b53121..b7e79176dd3b 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -348,6 +348,13 @@ struct bcma_bus {
 	 */
 	bool embedded_wlan;
 
+	/* BCMA_HOSTTYPE_SOC only: window to map EROM addresses to CPU
+	 * addresses, unused if range_size is 0.
+	 */
+	u32 range_bus;
+	u32 range_cpu;
+	u32 range_size;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

