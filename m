Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453625;
	b=Ey2vo6awUrII4u5OvxOe8YAiwMH77ujvFYIDNTtURqKf51I0qh6xlYM9txC1rz5UmKD6
	 KBIaO7YAhqk2cXC3RqI5Oyhs0IJd60gzSQRXfcOQBDYxyVmDdywBkSkMNyJkh5LDp3sOZ
	 TbauOyuIbFOhnXmwJ3iFKRLy46q+pW1tM34lrTz8K+Jc2IY9uKKJzDBPxdihvsV5enosQ
	 hxrLuhx+DwpGeDMNjdira2N4wiEb7BxesOckMvjV5f7McPDua56aL0LusXBJcVF/7OrRO
	 XZTrhROPXh6wZbrLccGtUiCd61CUfv1iXknn8+jSQWG3HYj7ecqpmoWJ06t+EzcZ/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
	b=4XdtP+lzuWUFB4EhuT/G03DfnDrIyqEcZvAZky6C3ruUt/kZeelhO9LFXcKZg7D+QKoD
	 qAtTFHMdaCr1MJwiAlgyCWo1NOg3FThMbUatJruCDzAmFixup8gTLOeOPFVeMZhtPBKui
	 j02NIglxzvdghIrtBJ6Mhb7AhIo3iz7S8uAI8dsy4h+ThTxcbrrYbHzekxBo7zKBSa4GV
	 6tMLGgqBVjt9BX83fN5ZuH62gPiMVTIm8VYUHP4mpsgSzjq8F/dh11uwVDzXayqFPk0fk
	 MyR05hSfqeg3AMf56IvnDNYBGhFGqBTt6SFkvQh3XLXwEo/uC958036C/N9X2OGrsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5j60Z3v;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65E8606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65E8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5j60Z3v
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57309bd40b1so732677b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453624; x=1797058424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=w5j60Z3vFBzDg7pyOZlByUmRLRftiGzyPVRrWi8uJwg2Pt9jxU8n6ZCxP5svhN709R
         9YjLY+PGrw9FSTX5O6miLZQ3yIC0pBKT9yzeCHkUUt+KAT5aRqjGj48i/EdbrS2iJ4zg
         zUt+n408GglKg+a6hvJpQLqZo84BucGHlfF+ddXRoqSYADQVHgY6Z7yajGBwF0XGcy36
         DQ9mq8J+hcTgDKpbBIWRCuF4yAuO7sQgEEVoFnZxtOR/pMs/BkqOXk8GKFd6sZmgM7h6
         pOU4cH5EZfmqe4NeNVB+vdhHrsJFDh7gLiCHJjvQuNGLhbifVjWLoIQ9RbGG66khyrs5
         lYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453624; x=1797058424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=GsY9PNifP4pbnyF+LMgqGu1MdAgGzj0oqmV1pla0d1Yw5dgIsayhzUy3nnLePM99Ef
         vuupjDOdLpv1mRXeL+ZqmDEE4TmqOYJA+4XrORTBub9Fr87RhSNjgk8csD5JwrkImLBK
         gEB5e6P7UIFj7yzLBxe1b03SJOzxBP3zugALP+jY3ojSSvkvq3M+QgB0M5boBXIoDtys
         QAuSw+il9pEh06WJJqIVXI0ELT5M46F+r2wdgV67376hmCyx4LbHoopMChWHaebioMXE
         81l+H7pYbAXQXXXCzDKsR1yeaRxOJdvaCReSowlTolpRV+0H1CGfz9tFk0EoKnyMOJza
         SNLQ==
X-Forwarded-Encrypted: i=1; AL+hErHP/EeVqDoNKTAfra1TpK7CYsii9NryJnDGu9HmC4mk25vAyeGAOXkBFejD3WR4PFYyR6D2NrA1IgwZR4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d24A5S2Fi/eewjm9TOVVPn5j3IQge9e/LHJBSGuXJzj67xwnf
	wBvjCd+FS1dBywX4dOncz/gXR56DE5sA2kKx/JEvpE5IF2PQe9HWhoN+
X-Gm-Gg: AZFdTZcIyOKorQmn+LTtb/6fTeWYtQEN0qFZOjkXFGE08Pnu6ae5Iuhpjty3uPZ1WAz
	8CJUV3Zb7meGJ7hrl7LHLtqeM/LsRv5usAB3ff8f0ZqBIO4M33yEtcVZuhHfXS7xqNjGhc1I3MM
	sl5QSC3PBXuxrtdio2AqNDRe7s59PLvDYSbRIsE2euZj4m6r4WQMOdbfgy7zWh4+jc7OB6wvuXg
	E6ORZguvCQOCCaJLjQV5GRPLPe6mm4Jt5QkZ7YSbpVJIJSzhr+EovlhQ4UMjlh9DhhfGFmpSbtk
	q35IX9i5CJ2CkMt9J+KSEZIHtlLVcHuM2Fac0RduN5ij5keuTwm4U3u4rmlOjMQZXDXidgBCLKB
	Ph7Fz8296ZDiwa2rYR2Xb7Zw1b+UFbVlo7bOY7XgaF6pPcMBciiNDoQ62vrtGc1LkdV9LeWK/0U
	kdLnx9vsb7GY2eUYNKOOVzN4NPqLy+ECvMlQ+CMPOxGgIjhsfCO6YhqkK5c7vAu5kFEklsEva09
	dZsGGu+8Yu9PWD7OmNGFgOyCkOuMA0SNzysVJQO9CIKe5T6U9WIc7lWJM4o0X3XvnSVJ8pYY4Tj
	9+fWcsBg7gNTzSdFugoV4brOZjN9uc3IRfJ5cAJuAy1qhZwjUleQyQSvIXWu2hH/DwcSyGamtU1
	N8V0PU3rQU16woKmLonL9eRlBfj+rJs7knEKDVCI75kE5RO308stOc8CpLuAdLnMMCZjvmrStPS
	f80bY7AyG4YVhG2hIbGf3ACrgglU+i0Dze2tKOX2I5eTUB+vPManariKc=
X-Received: by 2002:a05:6808:4fca:b0:57e:78df:c210 with SMTP id 5614622812f47-57f2071beaamr5136363b6e.29.1796453623954;
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 23:53:33 -0700
Subject: [PATCH 1/2] mtd: onenand: limit the last spare-area read to the
 remaining bytes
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
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-1-6c68634d239b@gmail.com>
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only read spanning pages can copy and report a full spare area
for a final partial page. Each iteration limits the transfer by the
original request length rather than the bytes still outstanding.

Track the total in size_t and bound each copy by the remaining length.

Fixes: cd5f6346bc28 ("[MTD] Add initial support for OneNAND flash chips")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index bca5a3bebd41..810966b75aa4 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1346,8 +1346,8 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 {
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
-	int read = 0, thislen, column, oobsize;
-	size_t len = ops->ooblen;
+	int thislen, column, oobsize;
+	size_t read = 0, len = ops->ooblen;
 	unsigned int mode = ops->mode;
 	u_char *buf = ops->oobbuf;
 	int ret = 0, readcmd;
@@ -1380,8 +1380,7 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 	while (read < len) {
 		cond_resched();
 
-		thislen = oobsize - column;
-		thislen = min_t(int, thislen, len);
+		thislen = min_t(size_t, oobsize - column, len - read);
 
 		this->command(mtd, readcmd, from, mtd->oobsize);
 

-- 
2.53.0

