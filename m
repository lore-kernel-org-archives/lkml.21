Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425336;
	b=sBlAIP1lh6resik6aNpLlrIQljWi0m+1/v2zlRfbBFPpNU0FjrQLymjwUgp3F6mnxmra
	 DSNiOHSr9Kjr3GvbN+S9UAEc0JSQDIPMfXXHbQK80nZGbHY5Z3GulrUUL79ENgKEwWdBg
	 h+oOTAnN5HSb4Qj68lxHnTqJrDxrShUMzuAwFw6Xl1VXD8lCd3hDFD7lxk2TOTgTPdODe
	 xz+ywBxRsyNT0HYRJ5T5YmqEk8QNv6E77DUjNuJbW5GMZMlpzHO37my1jnC+5y08I1Kgh
	 ztpA+XbVSc9u77p5TjJr74gQvSK7YEClCepShg896ZbdkVk3cVinBB7bjy/KzAg3/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
	b=cwaQDz4elq7gP6obppQPAZDB7qSTvQKM+MAj3r4ihK3cp/CPmT2u9dTbDzsPasFrJg9A
	 UzFsqBbvyK+ByW/Svmy090Q6Q5wXgujO1la5oGeuBpOf9cq1Tjeg+5G2LPX1ZTiHeNoF8
	 jLP5144Dn5pH4okNYQ2K7S67kINiaXAZ0CMQNGGb6ZyWj44T9WokXUx4gqM75Uu+j2bwX
	 kVm4fItTm//WTlPAf/gbIXLF9845EJx9Iwcjx0zPnq5q0PyA5VykpbQWwXTNsOjCCYwjF
	 n2/7RNu2rChISrQ3XD+0zlh4hqdBObm2vcvVoooM3WUlGK0iJOg6iut8otv8Cf4VhLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukHMnw2c;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D308C606A6A5
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D308C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukHMnw2c
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6df5e315bd1so1436997eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425331; x=1797030131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=ukHMnw2cgstvMLSfrqsXhnt1paDaTZif1r0la02+J/JC1mSrYEmmYiKe/IJKUEI+AR
         T4Kj8CwYxNcsIKBmLRG7HjO51b/GdYbNRyqV/aZ5SHt3Y1dvwdpl8TZ27VN9LqZPCM6P
         /DzEQqNb3+Lj2NUtritjs8UJnb/8IR666PVctRX8YO9XV7lWCME5VboqnI2aRxy3kSlB
         FTNhAZjH/RjJnch3apV4Aaj32lwoM8+UCGmG5CN5liASBkiAJoj3rDbQaKHpv1hI1IUV
         ENiAqyDz8ucg+fLYHXvsIAnIdSNutlcTC8/byCycsZSkcG8k8lwh8h0bb+FTJ33VuYzY
         90HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425331; x=1797030131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=ZWF/iie/CNarXQIi9Oh1XnpfYFoEcPIdCT6QwmfC0o3tBqzYQcx9xSWLvybPvebvRi
         P0mnrzFyJ6C8GZsSL6nGK45l5hJgOTsGJDFvZaPm9qHrmGm8s6j0+g/hLa09Unere8t9
         OjslU2aJkoNdJXNTG2mvylIaNkJFh72IToQ0seeNXzzaAUBeTaPPSCAYJKojlRZnIDKN
         6TNyqviNEg1g/MIBa5bcQshUy6n1bLY8ztf4fEagZyrtxKyRxefwPkk7aF3CzcfXhyQM
         FEOh77RumH3akMVZ6YGvxEWtoIhNJmjftiXk5TFfSgcVW3zeR6uZ0mym1r2I+yS55gza
         LKVw==
X-Forwarded-Encrypted: i=1; AL+hErGhZPUsqYB+v0of8NsRgcOqkvbpzQ4i1GsjmSbEnKCnx2kLATi1sgDBSeqnrYALeZI/E4zgU8C3xRauoBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9YVJ58pxnHczpd/ugR0v2C3p5izcKzCi//Qc5tNI5g4pvu0QL
	MAA6T/Po+UWBacrr1TPM6s/+ilmi/JE92zmguDW3grjV2K8e/88z9lbk3Gj/rdzImaU=
X-Gm-Gg: AZFdTZeW7hbkLfFHMwTlPeA2xnGrUwDX945KJMFqj0iYShrVJvGBe5+SsKrzf8nKC7K
	vUPjM2n6RsssWGZCLh8zamazTMxa64CDTwV8w9Nf1loeMq88rjSqj2p1qLAF4hy/s/sl1GkcM4E
	AfNuK+Rnd04kwH2b5bGP+CqTEEcLykFv7H0XqVmWygN5BrWJyskKf5ygg0Y/kotfNCLY+NM6Yag
	RqnSLrps0l8E1iM7exDm9vYNkwQ0jIxP875VzbZCoykuxmPewrr0f8vkuMOyxx3/eeyrNYt9W+g
	qYAHJEkScSYn1R6fpV9gMHt6i6D41eNcGAp4sPnmi6DMvQFhr+sRPhA1SoMNW68oriB4Sse927v
	TBpNNAhMZ5T3JN76nOxrkTGiWlRDIl0Nqdc5f4CFfd1tI1wsMK82NNcwN4ZXRWj7xAyue2GnThU
	L42v5Hvxhqwm8CF0ByQJlensrkk/72iZMyWoUbAP9fsBkY9wUJ1l3t98mnSJaW88VvUH77uL9R3
	UKsKu8haRCBGdTLSyNvtjZ3RoehdSto8kMvD/JsP7W/Bqik5KrpHqya++kHxBivw3mUn0UPi9P2
	RzTETU/1zwFvoNLQAhRjnIfw5ff8kAZbJDOqVmbVDCRQOt0BcQdZweYnEm4Q7tkpYGp1ZT0TciH
	K/cKC6JkUx9QEyilumu1EjluU4tarUg6JaQckuPFJvMA/Ah4IdzXNDHEQVlgI9jn32SrfszcmhB
	E1sSPrllMwg9zm4adqXvgvzcP2zNulvezLLN5o6yIaP9KWvEOyckxGaQ==
X-Received: by 2002:a05:6820:16a5:b0:6fe:a38b:cac2 with SMTP id 006d021491bc7-71bf203da93mr2972648eaf.29.1796425330800;
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:01 -0700
Subject: [PATCH v3 4/4] mtdchar: finish OOB transfers after the data runs
 out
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-4-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A combined request can consume all of its data while OOB still needs
another buffer-sized chunk. The ioctl loop then stops because the user
data pointer remains non-NULL. MEMREAD reports a short OOB count and
MEMWRITE can return success without programming the remaining OOB.

Continue until both streams are exhausted. Limit combined operations to
the pages covered by their data and pass a NULL data buffer for the
remaining OOB-only operations. Advance past the pages visited by either
stream, including a final partial data page. Limit OOB-only writes to one
page, as required by the raw NAND write interface.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 454ec3ec0c98..575fea4a6230 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -613,6 +613,20 @@ static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
 	return 0;
 }
 
+static u64 mtdchar_next_offset(struct mtd_info *mtd, u64 start,
+			       struct mtd_oob_ops *ops)
+{
+	u64 next = start + ops->retlen;
+	u64 pages;
+
+	if (!ops->oobretlen)
+		return next;
+
+	pages = DIV_ROUND_UP_ULL(ops->oobretlen, mtd_oobavail(mtd, ops));
+	return max(next, start - mtd_mod_by_ws(start, mtd) +
+		   pages * mtd->writesize);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -662,12 +676,12 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 		};
 
@@ -684,6 +698,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
+		/* Raw NAND accepts only one page per OOB-only write. */
+		if (!ops.len)
+			ops.ooblen = min_t(size_t, ops.ooblen, mtd_oobavail(mtd, &ops));
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -703,11 +721,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -782,13 +796,13 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
@@ -806,8 +820,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
 		if (ret)
 			break;
-		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+		adjust_oob_length(mtd, req.start, &ops);
 
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
@@ -826,11 +839,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0

