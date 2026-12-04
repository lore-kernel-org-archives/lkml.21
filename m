Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363205;
	b=VgC5YXUlauwAzIA1G69UqgeBP0A/Rrbge5FRIUgqenLnTPYJqQmLEj+3oynlyi0oH9zp
	 b1EbvPAfwehzLcuYrg5YffBrxlIk/zPzXSFa/R1s58gKn5u1pLqbIgRF9iHwJJ7INFPpz
	 TcdsRL78qhyU0jUmBQ0wVPesddoOaP+y5haG+2NSE4NNl3auhcW93c2mY/dtsVdxsHqaV
	 OeKwMqTEQxBpugEs1iPH9civGIws/wYLAwKswt4zaug2s6EopUHWd3zsdjqVsgFis/9J+
	 k/OuINHiLhXcV4QaBbh2bhLy2VZrxo3TAzvHnBH2kjMMo1CLJ3PwUObRoxfltzQ885Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xn5h80ZVIitL5U9Ih40sqb9brgltKvVHBo9bXWI/61E=;
	b=wQidkUaCpOO29K9pghC+HBantE6dxzMlozdWq0zfYXGby7ujurH2WM3mXaxpYRdTBa0B
	 fUGW1L1yeKb4qZBtVB9kBYzjBL7CKmyY+N6TizX5Ym4Q/njZwnvPmuUs4P1HE1EPsLSft
	 5Tfy5x1NH6RZcrHDkp5GQl1VdQmFu2TCgRM78kmxLiJNDRnF9mk8T1xPLDOMfgSgUwvQF
	 4XheJ8UbNbGuVN6O1lh5PCXUirt2Gv9EnGBUGALi3eIik+bDL6vixcutqL50fNHXQG7zz
	 1bM/UqCcjVdG7xsz2P9TJC/ZgEHyy26iukQT+A5uG6eZnOR8II6LUElFWRFiL1J/PwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCAI6EjT;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9494606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9494606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCAI6EjT
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so197282b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363204; x=1796968004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xn5h80ZVIitL5U9Ih40sqb9brgltKvVHBo9bXWI/61E=;
        b=bCAI6EjT4yIGcpPaZjZEIqUuAvNVSnk2FMIKDfG1L8LZNAcVK7Oijt/TdLcp/bF7nh
         W6ItqdmYVJVNjbOOaMj8igMbB/t+foJFr4qvhciklqB29LH7AzYmGeC5gnJtpoO88+ZT
         oHH7j9148lyXgCVZGOKOKPpKPVthk2fCbp3UFRezPrpeqDH7P6tVacEygNjSEICflVbS
         xny2mXlMpQkOteClfNA5PTqs3KhkGg2m9C1wxl2ZIl55S4IqdgBZGnxSsgyfhqBLZK/Y
         M5asPGUim7Q08igC99zfQczTiDT3ZGMMxxbDiangzmevPKR80e87DGEuiLVaCi6hplb6
         ExWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363204; x=1796968004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xn5h80ZVIitL5U9Ih40sqb9brgltKvVHBo9bXWI/61E=;
        b=iBjenXqi02JG8e3mmEl/SOINL5Xc4+2MYCyfWUF4tf4Pfu+1EBemKItT43/SiYJqsg
         viiOIkukLr8a19CmfT/bmJs2PCVMbxzffXsu6fQYz0PU8NQEI+D9IKTmKdMhHcsikdgY
         YC7yC95vZu/BAlZiLn9pcoICSqySOg0X1JoNEx/v44CbrSGLWMyxENIRYmJIoXtUwdnE
         nZ29A9DzPBBDx6MDctUeeziGS5F1luzxya2EnJVKQl2GEC7klPvllBtPyMypfmZt97um
         z5A80mxaq/gS83GZ8ANLOCOMhxFYJcTcCz6WMR/TI0QCQuMYTHXVtq9xJPHgV9xjC6jM
         riNg==
X-Forwarded-Encrypted: i=1; AL+hErGUISlgeIEb+02/3K4ERj2/gT4RCBIa9s8/iZcO2/RHxris9M8zi6gyB3apixVwJTDsfschwtE/97GzNDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f7b0eAoWwkz5XgPXHw9JA2tXMwvoO3nPG0JXVZeOv4xAIs097
	2jhx3512dpUh7pWt8pC+gLB6XdZVg+SZJap0kMYrPgUA+z8SeVghDCG9
X-Gm-Gg: AZFdTZco/0tX65u3K2PYapZgmNpyJtVh+unfVoHlGHBQnefJ9EmaprwHaD19r1tPZxn
	uQ6CEpYvXu7vNk19GIC5RuqSoS1PSU4BIAup+I06uoC9UFCcF0IDn8m5j0T9FCRYClPJur1/vrc
	1nyaogfHJr363Wqb9hNGX6oDL+KPwPPcn2VTMlSQ+Nj/l4zb6MMyFHIr3nhtEyJzx/qYmS7VikY
	zzZZTXuZzYBWPXm5tpgi79JZW7UdFTSzPRVy4/FYPOJt0CKQ0uevD2nS3WYrOXsUoLV3qL6JkkQ
	K+aXZvKXwr6DugPS0448jJwajoUTDeR14RD8ctJoeNPtE9+De83ZU9ZRe6HmQNSTCc+5e5zBJ2O
	NT2scQfP5lhORkWl4fgwBKYjeEgReLUBzn/2GKBOy2vQLGy4/g38zVvAJxX/EgIEyhSQT3lAmUE
	cerUty6iA8wjr4hAnuL0JabexAXp+HCV+jO/HkZHODuWPrCR3LcAcRcMWXyg42ptRXSxjHyI6IJ
	d/egEcSS+OhSeqfIfIRVMOwkWY1qZmrB9ZA0u0lVM7HgGVAszZaaMEJRrSBllERfwNAnD3iq9Xn
	vRSJfOM+fcVTSIP1txiHj/1AFClviCPlMg==
X-Received: by 2002:a05:6a00:3d08:b0:8a0:58c3:8ceb with SMTP id d2e1a72fcca58-8de2e2e69demr1059445b3a.45.1796363204030;
        Thu, 03 Dec 2026 21:46:44 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:43 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 3/4] mtd: hyperbus: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 13:46:29 +0800
Message-Id: <20261204054630.3443342-4-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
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

Both current hyperbus controllers fall back to a CPU copy when the
provided buffer is not usable for their DMA engine, so vmalloc'd
bounce buffers can be handed over safely.  Opt in to keep large
read()/write() transfers in one piece under fragmentation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..d61bd4fbc966a 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = true;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
-- 
2.34.1

