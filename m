Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862554;
	b=dZfu6PBPGhFDghVBWNP4r3NxPeMZrTbVgC0hEgGf8hm76Aa2nXfdAWYHeGnK5U/IcZId
	 9urhKEhUSJkZLyJtZCdC8iRjnDrOD6TiZ3xUB5z0/loRs68XRwuKnId9mbO9OJRjcF8Ke
	 pt6RPN8nSTn/+5pkdGUVhLzcL8RALx0QsNJVAN+wiq7xu1WMKvuPyqtWnVTmUQ1kKtlfW
	 Ds4DGxJOVma+DFCNiVbszrBDEMb7E48FN/VR2oL5XAMTQH10F80LXo7uV7Nli40lU413o
	 iVVTX6Ta1FBpZYn0oMVufnTSE3K9/OprCu42tcJslmUVNklEu3aZnq/GXLAyKWEvE6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
	b=FCch0zw/pS1KLXVTGeoh97y977gwQ3bexJactmgsmW3E46mr93zmyYWSebct/gMPk+54
	 FRqkKECU280TW2D/9t9Ucr0xvqDYZRGTrvULhPiGnfx2rjCiNFjUVkaWTZ2M2TjfhrfXa
	 YIyWX3CvpC2Iq0wMVRNkV7vSW47kQwfPxvvDqolX7nJ4i1juAlsrMF6pI95zAewa+vOZp
	 Y+t2URcxzAH2dxq7wqB1RsFD5LaqxFF+QM/itFs7EnfGd7XrITDpXSfq/thnKoIOM09Lu
	 2jrBZ9XFMrpJj37636NYaQEZiFBnSwBosddqkauANnCGczqct/Xn5tn3rD3s+/p/TZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTu0KEAd;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917DC606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTu0KEAd
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4f5baa543baso764514fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862552; x=1797467352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=UTu0KEAdhu4VhgIKLtr5/woAxnu2GEVzW8ibhEShp2Z6rbfSYIr+WrmN9R9DzS/AKo
         5Bmkk/1T9K//+GY8Id24jho1anOyKmEeHyAVIT6J9E3bF6dBM31nXQX7aPU4ICtscYWQ
         Mk3nTIVLZiAfUeYdV/GHI6isScXxBxkKT0/emzYIBa5LC/2MnlX7ScYDCZq6Gk0E5MyD
         PIgpjKOJbxjaDBT7PBiZatPTR2oyHZ3YjXE/ZuKxdxiQkyYqb1j6G/58NZpKN9vgw1BK
         xmTQvGK4JBRetElZWSRjuzWY+0GJMpgdYwOQnL9cKAc2YnQG0XUYs4SaVxdVcTmmcDza
         gH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862552; x=1797467352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=xXHQc6swILUo+DsleUNmyYkD8yJDeZVLl+hvULSqQBfVIYqAzR0wzisG1OJTiAlW+2
         oC2Xvtu1gXSriUuYQQ9J7alBHJM+HBWKX7fCAFpCOwmu2/mlbzJYadJo8JAF0Ki5cUbl
         7iaD4k5s4DwfsrGoUFBscTpgwGYI6N58PsFT4WznKxQXkMKd+DkAm0f+SPlvEa1kUUGq
         iF2ap9a9XJ9h7qyRtWjD0G37Ky5aj3pJpls5wUBJEYsRNPuY9fqmEZTJuwGJvhho8b1u
         qcOhxBWGU0GQNHFzWUXmQXdlHwn/gClM+3PS9WrVAYXfTIHmMRPVi98sy+fbvCHEZCTL
         8grw==
X-Forwarded-Encrypted: i=1; AL+hErGJWCBqJMjJr2ZPid9Bp87bTMIZ8y0yT2062+G1oA52s8eqt00cbPCFBpMSCHSJEeexoiaIKY8Kyf6WEKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eDYXwH0hYKEFDkS4sCc2IxShm6EXX5zIe5qd2EeNuuEaNgxRI
	mRh0Y3PoOBRBcCAGxTTXxEIGddin9ugxGARTfnnHLcUgbP7Y3BtgztfA
X-Gm-Gg: AZFdTZfDAUf75oXBGhQ+sySTVbfh44/zUhnnIRm3cPYVFHFjA6x6AdFisiToD8ccxbQ
	q66tS+pZmph3fN+i9ZEOTo/aPaEgU2Vk6hVj7xHKGSANc7NXUT9rRLfo539VJBYPSO5MxhX87Ww
	cQU1rQ/7Y/ACDHNiwsA2fA+UhHfMOEEO0vfMZuuBwS+vNs6xfsPIFmsKnPNueObQ6V5/s7dkMlS
	Fg0fbDSxftLeYT4we71xkNQuupabsRsUKqcaXmww9oPfKLrLaZb9SK3J2Cb2nCCzC/DLd2zclSz
	DGMkMoknn3wyovMSQtwBFAgjI5prBgMhpoVUdjcbMY2p8T8yeGRrcvzHqXBqx/DwQJtbZ+RxAqO
	gKlzjwgmd3/Cxu4/S8kSifQ2h/LmOGQwW5ZeMbYU/7aV6cImh4VpKvUJRKpKH8QPgvwEx0e7UeD
	n3wI62Q51Ezh3VIE78kmrp2aZ5UAwCDDmg4dJbrrUO30sVPZcHADCTCOc6EmtIVs9YtJro8766z
	Hqv2TKcT8SrnuWp+O4GXetE/v/uEUuf9FvoX78uQURZ5U9bEPXN6sJhrCNRC7oC7P4j/1tT4Vxm
	BYFVXc5cWVkt4F9ICZWZMQHlzSssLMGesON/RGhBTtZqo4Loy7kn8l/mKaygSz5CNsE6dxvgUqp
	Oa/xvsw6GbLKbI35BRubuPvE9xD35W9qLTvp2/N1BudQnv2XrUl5VkC7JhR0IaUSRk4uVPpwvxa
	/FGF5RrZ5f2bM1LbrG0HfBH0Nt44RzWHlHcIRhfdlqJOfZwpuspT34F5U=
X-Received: by 2002:a05:6870:812a:b0:46a:dfdc:c77a with SMTP id 586e51a60fabf-4f510c6cf4emr3679795fac.10.1796862552459;
        Wed, 09 Dec 2026 16:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:04 -0700
Subject: [PATCH v7 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A read or write whose spare bytes continue into the next member of a
concatenated device fails with -EINVAL, even though the request fits
the concatenated device. concat_read_oob() and concat_write_oob() pass
all remaining spare bytes to the member holding the start of the
request, and mtd_check_oob_ops() rejects them because they do not fit
in that member's own spare areas. For example, with two NAND partitions
joined by part-concat-next, an OOB-only MEMREAD of 64 spare areas that
starts 32 pages before the end of the first partition fails.

When the request continues on the next member, because its data does
or because it has no data, limit the member to the spare areas of its
pages from the current offset, so that the remaining bytes continue on
the next member. The member where the data ends still receives all
remaining spare bytes and handles them as it would on its own, because
members do not agree on spare bytes past the data: raw NAND transfers
only the spare areas of the data pages, while SPI-NAND continues on the
following pages. As before, it rejects spare bytes that run past its
last page, and so does a member with no spare area left.

Once spare bytes reach a third member, concat_read_oob() would advance
its buffer by the running total rather than by the previous member's
count, and write that member's spare bytes past the end of the caller's
buffer. Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..d409b3580a48 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,31 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Limit @devops to the part of the request that @subdev holds from @from.
+ * Spare bytes continue on the next member only with the data, or when
+ * there is no data.
+ */
+static void concat_limit_ops(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages;
+	u64 avail;
+
+	/* The data ends here: the member handles all remaining spare bytes */
+	if (devops->datbuf && from + devops->len <= subdev->size)
+		return;
+
+	devops->len = min_t(u64, devops->len, subdev->size - from);
+
+	pages = mtd_div_by_ws(subdev->size, subdev) -
+		mtd_div_by_ws(from, subdev);
+	avail = mul_u32_u32(pages, mtd_oobavail(subdev, devops));
+	/* A member with no spare area left rejects the request itself */
+	if (avail)
+		devops->ooblen = min_t(u64, devops->ooblen, avail);
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -261,9 +286,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
+		concat_limit_ops(subdev, from, &devops);
 
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
@@ -293,7 +316,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -321,9 +344,7 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial write ? */
-		if (to + devops.len > subdev->size)
-			devops.len = subdev->size - to;
+		concat_limit_ops(subdev, to, &devops);
 
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;

-- 
2.53.0

