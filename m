Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844951;
	b=CJMdXTCaYzDocw20YVi7GKGOEgTsKCSzw6GtLWeMrx2PwrCYUC4AQmeNHWgcAQy4IKWi
	 EpKDeSDnGpwptHc2pPM0+t/67fp8dfOo3NR0YVxmiPdJHYf6RDxe8QRDcN1ZhSJatFGGh
	 glV0084Ez67dIYEXBAZZmymp7BNXRDmREIrC0kIfAkh0wngbbdryrsfT8z9TiWupuw/U6
	 E6Nh8+gEeSddZAHY4YhOeFREkSP/KIszURmHK5hrsInRpBXmUDAjx/eHWoLM1+CLJ8pYr
	 5MlZ058ON3SF2QN1yC1eO7RWULvVuIrtDcB3yvyig8kvWqLXObM7FiSlWAiDPWZ/F/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
	b=WX/t217pf3ZTwn7s/lbyEEwS2GmXO24UwyMrdAiTznfyEXMzQmwi20RqYba0L0uiA051
	 719TiEW/FU3itJxPVA+OHGfUCzk+2p79N1kwdhZI/E2DoBcWtu4hVi2ojGXWNFuB4Uxr9
	 77u5/5Y0/qzdkPsJKWIg2bL3DTW32K0xxdKDM4/aZL8gxxyeRJ16/m9mxG21d0Ki9Aemv
	 yy0FDBA8Q+t474/tawOPF4LWpbmQgla6hAVX4dyJaOhQCCyz9oVgmAs3PI6SkDzDJlYMd
	 MG684IbdzxXy/6e1SVruzsH1KKQZYMZYvIzA0vpMOT82xwJd7V9g5C0dp/8aDI1nldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBqNHeUt;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BF6606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BF6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBqNHeUt
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-847ac7ccd85so797828a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844950; x=1797449750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=EBqNHeUtVNeBaZLksPPoIgC1AvAoo2AKTlFVvO+ElCALfoanzqPgcBnGkByMFmCz/n
         w/Eb3lEVrzzHa85rtV38961sqJKaLZl6MbkLzljjE78ELf80Ynt1SxuMie4Osy1v9olj
         XFCDeYA+yU91O3ek1LzsRim1umfWQDult+PDc3PLg00AXqwDmpXOt5mVyakcGZaJQTD+
         tDgX+E8HCsUnki658ir/2/wKN6YJCDROK0VscrkrgnhC4w6Ce6k8xfu/FHgbbzOjsJoY
         NVlJlBGcev9Yyw2NZFi/W0xIrFSWZiUAT2FVpL+XxB5Jab5B4u2zYruLftw0Dj9NjNhu
         /CcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844950; x=1797449750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=iOtkwDeWSnuWA6sCtJr26AMC/xlputAkbOrLFK8YI+bTMpt0pONQGMexcBSEWFCCf3
         Td2pleIJbnv6g5mxPnYvlZVDiteryyTUkSazzPJqZ8CniqKAbbAWC/GuBOSJwR+JnPQX
         ziD1kjdyFmgwTBKfn1FMTFxAa+jRc7+ypsUDeVMqdmNs9xUOEp6K5O7+05S3sz5FaUAf
         PZUhrJ5NSSsvhRHaXydbzdZIj0cA7sSkoVtnmRXdq4PFHqNUkU11A9TReozkP/hrOAEu
         Z/WCseAOL4Rfmlb8/8nEXyf3f0jUR3CqiLHugdPx6nxRR8mh21yPTwXxVKUvIuKJpxqL
         EWFQ==
X-Forwarded-Encrypted: i=1; AL+hErGwSxTHBjVxhqwRLCWvSNuZQQuvOA4r71uW0Kz0E3RG0BlcPlWDRoqtscT7+lOI+4Iphqaqx/0VVSPHTjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z84J3RdKqaZ6r5AuptZuixMNdgXr1FfXcrBs0+u0WKY6fjIryRU
	M2USyxShH6aqH08rwTE+SbRWrNnZPrPwJkF/MX2zZFtfVRXXE4/jZ5e9
X-Gm-Gg: AZFdTZclruMnKFfvQPkTmronfdl9WkpEou6Q3Pn5dfkiKo0ravd9tPg4OKw1D0PI1/Y
	VPxtqLz5jCvEjA+R3Mt6f8elnxsKwbuav5PNNe38sJG9VJWhXPiPu2TVr8tSL5wdY0NGZgd5J6q
	pDooV1pwLzhxwcs6BudzgZXv03asdGwgPSkgltvMFOUFyrvFpwmXLJYCmzYNbZl2aSWZA/8OkNf
	CzkJmhprs2ndRsgJGBD6JnmVljghm0n4ljAPn3/zXWtpuzRqA/RpucPt6jYKHmczVi+xw2TCtYU
	zugzLM5lXae8+9ZKmBmsuypdUyGNHdfHkN5Qs/ggPHGddOzVYhpJiqGvOVb2xoBlyKvrNjSrvu7
	QXhiTvO4rjs/wP6AEIwnqxMu1vw43MHtj5GVhJ0dH13cB+xGVZfArpwail2vL144BTAcWyXwFyD
	xMiU7sQdJivI35OGQaQuNAylZngBlG8qMSjvXiPHV73NIW2PQPng0wUVF6I4VPLpZFL0adPqqx1
	AWUGOixx8I1hfvff/PxHa8p6PIbXQdzomLhIgCrglHifqTVU2X+fG+wTHZ0LXureLLAEa1UCFKn
	rbSxRHEBLkJjjhEaY0BiUltWK31rtPBUjj2fd4II9ArwLWmBqckrX7Pio4kBP0yGR2OtLKk01Bl
	eeP2NJJ8a/K/7c5TvFws4vD5/H7QZwnt6jtZsVnQUX/83tgi/ESNm+GTHhLWKeFXoG8CD65eGB/
	w2GdE23yciKvzzFYsIvxmDrTdQM0IdCT3RLRWH2gTiCyjx0pNhU2pKwg==
X-Received: by 2002:a05:6830:438a:b0:862:c685:84bf with SMTP id 46e09a7af769-8643c11a96cmr3043456a34.4.1796844949896;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:40 -0700
Subject: [PATCH v6 4/5] mtdchar: bound OOB reads to the data in
 intermediate chunks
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-4-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on SPI-NAND can return the spare areas of some pages twice and
never return those of later pages, while reporting both lengths in full.

MEMREAD limits the data and the spare bytes of each chunk separately,
each to erasesize bytes. spinand_mtd_regular_page_read() walks the pages
with nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done, so a chunk whose spare bytes cover more pages
than its data also reads spare areas past its last data page. The next
chunk starts after the data bytes alone and reads those spare areas
again. mtd_io_emulated_slc() iterates the same way for SLC-mode
partitions of MLC NAND.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all 256 KiB
of its spare bytes reads the spare areas of pages 0-2047 in its first
call and those of pages 64-2111 in its second. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095.
Other raw NAND reads are not affected, because nand_do_read_ops() stops
at the last data page.

Limit the spare bytes of each intermediate chunk to its data pages, as
adjust_oob_length() already does for MEMWRITE. Leave the final chunk
unchanged so that SPI-NAND still returns spare areas past the data when
no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 7e1ea2f7584e..c4d4d19adaac 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -790,6 +790,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

