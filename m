Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862555;
	b=O7sixhxPVSg6mzJhFYXhM/GhhHv6kE9MXh3GB/v4LmDbYunotgiKHEkC32xfRg0nH527
	 t2jrxbdreXXAWCiHnk+MVm/q2NFNWAM6iC4T3QObsgkeIf5hF6kstae1L+WiUxQbnxl8x
	 il8m+psmEYwBM8SUv4m4wPfHwblQhlHVLgKxIbfLlIJSwkMN03qRN4lh41+IEs5qvn4IP
	 l6syv/7umiLn3qpuybdCUaqMSj3h2Wm3QG2QeWX/31JsdTDjVmzJ9/qq0I20mxId/bXoz
	 /1mK79t0+gJUsTf0sXGaF2JE38K7DmHeV8CmbOYyJnFqYqH+PY7m3eFOe+5Fcx62Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
	b=ojGQRPv6ZN3MHPLeobG4ddlLPzC6wrSLuVu3qYiH5S69uuWeP90MhTopvPll5aBNAXxp
	 qMcbI/0RdtpZugVLY7LAO0jct+SiJT52RdL1fprl0lOdylP+XV+7lRzUNsAMLuarStIbu
	 FsUT0c0ZuDjocilDcqNu6eVj7+x1s1nNqWQgMmOAcashvQh+BJWXvcrcAOTonOiHo3hUw
	 EMbz3NiH2yHhbQeGl5EKdV6tFcRLeeat9Y4SqRK5OSJ94WZJ1sV25B/8bmpyk8YsRF8QX
	 E59wowc+JI3+sFLXF1kElxwQMcv+y4VOX72lG1WHu93B2mW6Jx9CGZOQ+r4LvOH8PtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDGqGORo;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE82E606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE82E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDGqGORo
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-843cf077f10so1476784a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862553; x=1797467353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=fDGqGORoDMCedUw+F7hfhOzyTvdMkyTmXI2//OAN2wGDK/61cGT/mpNLgkQWpgP4t3
         /nPchSULyGyszBjvL5E4wSCF0Gr1UvgqoDq8w+bWgNmwHQ7fILlOF09BnaHbM6O3AnUp
         zC3ZmFxcZTxRpHsS1q2fWlCChdd0nZLBIR3ZCoYxL/U679AHVjCREZQjBWUSgXnBcQht
         kNhHDr5NJb/hJgdZEF66XA27Ob28gn2lAVAnrC/3+PodHT/Beg2KFb/WUx02HYZachOg
         pQNKopMA2lEwP+r9HQDRuKRdPsAtTpfKGlez5g5iUk+uWaVim7eV9q0IP2PRcg4fWGrD
         rM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862553; x=1797467353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=tnFG9iOZ2RbjbsYduOB0dBeJIo9/RvoQXvB/ers1OFL6lEFvZdAtJOIMK9tOsVpdXk
         CqH+Qk/16s72tk3CSutlHW6/SduZVegIuziI46StOaxI2RJXsMYntn+YSAtOqzeBVkXG
         401dReCRoKm/tOA7/hVWWQC85Z9oow/Q52QP2ANdW6qNfopllwNPrxbk+NONj9hZCALm
         oij9PdVPvLMmhCNs7KeE66yi/kvlEglcxnav5J/Pv0VJUmZ1Ve4xNB7JYjXHFimqdk2W
         SX3C3Ln4BwhtRigmkYpsBqmf5I2Lbzxpf0eZdnpqRfTK3kf+i2ebBab4RR7YkJO4KChi
         hgaA==
X-Forwarded-Encrypted: i=1; AL+hErEbhs3V4DflqeEe0g4EURFB9vtIqPXTQo9FYtf5d6Y2jphRAYNr8sXZHQ14mLMhHMVVs312XlJtGE0Mg+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mY+QX7gtjMOdFrQbAxLQdPBEVzSmyPh+kFiZFGKWPLBTnZQaE
	kkkJ24y1XMaapgBhpUrj0xZl/FQ7OXnPMN2RX8J1JmFLU0eElr/sA/Dm
X-Gm-Gg: AZFdTZeeTPjphekW/OGIMqVDxmbbqMn8UusoLyVAqZxeflCK2yIgw6KrrhkS+eUg2cb
	Kqqra0RIq8ozu+Yzfxfj3QnH38kNc3MS4+7rpb3hWxv5VsqAlz5cqbY6qZCcm2ZDtryEibc7QBj
	YCnGW1//59R0sa5WUW4KmYD1+iDt5c177EHMv8aM0NUH6Bt/dHGDnrvUP125U/hIHbO7Bqk9a2p
	AJ9GoJPizNmTtNDoh7Qzu0Pv/eB4Wjs5MlV5WJRoUoINB5mXySEXKS5RzVLzYPLbPdqiFqzB1kE
	+4oAXW3Or2a4D+b4wo9PLrmDGkfZf2tYzB+bYHv6GT/gOMI4L3C9Ie/IWrD5YiFahjlWHKpV7w2
	NfupmHASdfRPsSluqR9y8UHZgMV5Nq1rkBM1krLM1pWls+tBBxlM24gbDkXiY5KLdITO9aGK5qz
	oKSj+QTa8p7t3PN8RPpOV83mk15R0YiUQ9H+19UGvUgLcZUV27Chcc+lfgiMjuM1Ui2rlOVqeLn
	gUD5fNTi8i98YYZHTUoqpWeYJYsJNHju8rFFFpmuoEGbTLuSjdhg6SPzageQOejNfYGaJX4D4KC
	Rm2oaroM+nKtTf8yjOizRQeLIRGtJmctix1nm2HmL8DGACx9H0OIL+eRnQhYLKTKArkxXgDapif
	ozMXIvGRTBo9ou98hM73ChdElXTVO71Dp0TS7XLBni76yDaOEMHU4jnb56EXmhrH/fm79phK6vY
	PTKbEbiX0O9epqdtYhKCttPTML3G4GtMR6xsyhXvqM9pPVTkkRNR5wVpk=
X-Received: by 2002:a05:6808:199f:b0:571:846e:6f09 with SMTP id 5614622812f47-57f93e6bab5mr3877790b6e.10.1796862553604;
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:05 -0700
Subject: [PATCH v7 2/5] mtd: concat: keep the ECC statistics of every
 member read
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-2-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on a concatenated NAND device can return success after an
uncorrectable ECC error, and can under-report corrected bitflips.
concat_read_oob() passes the caller's statistics to every member it
reads, and each member's mtd_read_oob() clears them first. When one
mtd_read_oob() call on the concatenated device spans two members, only
the last member's counts survive. MEMREAD derives its final status from
those counts, so an uncorrectable error in the first member is lost
once a later chunk of the request reads cleanly.

Give each member call its own statistics and add them to the caller's.

Fixes: 65394169bdae ("mtd: track maximum number of bitflips for each read request")
Fixes: 7bea60569277 ("mtd: add ECC error accounting for each read request")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index d409b3580a48..ee3e266498a5 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -280,6 +280,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -288,10 +289,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 		concat_limit_ops(subdev, from, &devops);
 
+		/* Each member's mtd_read_oob() clears the statistics it is given */
+		if (ops->stats)
+			devops.stats = &stats;
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
 
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
+		}
+
 		/* Save information about bitflips! */
 		if (unlikely(err)) {
 			if (mtd_is_eccerr(err)) {

-- 
2.53.0

