Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800094;
	b=tTR514DhbtkmevSkCOJBAJ9n3aPSrB8xzFULX9XPfu/jM8OahaWydMqGCHbv8FDh2VOZ
	 u1B1DCdOXP6W3uRfXIRf2ivV5uZxxfiW/9qKD/vKKgbjnspRVI3iV4Rn781dlPE0dwq0w
	 vmIr2rx/dRciSNUMEDg81B8fsvKLjzWTIGWlWJdwh415heLHH+O+mMii5Y8YqFF3faLKf
	 0l36UvHiYK3GK7O2n6Or/opLRWx6N/ATClYEhmLC9shV3lreUPcjm5cQIV1djT+GxZCit
	 RVeJHigF7dutfB0f5iIAGF9u5gfXAQcHJdR1iXP1hfSU3IBV95jcmN9H01Uq6VPHMhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
	b=fdG8rjK/CSGoqsA5tk0CkHWgS6ToY6wk247z2IR13GD178Qrt2flT/bo9gm6RLsdyTbC
	 Et/rHQLlh28tptEulTdKiz4EoOU/Mqt9UjQZ8/htuQagfVmHHLk7W+TEEFwv0D2cslvWJ
	 //+xt27yjewqh2k5h6AOUbSl8qRjkhKKDJe+HhzflUXYEHxwW5LgtibFpSPsT86i7t4LR
	 ZHF2Phlp15FnvW7ZYUWw36j9ypfey93GQmgWgHzAR0DAZMgjR8fb9DUFuXNfgzVWkq+AJ
	 n8YtGZD4WGrc5TJDZyhTwqQtqdN7WDEVn8Fs2jOiCkSDRaZ6mMWKE7ReudApWfr4uog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M9z5M1B;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340AB606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M9z5M1B
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b090e41eso381708a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800093; x=1797404893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=0M9z5M1BV43VBwPVUFGtuAj/Bez0007tAQZKtJpR1OJFVIPHvX/55tCw0ZBL5G79mR
         3ijMGSlpgzOhaAGe0MPrhxUkTIdPZig1sB7VA0nNZZd1hyqoLDVwDEPeYl7Trg7Aqugh
         PAb39OE9txf555nLoT6osTmD++r2gNx11AX1pAuRZtphDzFFH4ctW1YP9+JKAnBOvfa9
         VTgGx2Nv0CHHGrr9HKhZVSjAZEDQoTLliBe7z6dqLVxqOMg0jgDGx6XR9ZXeJgJ6wr8n
         Ur6Zo/Ypdup3vuQQFM2ALY10WNO/m99+bOrMufhfNzUgPEA1xxKOSymNVPPZLHfpIrNY
         N2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800093; x=1797404893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=AWvXcKohORPEjh1Zmj9F4USFHF4es/eHT1mqrKT0DKmdO4bKpCO6kSDxaIzedxoZBt
         +6v+OXOtX258ja+OOjXNllodM9tmdv6/8tiQIqdLGggSRjLc/4zKkZWJze4xfp57oNJc
         7KlYMtZgfh9l65bveW89/kusWKHk5r4VdwD7S+jGQXBL+Kfdy2sER1gz6wQur5R1/pJs
         LHpQxXy1aTYd/VsO7NpK6q3ugoQA6B0xIICbnC5YyS5xHub9EvJ75/zO7fHUYkMkZQfS
         xHRzhM1NrjE0+8ZvJ1CIqCmlAMGfBtYQUaj/IoUGhMf3JPnVnwfdQEQtP1hrnv1X3sU6
         n1ew==
X-Forwarded-Encrypted: i=1; AL+hErERprXD6M3pDQQV4Ft7R9ZnLo/EQ2MgDAWCTtXslZBRZ9eJXaPjn63uyX69CwKcSNdhe/K9VWziSeXVpms=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YsxSaLpyXzMUlLMvmbPjF35uJg+aDJgBii75OEMoOQgurROSh
	10xjKcd9NlYFWpzdyuXoHIdDBuZx4oAwXjIIXKBLBAkfo908i8H1Br3Z
X-Gm-Gg: AZFdTZfUhnPCRpJthcfsk4tO6l3TcnTGsAEJCC6LX9H5yHltFCnd/M/ISrC31/KyjZM
	o4nT3RsKDCeYWt/pPMBcYGPuF13IAs7ETMfNn3KvKluEXJNKtoKNcLujDEjeGBVm4BK66MHRZ5q
	jtb6b0JGbpkzzUiKS0hpcdmWmjUIjblOuH5cfo/WYE3pzbFARfsbm8zywK2uREeBrG9UaD7fWig
	BY57jCDi9fsWbfSUgZBOCfUmw7TJuszCs39OsFZ6RsrJJl7L3jM2Q+K1EyfPenKA5z/jb8H1lN/
	c/JKEb+w6cqtksB1Y88UHPFeoA//bKEgMJXJszOQcTCdmYfDqTIjNBjWOwD7GSBNUgzjucT6mfo
	59dC0akU55D3Qa8wsDQ/5LCdkHhqH5RW4Q3cmmlFpsjMTFDjumJC3ocBuDpbSrrCWwSAZGXs+1U
	VnE+LAP84bT/54AZKHYxhSSaFYULrJZjGQBb63tgdgJ3KM0nPhKDVlSTOMQ+Qsk3XuqUlysCGoW
	MFL8e8mX84IKnqbmNbR5CW5AH+Wsqlm6wp+OxU7JsH5umYo1j3zZweIUkBinWU74Pnty+Yjq5M4
	8vpS9wiwJ+1UBMRSld8eQCmXo+LrmwFBc0yrGxIZv8VHL+EivTtqlHyD/ylil+rJBdh7FJ01EeK
	Us+X0q47gWSS3yXysU8qp1CaRtHGPJ6rrPcMHpNCTnAL/ebKa051n90qMKqfQhjY0HZOjRL11z6
	pgy+OATHOT2q2gBVJedOFkUsPlO+EgXeBREyQ+e9iXn2KqT4tofSv7xgGJxVztLnE3zypeBVX1/
	3Z+
X-Received: by 2002:a05:6830:3102:b0:862:c089:d895 with SMTP id 46e09a7af769-8643bf1ce5amr1371145a34.0.1796800092932;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:03 -0700
Subject: [PATCH v5 1/2] mtdchar: bound OOB reads to the data in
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-1-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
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
index cbc7114686b9..ad8d5cdb79e7 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -770,6 +770,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

