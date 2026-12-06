Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551157;
	b=IrCgOJrK1xbGI2te3bKnO6VgVem1JJg3ZGxO+DB1LnNfONv2Cv8dGyRggBSD7ZMClEEv
	 rqvf5AqFxp6hH/RSYw9O3eQ6O3Czwu6apkClOrdhTH7o3i4qUMxWMhHBB9NI4/CB8Fqnj
	 gep9ost2bFUaiIbOHt/y2TcW34hsM2h/gyNiwchysHE9GuImAfKhen/B7Z6qGCJR6gVTw
	 G4Lo4TtDn3jxnC8PIxIgq2XDc6G1cUoA+EY7GXH74F2FGIOO/qwJZhomi+sQRLF3dMGlW
	 MCuZ7BcoXJVlsNP4pc3Io8mpP39pLP1mIrP0YbuQTl8/ynqndg+/0RxCUAmyTTUMw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
	b=ZJaWUYbOmEYbZRXLLGoxUANusUtL0CowVpMe51Rn1YdJzGvB9M4atZGHD4eGtLriRtDh
	 LAbnO2IO4DRAuwI5xc8CLoU6LGqcF3Kw6zf5IUuCyEjb+5wibOSvRG5EnIincb8xI47H8
	 xJrLSf0OpIcqFJEfvnyaX5lEYNBxdEo1rH4eH71Vr6Uw+w3MckBWXJy0HUOmvIILI47Cy
	 EdhBCBXygRH7PaUf7wVTBmWnYZvF6ghK0edpu41mVIC3oKz08ovO71cUY3Dijph8yFX3G
	 /YMoBocNFI++ezbEf6JUdnOrS5GEZBwHYOtTRnG62WyfssicqYUr4WTt2M/CEQ2Jymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjSdwb8B;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12310606A691
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12310606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjSdwb8B
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6b1afdf5196so1037772eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551155; x=1797155955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=KjSdwb8BdNN+Oknpb225VbbjVfgaLMfNCGCQrCA6/E//IQyrSBgHmI9mVLp01VMIX8
         vrnFemXVEFhQKrp5b2/f4Sa64sH2g6/EnxpwHWb6fqoC9dbW08CwTurcw/ljSyu2cce7
         Ai0o/wkXm3L/v8Ly6Bnf1YBksRKtAWkifu/lgxWPTYJ0LZaz5aD7g0Ow0ecqTvRrtjmf
         RU9k7bcUrp1ZjNgmksCdpSjIH1B2OpKqWnf9nJQEbRi6mo/FlFknkwQq6vG3oXIwGB5C
         /fxU3I4B7lcoh1bcmTounJkcyFGw9m0KlIqd1OdK2REcQOobKd85/51ZaToWx1P0bKyN
         iB7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551155; x=1797155955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=cuuOO5HGs8DprYaZCxu5kAku19/0Wdn8V6jruPFU1H0hHeYjq7qQ4IZMVQL1/791Bb
         zNK3+UZCdPUf+EHg/BE7Zzre0qWL6+Z4uAgYmCZLU7P6KGEazKwIf9mLFdx0ozBfWgJ1
         TDybhvIsbCdL7/KHnnCsOt6G4F9vbw9h0zqna04BVzxQINbC6RFEQIe4cCu5HKzrUXPa
         KdkHUo7IeKXFBkcgbqM5mNBSkZUfZSPDd2bzgVqZilI+fzF9DXrn5RyDbA76SD1zDEj8
         k1Uk2HTQ80/68gqWoSo5afRRFTkEkoO1uNA9HYU3vRWYSMks7aFsB/r8ggXGTyK7EC4C
         pB0Q==
X-Forwarded-Encrypted: i=1; AL+hErFwZu+8XxSUKx77M+hkW2sIoI2dffMtNNgAWjlyueP0LgyTUR6IpgyKddSONYJ+y/Y6uoST3ObTMV17PV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eFLkyCU/K2ONvfIQcUvBpu2z1/YAbNgguCjJeL8tYnj6h96Wt
	UHqF6fyEpTr66DWJ916YtYSmOxiNWDKjOFuMzEN40sDl/2JQ+0UVPG9e
X-Gm-Gg: AZFdTZfqXPrydxdYIc3sQtNsnX8bpUdTcfyEX0kXj4qi9w+jPPXcxxPTbLfMLW4CRna
	AMVll282LO5v7iL4sn4xH+A3SUeaA/TbGiGKvWoMfhwjGK3E5P7J2Ijbyn728oEka+QhQUkuvJa
	bWC6SYKAn7/Nmi43fhXwL6vNVf4AJpeStw8jk+gDN3WCcTY/dE8Uq9zoE6iQckon/iG9Sa71MtU
	zZHHyizvBdKyC9xVnGt86/9X+bVHtgeSrdKFm9ARAAmQmA1ButKlM7IHFaNuJ7AJ5E+5lYkjMlJ
	t486zg8HKnwW9YQPLz3IKD22uWV5JlS9MW/KNdNsK6Oqo168vnpgJv0L/qjwuVlCUPHI+NXlnNk
	Dm+EEl08M5byN8/eRD1KdFgmETWLY47xqTfQTBExAoRbIwZZsmgLd9sPxRAsY+wosBz37/bmzwV
	VwfNfbmfaw5622tTjR8AyIdNn8vmUKpX6QkMPXLcrgpFhM4+Qm1ISo6k/yz9VBsc9nXCcLPmqye
	hes9Mr79QPTHpcU53XljzhSBnuVHniuyygqbVuFtaVXqigwM4wIkQZNoQatq7NSEOvd2ly45Xim
	FbAK9/Qpxfv8eRFHcKfzqVgHOqlbjqcxBsHfMOMi9+o/ZdAH8MCEaXkCW8JuvuQVzjNxgJACveJ
	8Ix4oEA/BhkCyGglJFXdlgQRzD9Sj0c8ibUNQAb22M/9KCfCttJK7UG8adgO6teIOIoO6RNzqgj
	B1krrcwRjrEqr7g5Mv3a73SpXpmZ6Exb/z3xgqTKcYvUMJaalpcM0AmrU=
X-Received: by 2002:a05:6820:a74b:20b0:703:27e0:354 with SMTP id 006d021491bc7-71bf21c4cbamr3938722eaf.66.1796551155018;
        Sun, 06 Dec 2026 01:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:48 -0700
Subject: [PATCH v4 3/9] mtd: concat: keep both streams of an OOB read
 within each member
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-3-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A read spanning two members can fail on the first device because it
receives OOB bytes meant for the second. Finishing the main data can
also end the read early, even when spare bytes remain in the same
member: raw NAND and OneNAND stop a combined read on its last data
page.

Limit combined reads to the pages covered by their data and read any
remaining spare areas from the following pages. Only the first page
uses the caller's OOB offset. Preserve the counts on a short member
read instead of skipping to the next member, and accumulate each
member's ECC statistics before the next call resets them.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 110 +++++++++++++++++++++++++++---------------------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 51690d5a30ff..4dec8cc067cc 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -20,6 +20,8 @@
 
 #include <asm/div64.h>
 
+#include "mtdcore.h"
+
 /*
  * how to calculate the size required for the above structure,
  * including the pointer array subdev points to:
@@ -260,61 +262,75 @@ static struct mtd_info *concat_oob_device(struct mtd_info *mtd, u64 *start)
 	return NULL;
 }
 
-static int
-concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
+static int concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
-	struct mtd_concat *concat = CONCAT(mtd);
-	struct mtd_oob_ops devops = *ops;
-	int i, err, ret = 0;
+	struct mtd_oob_ops part = *ops;
+	int ret = 0;
 
 	ops->retlen = ops->oobretlen = 0;
-
-	for (i = 0; i < concat->num_subdev; i++) {
-		struct mtd_info *subdev = concat->subdev[i];
-
-		if (from >= subdev->size) {
-			from -= subdev->size;
-			continue;
-		}
-
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
-
-		err = mtd_read_oob(subdev, from, &devops);
-		ops->retlen += devops.retlen;
-		ops->oobretlen += devops.oobretlen;
-
-		/* Save information about bitflips! */
-		if (unlikely(err)) {
-			if (mtd_is_eccerr(err)) {
-				mtd->ecc_stats.failed++;
-				ret = err;
-			} else if (mtd_is_bitflip(err)) {
-				mtd->ecc_stats.corrected++;
-				/* Do not overwrite -EBADMSG !! */
-				if (!ret)
-					ret = err;
-			} else
-				return err;
+	while (ops->retlen < ops->len || ops->oobretlen < ops->ooblen) {
+		struct mtd_req_stats stats = {};
+		struct mtd_oob_span span;
+		struct mtd_info *subdev;
+		u64 pos = from;
+		int err;
+
+		subdev = concat_oob_device(mtd, &pos);
+		if (!subdev)
+			return -EINVAL;
+		span = mtd_oob_span(subdev, pos);
+		if (!span.len)
+			return -EINVAL;
+		part.ooblen = ops->ooblen - ops->oobretlen;
+		part.len = ops->len - ops->retlen;
+		if (part.ooblen && part.ooboffs) {
+			/* Only the first page starts partway into its spare area. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start);
+
+			span.len = min_t(u64, span.len, span.mtd->writesize - col);
+		} else if (part.ooblen && part.len && part.len < span.len) {
+			/* A data-driven reader stops at the last data page. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start + part.len);
+
+			span.len = min_t(u64, span.len, (u64)part.len +
+					 (col ? span.mtd->writesize - col : 0));
 		}
-
-		if (devops.datbuf) {
-			devops.len = ops->len - ops->retlen;
-			if (!devops.len)
-				return ret;
-			devops.datbuf += devops.retlen;
+		part.len = min_t(u64, part.len, span.len);
+		part.ooblen = mtd_oob_span_len(&span, &part);
+		if (!part.len && !part.ooblen)
+			return -EINVAL;
+		part.datbuf = part.len ? ops->datbuf + ops->retlen : NULL;
+		part.oobbuf = part.ooblen ? ops->oobbuf + ops->oobretlen : NULL;
+		part.stats = ops->stats ? &stats : NULL;
+
+		err = mtd_read_oob(subdev, pos, &part);
+		ops->retlen += part.retlen;
+		ops->oobretlen += part.oobretlen;
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
 		}
-		if (devops.oobbuf) {
-			devops.ooblen = ops->ooblen - ops->oobretlen;
-			if (!devops.ooblen)
-				return ret;
-			devops.oobbuf += ops->oobretlen;
+		if (mtd_is_eccerr(err)) {
+			mtd->ecc_stats.failed++;
+			ret = err;
+		} else if (mtd_is_bitflip(err)) {
+			mtd->ecc_stats.corrected++;
+			if (!ret)
+				ret = err;
+		} else if (err) {
+			return err;
 		}
 
-		from = 0;
+		/* A short member read did not reach the following member. */
+		if (part.retlen != part.len || part.oobretlen != part.ooblen)
+			break;
+		from += span.len;
+		part.ooboffs = 0;
 	}
-	return -EINVAL;
+
+	return ret;
 }
 
 static int

-- 
2.53.0

