Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844949;
	b=pt9hj2ziFDoak9Fa3muUJK+uuUjzvwRP15CWy2ELG8t7vN0Er1Tqv8KlZCOGPypoHwBQ
	 DiYDiyp4OnyVoHC0gkUpYrH3lmZBtoAYv3CyLhy+r2zBDGUYxCIXOhoC2/Lh10Ifx/af0
	 /upk422uck27svgdXHZA9eG/03jVYphxGRpOeWsw/WSsQ9Ei1YX5G2AxICTdmkEQ8k8t8
	 L2P5VokE5rwA5ibPoblTGfXx9yHDRNZ30tJz3wOH8VAqAOwvHyANr9x4BX2tHMMsMvz9b
	 UOCBckNTb/AyxF44XHcckF501VXw4xgqxiBmOlWAcxD7w9sz2d8px2OfX2A8dIbt9PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
	b=IdrS//BUYjT97Xv/ULWqZBvnxhJ7dcNjRbjtrp7fN0HahG4NRb5MLRnuc5qh1wHM6pFU
	 uWxqU+kdNf30tZYbRdAmrowc3L3lXYP8q8NIwGWRkLIkAbkjKIec2Z8jyWY8PC2TGq+jq
	 s4APZiVifSJRO2b0twbFwoICulGs6m1YfioMSgK+7t0uZShqadVKSMpnWOBwkBLuTZd6s
	 kgkbOkimSYW4qsbto54pzwy4/J3mXV8WJueX/vJY4QNObyKNzbpycaO5PLblDaFw/24c1
	 smXE1OVJSP7JcbDVopJZvrZVaVStrQHbHk18/mMbj4qxTma1tou1Y/ahIFV/1y/u5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIWSaixn;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7413606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7413606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIWSaixn
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b7b706946so582934eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=WIWSaixn561WUC9ndcKl+NIUgi6q9FyOFxGAgNhUjoUYt92SHVwMpP5GplD/3a8OPJ
         Yg/MQ/S3kCaNE1A8cNZcYdrNvZAto7B3BR5hHPBY9OZcVWfZppYYAOMVpmkLYGLCVJQr
         MQgimbvPt/sG9cv7VQv9WMpD48uwDJj2bsEAYMnvgslDqYs9fjxFEmqXqPsIqYPZNDQz
         g8KiP/8dj0TIwBA8Qu9hapyCjyui3zcRUGCpzcd9bcAhx3ylnyHUXZEs362otKZI5DVI
         MvaWQieizeZNj7pRAlebj+YW/gz97h05GUt5UUYuxmeR6CW19qx6aRQeB77Z4ciHrt6V
         QrsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=WjCyj4DXbhfoodTnU+xMDaZ8OZmQv8pdz3Iw/W/yPmSUZjjoPFdCEl1OUNowjkGCpz
         PZ4EBPY3fUPbB/BJEFp5K/WgLZSqrypt12NowCtRqxZRHkadXF4fSoq9A/o7xL3Mc9i7
         I1Ia/dxjmXeZh8Jlezrt0uoB+ECsxmPs4kWiWJq4Lt/Xy1FNmzgYdhLug0LJwO+gJ2Zq
         F4rXMijINNfnoyD1qZmBh9vrgZ3qm1lyFQtjp+fFVKadLuV8u3zusL3IHKF3dPfVt2DS
         LE5LLQEesGmrWUB3uJMMs9HqqB8f717tCX1FfjWLRdDrGxlaJj/z4jKTsJPX2XNXv/4t
         l82A==
X-Forwarded-Encrypted: i=1; AL+hErH1RnEcwokOPnf3RfMByFvigkd0gIccpy9uuwARMSah89kCWu4dbuzU9DchZKWyMXht5eMSbW78gzF8bs4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TMzFZPkjnvbmutD2g5rQypWjE1bPFfh5luoUciv91CJw5GZEe
	DZqgGu33Sl44HEdBueYQDNrnouFVvuyyMdVHuMjJUfrELd3CMCJdGKJo
X-Gm-Gg: AZFdTZf0Fblxi+p3hcSv6zuKVd9mICIHhTlHxZ71HZ8V60LMjUMOOpMXLX6SMaQEu1e
	1CFvQWOfTp8Sb9SUh6JHgQ6Ypnw7Rt688pJFbenhje/HjgLax3Tk4pKtFG8OTG6ZlnofSQqPwPb
	1tISkZNXGSuM8yw3vF0jFhVEtUmRkqgDSW5G49pEHkrLRRO8bHr31ZqIpQDfwzBuOueyxZQluWt
	ukGogPvspZw6cdpY2QItnQpv8rk6LWxtwDryl+dOJN8tPtR34RmFcfdPXAHEy4YMBHjSY8n9ctI
	56QcH+9JEXegEfPwUxv/dhCatoq9y8sX3Jygc1T4bA1buFGJg0lwKWPK1/c7xG12GwT/WWS+B6E
	PPbi74uBj/hXKJ0CEeBWioTFRLbPKO2TATj4rYcd84aGHAuP2VuSFRWasHfg5zV2w+PapnTa1pZ
	zy1QvlPs4hjDDCil5TuUEo8dZB7x7bbediIsjT4lnI8wJtTifKcoL4Zblf9mbfFLrahIYRm1DoA
	toGbJmP5fCwjRdL35vuaIohn/xkXUL39FRkcE4wqzxqmAstvWhUSMoRut0FNzlY82LKufMOslGP
	jnMCzneHDtQRZUVk3EXUTFoC0olk0XkKARgO0jX29pbtqXXQEpsAHiJ3zU+BeHSTFhnsM4VJALR
	2o6/gcKpXXthjC3hcTFG0HGRodxFULl1ojWAa/D5pWnkY8U8ybBTVLRR8gzwYl7c0NpyYtlsAHK
	0AWu2tFihVxDWjSYkmFPu+1LwnZxbg6AGKzf7+vrx2rxvGfYwgtlIfwg==
X-Received: by 2002:a05:6820:c751:b0:717:da:ba24 with SMTP id 006d021491bc7-71c29b95a63mr2173350eaf.76.1796844947701;
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:37 -0700
Subject: [PATCH v6 1/5] mtd: concat: pass each member only the spare bytes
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-1-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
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

Limit each member to the spare areas of its pages from the current
offset, so that the remaining bytes continue on the next member. Once
they reach a third member, concat_read_oob() would advance its buffer
by the running total rather than by the previous member's count, and
write that member's spare bytes past the end of the caller's buffer.
Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..5f53bebe3629 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,20 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Pass a member only the spare bytes of its own pages from @from. The
+ * rest of the spare bytes continue on the following member.
+ */
+static void concat_limit_oob(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages = mtd_div_by_ws(subdev->size, subdev) -
+		    mtd_div_by_ws(from, subdev);
+
+	devops->ooblen = min_t(size_t, devops->ooblen,
+			       (size_t)pages * mtd_oobavail(subdev, devops));
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -265,6 +279,9 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (from + devops.len > subdev->size)
 			devops.len = subdev->size - from;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, from, &devops);
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
@@ -293,7 +310,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -325,6 +342,9 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (to + devops.len > subdev->size)
 			devops.len = subdev->size - to;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, to, &devops);
+
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;

-- 
2.53.0

