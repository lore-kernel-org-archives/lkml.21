Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425328;
	b=S73TpiyFiFE7BlStsrCoVMwgdIIErxT2Wb6RD5tG28hSuN0TLCipE9OSWW71HPdz6zUS
	 ZQ74vmpohR7oIXTqsQNXqC4JriSRtzsj6pycNI13dTH1iuNhfXhazvaQy3xfOX2kYcX5D
	 MCAeHXVhH0GmNDc/9Qkxv2f3fu5+eOr8h2UaaNewQ7pDVcU2gXkD3B9Kiattr5N4PcW1F
	 a9QlabHLNgGc/an/uBcZk7nLvYxLQRL+DF4lTz6t/tUG6FsFg9t9KBzGF0bcjpCRWU74p
	 nkFTXQHWRhnFdSifsaJc7Ag6QpXNmtQExmdJa1s4OX1IFuKo6vi8RdOVpkoSr1lnkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RaXylWZbrycwKfPGoUxBWVdsDyK6S8TzuTewVZtXNuM=;
	b=Nwy3ApVhNyQFvlGmcR2adsClgx1N/+E+bgDS8p+fmJcXvyrFK/XclyOuB122073vY3AO
	 299N0jbKyw4uhZeuI/kp5U0luf3ZfzE56Qr8VrKLmAza+2TBGJDisA97dNBkGHBDFtleM
	 u8gs5vfLN+TeWy0eXKeMdatrRBx1vGSQHwHExM4j1E88MUVXoqif4Nzgm/BOiytT/k1xs
	 8KTKGjuJx57JCKZwNKjfTno8zdwiPgEZNAIqB3kPBkl+a+MBOdssT56C5qVG7uHRCO9H0
	 9i+XqoeAfxxpSUztODKcY/zZxVNQDEtPZukl7KAyhyE/pdG/y5dYgJ3MSnHbX0eWSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yS4VU4X2;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60255606A6A5
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60255606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yS4VU4X2
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ac798b8bbso776524eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425327; x=1797030127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaXylWZbrycwKfPGoUxBWVdsDyK6S8TzuTewVZtXNuM=;
        b=yS4VU4X2yajt/XJ3/qKoRwDA7ZM9sYduzKd7OTAV89LOqaI/NzWT5XQW29BdRgQGs9
         SAYvORdhGzjMkf0h8dg9izBHwTnFiZNHyYUqUSLqGA73MhHcxI4bMJnmAPcqdXLhWJzT
         5OMkKfbJ15UH7qcF2aowMN0WX92jDrfwm01AtXy0RwYM6gdG0lvg7Bm+ccXU6zeFb1nz
         DUjxt2EdIyX95wL6Wc3td0ihzdh+aEB9SuMrsRRzryScgblpJJuzKNoLK/mxVzAhRLyH
         dfDfbxfR7QJwy2evBUhIoLFQVBgUS24qVQEdLlutw/EsLG4XkDf3aSugZWZ5JbXRdTpZ
         OlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425327; x=1797030127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaXylWZbrycwKfPGoUxBWVdsDyK6S8TzuTewVZtXNuM=;
        b=lJKmdFDcVvxa0mbspT0Gm2VzK9pmKoVOwYrvfk7lpnBWk6OEPifQ1aOJPtestgCan+
         zWpBzH5kpzkoxnmlA3/6KzosiBueaZkQAXPNCb/LUSaiNYxE3UmlSi4hkrhDt0WBpvCT
         uFG5c5JyTGQUPCy4EPZvMomJFf7LU/ZML0fwIjLwSw6flapvyGEsaRD6mEL50B6/GAhH
         YIMkaOxn69Tfw5FE9gTO7dCzDuVCz42z3W5g3myByOaukN7pkmMCiPdQc8EpWfs2aMCv
         TzDhDNyoBnN6eK/EIoRTSv17FC3dewqcvgADwaU54BXMTMYjfFUT0A0wC2TUuTH9bR6Z
         blCQ==
X-Forwarded-Encrypted: i=1; AL+hErF77Oc5snhEVPUO0Jab01CD/1tTBBuVdWH1ELbiTrlgNy3LXWheuSSsfqGd9zXi2X4HJLCYEQunaonb5YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IqWoJtUl8aTbqgTEdtxnR7MXMwvmisAJ9nNgXCsh/psovS7qo
	f1Vx/I2PBt3tOuCZf6goNVFjZo11VQVU5vgfTZCvdrO0HxVurQKXAsFz4Pu+/2x66bc=
X-Gm-Gg: AZFdTZe7JqJYxckdRT3sDvD2H5YwFRM24TmnfrbhxwsE550VcBZUC7zNgSkPQ2lvMkA
	3+5ok7r2Y+AhtV/G44IicgMJrL+jpjthmPgNKBbEU7dwjO+3Gh4owraAMHAulIYZ2i9VE4hmwRm
	q3SbKt/s4ihIqDthAH/c7nlKu9EjkF87OwKqFi9LjGI3iKaJpuzqHshsU4ntljMtgjfennblaO5
	KtU18bS2sAcNWBikG7YIKX0cIqDS65pOZRpay1COG4AWBfa1qO/51mP8d0l5XbAfl2rhrxdb+kt
	rawbEOnSPZyUdmkQE3imV0SzsGyFTxZ2JPj7UvemcyymCkBOgWdrwQDnRj5MLxG0yLqy4uHX5Fz
	Vg05yF4EEnCcA4v5c5fGXjONHzJzVJ61rSERv3y8uRWS9bD7gaEeNUPFuoXyZ+6jlnATwNq6o4K
	cRBDPU4+q5hEAU4pgC4VHw9jPNUtnaLoYlEkc7XlENVBMvEqJpZ8433gFG0kqJjb6mekBLLQLJt
	W7KhqfUCWQdd79JVY6J3W+xz3ia+QVjMyUoj1VdR7/kuK+A9GE55v6C0uYZK/1ShjWuj47NukXb
	IY7RDY91iBhYUkTnZ6qbYNmxPorf07kzXivqCvpt81oP2UgHYX2lWZXQuauHVkbQoiWQss0Jiy3
	94sGP5evjr7JbEQgZf0pclKJ92nrSPaCpcOPeg13nUF6rBMNuWoO2PCViqnv1+2KPNJYebGjT7v
	4/dHXBrZfgBABb34cShEjvfTXUBgULf16voKRtGzNkvXumqzdf0PvIBA==
X-Received: by 2002:a05:6820:162a:b0:6e7:9606:6c07 with SMTP id 006d021491bc7-71bf21bdd10mr3007075eaf.74.1796425327300;
        Fri, 04 Dec 2026 15:02:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:01:58 -0700
Subject: [PATCH v3 1/4] mtdchar: calculate OOB capacity from the starting
 column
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-1-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

adjust_oob_length() needs the number of pages covered by an operation,
not their absolute indices. Calculate that count from the initial page
column and the data length instead of subtracting absolute page numbers.

Use a u64 product for the resulting OOB capacity before limiting the
requested OOB length. This keeps the calculation independent of the
absolute flash offset and avoids narrowing the capacity before the
comparison.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..87ff071afc97 100644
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
+	pages = mtd_div_by_ws(mtd_mod_by_ws(start, mtd) + (u64)ops->len - 1,
+			      mtd) + 1;
 	oob_per_page = mtd_oobavail(mtd, ops);
 
-	ops->ooblen = min_t(size_t, ops->ooblen,
-			    (end_page - start_page + 1) * oob_per_page);
+	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
 static noinline_for_stack int

-- 
2.53.0

