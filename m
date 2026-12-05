Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455004;
	b=R32H5bsYsaC5bj2ZDUpcXO9dlccPsV1uYnNS3DcCItv3QMPfGbKC7ArMRAcMoDKBTD+P
	 PuVPSEfUWIzGOx/dVcebwwY20XuD2hZfdEvfLBfCcvaJtRgcFHZxmIZi1Y4ciTQmtiR68
	 2Zx3SYxWalKObBHTvHP0jwx1F2YK4me1SstNMP6/j4bEySFh3yogo5W7Q1lZZrMIKttPi
	 9kr9Ifi9YsQrtu+8chhKsCobnw2s5A1+QDJCtHYwZGsjoEX5ku6PH61kEi9vvpq2mNi96
	 HI5ddh4qv5HQfsk7I0vjJtIdAKTPPeuKa4fNgEQW23jy8gMJeJdbVqeWNS4beMbmPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=izV3OCpqrghLbi4LXCfcbgA4SaDwOFNGiwOtRLKIO/s=;
	b=lERY/iMcwMCs/G6sdva0TiZ1K5tNQz507hS1jkq/wzbEcJOb7lcmoj8vZwprTOUeS1ak
	 ZXdLeeOSaoJs8KtLX8P6TJoIIUDNA2J+mdojV2SHAPOSqepcuXe6jCBg9DW5x4+DtVi5I
	 /wKxv0c5JmsIG1mkk8YFwNrKy3ihDKFCyhdtY1iHBEIbwOBWb73XLBsLmolNEoHpChR8l
	 nK9DFgAgIKqTxJOsqY8IQg87jgFiugDBmXWqoU6NOyq6qolECD9zCAIFAgOyBcrxUC6Wd
	 WXKtMxlC4j7RliX8Ta7jLPgU8jAhswpeM8EuJlbtfbp1rRcSPqWy/xjVzzOLXaqtKdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ate1NXSm;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64938606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64938606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ate1NXSm
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-843b6f8e2c7so2535853a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455003; x=1797059803; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=izV3OCpqrghLbi4LXCfcbgA4SaDwOFNGiwOtRLKIO/s=;
        b=Ate1NXSmEuk+Vy5klE6T3FkncQSwnOrGVlnTiIgz5E/o5mb2GcIW4ET4x294Bo/5kX
         30sbk6Jm5TeX32OYKuzyKpHRgjg9F+sFI4kOpIPCp6mrfK+I9WyWxN2bQugOwkezor6l
         AeqjxvpkejWsn31t2F/FBYovBRFwqIdXgWKfYuFHZv9pkhdT7Nqh7u6QU3QTYcaYbczg
         3mRGEYQvlgw8wHrs1QHjeS/QJRFW8Xs7CzWID7Mfak6a2puLDJ+IIELGnSGyxOhXvM8g
         hGhhZGBjibu/qLFA9NYyNyqavVTWRIZE0nPAJ6XGNc4qgPeF2QFySOOVmCibm0GCcR5V
         WJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455003; x=1797059803;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=izV3OCpqrghLbi4LXCfcbgA4SaDwOFNGiwOtRLKIO/s=;
        b=NPl4N9VDM45W4BZKlvQhvDb4ZOvsv78KXJSR4xA2Zh26yDsRGrg8nFHB3BEEo29oK1
         zJc+B+Z/bZM17p1MHthYYpVzjq8XPT4jd/vMlxaNEKi6vVNokExU6So+2fanXzR/OobF
         jLjLCF0P8ge5sDMXHyxUCWeYKh3xvoLn91zslOJ2u6yvVDkarl8CFVUp9y6jr8Jsi0Pb
         qkCauJnTJfyWwoADIezv3q/vfKqB27hed1125lxGPF3jP1ky/Hp+NPvV+X19c21K1nza
         /yZqzmVwMEaTmkk4iNwqTB7y6MZSsf65IThNEPlu/Z4649NcQ0KHi6WN8r3YFLSgIwDH
         xXaw==
X-Forwarded-Encrypted: i=1; AL+hErFuh2iXE2TMN6FBwcSdaciA/Gp3U7jeqOKZVD0x7BDiUCu67LZC/RY0X080BPubf54PvYdSSFRfcuwRyxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BbEdiSwAfGEjGMbktw3uyq/1hQ/D49NANDovNtNIy0lmKkaHu
	hxGUunA6wj8oGXfKKWIJWjpw9/KzXc5UFmECvHjtNlZaE0ngI7f5Nz0hoikddrUEKco=
X-Gm-Gg: AZFdTZf7N15GeCkjOz8QSaw6ytE4rG72WxdUQX+ZoPyCEURsECc0mouQNxBDbTogjPi
	+Qy5CdhemAobMCSSh5phXVYYAha6XiBYrfq3zW+4TGlMiNfnddGibWKRquxPwQ8I7tAqKAdPsWL
	VsXdCrsbLXVQBY/+0hjRTrIE1cf8shXuQMKQOLm1ujNM6411pj1Dl/yKR0wd/GFgLbfmlY+zFBp
	UKaGapuT83n1UodwFb46e3sKwGJsqv6t0Zxnp55e1CQhFlRFuVdkykqzWKsWbDuIzRHO3SpN31J
	jwa5vqwb115DTcvijmkB0/n6cz+EQv8X1exNkMb/t1oElBz8zL3MVWrrF3CMHE2olBgas6U5Ttc
	iLPFoK6uqnhxYP2ORE0znNuw+EMxQI/V/T3k+NdxYDhANzmujq/OeawRQvUS1wW46rPECqP8yPG
	e8QikIOqVvBxA1NmHlrQZDPVAM1DfMi0W7rc9w/eDoSp4FdnteIB7leKTEy1kxzPDuPlp1X1axP
	uCyygMF04y5A9P0yNKCzpNW/V9oc70JKqlJOXUwL16dwwy6qUbYsHOq2xAxHI1jZO+N04D35rWz
	lsAUGAn5BQgwBY8fIRgTl95KtvW4x4PM7QoMkEX5YN9jc1NGlj3UKyFGDgTfsfksiVmrjvFmaoe
	h7vwGeRlX4oiycdbxwf32TJGVipnKlSLpc1dhiJYRqz3n/AcITkrdqKElstMQmi/NOq3XYnncIB
	EQ1/0wR0PERQiXxgXtxA1cB6tNHwug8DV0iQz5F4uxl0BOXnaUDu0+vw==
X-Received: by 2002:a05:6808:1a18:b0:4d6:9293:9b54 with SMTP id 5614622812f47-57f208a8aabmr4135091b6e.60.1796455003207;
        Fri, 04 Dec 2026 23:16:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm3033056b6e.6.2026.12.04.23.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:16:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 05 Dec 2026 00:16:37 -0700
Subject: [PATCH] mtd: onenand: report OOB write progress after programming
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
Message-Id: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNwQqDMBBEf0X23KVJqEL7K6WHJK66BTeSRCuI/
 96kPczhDcObAxJFpgSP5oBIGycOUkBfGvCTlZGQ+8JglOm0UTdMq5s5YxASKz2G4PATORMuMYy
 RUsJNo7mrTg9e6da0UFRLpIH3383z9efieZPP1V0XziZCF634qVZz7q81QnuG8/wCj2vhiacAA
 AA=
X-Change-ID: 20261204-submit-onenand-oob-write-progress-v1-29061fc01525
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a page program fails, a combined data and OOB write can report
spare bytes as written even though they were only staged in BufferRAM.
With pipelined writes the count can include the next page, for which
no program command was issued.

Advance the OOB count at the same point as the data count. In the
pipelined path, use the count saved before staging the next page.

Fixes: 9ce969082e49 ("[MTD] [OneNAND] Add write-while-program support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index bca5a3bebd41..c79e2351bdfc 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1832,6 +1832,9 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 	/* Loop until all data write */
 	while (1) {
+		/* Staging the next page advances oobwritten before we wait. */
+		size_t prev_oobwritten = oobwritten;
+
 		if (written < len) {
 			u_char *wbuf = (u_char *) buf;
 
@@ -1890,6 +1893,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 					__func__, ret);
 				break;
 			}
+			ops->oobretlen = prev_oobwritten;
 
 			if (written == len) {
 				/* Only check verify write turn on */
@@ -1940,6 +1944,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 			}
 
 			written += thislen;
+			ops->oobretlen = oobwritten;
 
 			if (written == len)
 				break;
@@ -1961,7 +1966,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 		onenand_invalidate_bufferram(mtd, 0, -1);
 
 	ops->retlen = written;
-	ops->oobretlen = oobwritten;
 
 	return ret;
 }

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-onenand-oob-write-progress-v1-29061fc01525

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

