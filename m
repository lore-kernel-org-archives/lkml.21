Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551155;
	b=ofSAr2/L+SUngaiVnngo/ofSvJ/dwLN2kiBVD6pR5FKUQierxJudm0jI1k68+Kka4/pF
	 RleGc8FyFawML5NIItrkyhBW4Td0pfWGowWQ18aS2V2/zBnYXVEArqxENSj0mad0mKQ0v
	 vPr2oVKT3PeCos90cAovlmtMx7DcYTobMsOTm0p7OfjbOD7eQDZiLZhQv7wOsvnWSwmMv
	 2F4jNTsn5XsTo96M33y+gkusE8NUXbgcyifXokKdO0pWMWO1och5l3mlQ3eT5r5yiOo0U
	 3YLfhGi0anaG87ne9QHZfbPw3+wQ4kocNaUbDzbRmkFE8DbnU48FqDP7Wt2zn0cb/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JnPUPRhJ5TkT9AJsU2NlZph27fQfe91CWGc58p2WYtI=;
	b=TGtmT/3sZcj/uOysjsq//A57/jmlsIXFq4c3naJ7XM7icE1ZT1TS9ZAISppcoK84gKrB
	 FoyR3L+OgDwrI0SRvI2S4AOzC/IBWdFeWKmyBGkaEbjgolXSKfWuOWm1jCPrp9kNYtdFj
	 EJ+OckxI+ypht7lIHZjCEmOxvNXCR2Y5IPRgXvfL+lkvriBQGmGYImG6YW+eSYxR5JBqb
	 j5psy5dxVA9QRQQI6mfmPSZJPahUjtAnGIVZ/Iz6OcNosBO8Wz9Nv3jNYC4iEhCzbQMkH
	 apceeLuJYkx4+ElUsgPLJWKIrMKjCANtLBmgcdrlux5kh0duEiE1y2PMJ4/McHq0LOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qJEhOU1/";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C97D606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C97D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJEhOU1/
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3644009a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551152; x=1797155952; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnPUPRhJ5TkT9AJsU2NlZph27fQfe91CWGc58p2WYtI=;
        b=qJEhOU1/dds8R3aj+IYhFFo8E+k33yftfTtmSJzbXsSLKtXvZtFCDQ+A6dvjNDLLbi
         3DtaaCiNXJuJn60lS0oQoxSCaya4NRN1OQR1BaQstcuvqDOxmglVt+EirUXN+2blfIxB
         KXDWcodZl9UBI+/AtpbnReni2EWC7YxYgTSBWGePuSX0pNzz6bwRUh3M0po97wD1Ak1h
         13ClbVEYjcGfXNeU2yxCoe9mhLTsHnLVdx4pxWvvHwTekpa1eJRb1YkMMQBeo/i4DlUI
         5m368MVuDomlDKK51UD2XZmAUmtM1oSkLA/5fUYbpI5ERpwDmjXaG+BpTXwL6CIuCNLV
         nDZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551152; x=1797155952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JnPUPRhJ5TkT9AJsU2NlZph27fQfe91CWGc58p2WYtI=;
        b=1TjIXtIm9frWrO5Faqj5GwpOMC/77zAjUmR5g6oxmUBmteW3bak/4IiuZAzuBa7Zkh
         vHE+HQj5fjEpIMegq7h57LKFqd3G41P+EK+Brs+H68bceJGyxjq7vON4BoqlOOWZCrXe
         Zp/jyVVeWpBUzg269JCpPdHGb5kBPIqw4HYp7lDLpfuGcjB//JWOcELPq2KHLtp9thhN
         8sUxtriF005cAGzCKN6kWocarSSgT5MdhubVwOv6KAxK4w4ZWR8NMdr+rSLloLigDUgU
         /8zs5T3Zgi+4R4RtpJtC+PH2KhHpgo7rU8ZkH1ugWBNL/xm0gbqyq3brOkZbZARtjHFq
         dQ/g==
X-Forwarded-Encrypted: i=1; AL+hErGhpP8w/PkCBLhJDCRDvzzcbRoa5L4LZ+m5j4tSlhhEr8prIqPWdyOV77GuiiO4rAqjRKJHAN4i3vcKFTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MOKOsFuecudtLQlOKZw9bGZhhh5uVwRI+ORU8evx7VZX00juz
	dM0H+9arojNM/UaJRLbyNvAQTX7cMxjUD1CJZyJspwX9q8/RTZStn24a
X-Gm-Gg: AZFdTZdGfY7c0MaQmyoULM0COUrzGgm69lVUf8e0D91dvbzxDyPKGSIEqfJFZ2Fycku
	9/9JSJlQG42iHooXqF5jXQWXfOuHzF1LsA646ghlPQIgbXEelIsoxnYWG3A6UlcLIBvwwVePVtc
	Topios1VEZmZao5LCCdE+Z04i1GpUiro2sEXrwFp3T5XNzyXOv9iY4FrenA5X9xnf5Zee7NfyZD
	Emm8z/YkVCm+ptjfmwTcMPcojFKqLx/EDMTOBCl2G9cICXY79F0lKA67T/7vNCUINM+dpmgolXG
	hNE8JHRWfW7tLgsbWAAgt5LCjbz/1ejJwkdxvdf9/ZwvZ3Xpx9ABJtJUMrumJ8d/KpEUPahnkPq
	29hshSi0dccxeV+eJBbDakMtYxlHucA7ISGG0O+tHRy3RWs44B5PaccaU6kxExMdE5YiLVNfNF0
	qRX9NEcUZN07xZy1nlGdXycYMeztM6p6BOIiKoTR5n4x9dIsIrknx8JEBhhpOBFfD3Jy7EqDOSR
	onH1x49yxcFZMMXnJlFxFvVSLC4h0Nwyi26IltFs5JxfrRnz7yvT6Gssuhu07fEtBroP3vxLgQl
	6go+yBpfjWgSRJokNSdiUIHeQ4ElLEpnfnSCz7hIxEfychBGLZsL6yZbp3LFJyV+cI54ZTuZTJr
	VwVthAVRNdLY6RK2412yL5ga4s8qcSxMYHBW1pcJV7Gz96k5+AFFJ1TK9AfjNTZnJchc5TXsjhi
	PTOKVAQYShQK28juY6yi95CepFqSMOenFDHgnGDUgq/STPmXwdfQuzEKA=
X-Received: by 2002:a05:6830:6416:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-863f89e3d4bmr7667125a34.28.1796551152591;
        Sun, 06 Dec 2026 01:59:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:46 -0700
Subject: [PATCH v4 1/9] mtdchar: calculate OOB capacity from the backing
 page column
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the spare capacity of a MEMWRITE data chunk exceeds U32_MAX, the
32-bit multiplication in adjust_oob_length() wraps before the result
is compared with the requested OOB length. This can shorten the OOB
write even when all the requested spare bytes fit alongside the data.

Count the pages touched by the chunk from its starting column on the
backing device, and multiply by the per-page OOB capacity in u64. Use
the offsets of parent partitions to find that column. SLC emulation
instead addresses logical pages from the start of its partition.

A later patch uses this calculation for MEMREAD on read-only partitions
that start partway through a backing page.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 9 ++++-----
 drivers/mtd/mtdcore.h | 9 +++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..d385dd67f98d 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -576,18 +576,17 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
-	uint32_t start_page, end_page;
+	u64 pages;
 	u32 oob_per_page;
 
 	if (ops->len == 0 || ops->ooblen == 0)
 		return;
 
-	start_page = mtd_div_by_ws(start, mtd);
-	end_page = mtd_div_by_ws(start + ops->len - 1, mtd);
+	pages = mtd_div_by_ws(mtd_oob_page_offset(mtd, start) + (u64)ops->len - 1,
+			      mtd) + 1;
 	oob_per_page = mtd_oobavail(mtd, ops);
 
-	ops->ooblen = min_t(size_t, ops->ooblen,
-			    (end_page - start_page + 1) * oob_per_page);
+	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
 static noinline_for_stack int
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index b014861a06a6..3e65f85ec39a 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -14,6 +14,15 @@ int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
 
+static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
+{
+	/* SLC emulation walks write units relative to the partition. */
+	if (!(mtd->flags & MTD_SLC_ON_MLC_EMULATION))
+		addr = mtd_get_master_ofs(mtd, addr);
+
+	return mtd_mod_by_ws(addr, mtd);
+}
+
 struct mtd_partitions;
 
 int parse_mtd_partitions(struct mtd_info *master, const char * const *types,

-- 
2.53.0

