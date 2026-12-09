Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844950;
	b=3WhsuwyeFdGX9deRKmlp/vrSrZATHsJ8x4Hu4z0UIWhWxQT6DUtfFy6V7+xb5Jw+Jy7G
	 Q19RcaPJ+s/9UurOi8IAifBPl82sdPppXbJs8kQiQC4/cO3ZJEmSJE9RoixJAm4yiGexo
	 tjHpnsg1b5ShaP3WMycnGn6dRjiViGKhz/HfOuCQJz9qs62nJiEIlI1a0mXIe7jR/Sdpk
	 Voojex2Xcd4lOIaEsrPWm5f6d3WPCqTxh8srHs/1e8BKOL8CTfvtalMxG8W1amizZQ2oS
	 QB0U/Uvo9wupdGzTAqid41dKKxw408MExEGJOAP6KgVYSR9Fm7AXIskxa2IOn9tCqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
	b=AzSG+uLPq/OwCWDUrB7u7QnJYTaX6yGtKVnxnwRnnYEXV7KHc4jwZ/C541hppy/lsGVd
	 4GMwGBQOnZvaO7L9ptGKvOQ1fPOHkKk2IW/R986yDKhYdbrX4iXX4D0P9T4fp1i9rZYxv
	 sX9oqdrNB8f6dvpegchQA3TUiww/3yDPwYOpmkMpuS35U+QunWUZ9fc+K6fN5mpuyDGBC
	 h0h8Fo2EKwBCcXSASV/iNnVVSwceuxRWmSTgsDncEoaG8S3RgLAuCajf79CJkzj80zgQU
	 ppDh3SNYbcI1S7vco6Qahi1CI2EyzJ14b6rGTXtRhAD77MR093dNFkvm1YthEIp0CJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCrBB6ma;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FC9606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FC9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCrBB6ma
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71c180e6d00so791330eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844949; x=1797449749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=DCrBB6maKhoISw2e3w3IxR6V+AJ26vubmIScknbObIVtDiHSE6TdixiBYf6bh4yRKK
         Iku9AZVG8IJitejGyFElw8KafVXlmI8SCVesC4eGrT2gaJyulBYQJiDaR0Jm7M1UVPdU
         QA+GMv97DBaItOOOlMRsHVPGhDwvDWB/qlaLGp0ddGQwQvzCoU5we4EnKgm1L30kVsgo
         S95wfjwHmDGBNtjCKDR+1nmmcEm/kIah04eaxX6IIyt2xp8XqLoO2Zp/CbQnj4+FUwWO
         Tlv/V7TvcYV6MgeZY+/wIp0sCMjzwCZT9cgfF1LSFcOlB2Emax3wg+VoFeiLPNkYb245
         ydmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844949; x=1797449749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=p8AvAIyjDQuknp40nWelPuJ+N0D+Q9BF8ahNy20KlG4eYyJYHyB4HpM0xwT0HZHWPU
         J4nJTszViW8ym/WZXwcuHnyVEN+iLYyzD7EZJFm/H6IBqZOqgjzNqBMd+Xug/bpxAhoP
         VoM8KCp5kAI+kQd8Al4fiEbu+aDhzGb2aaEInLdCAP9opbW0gtpQ2Z5okGtntF5Bwn5f
         aEOsb9ZdUByX6upWZMcfVKMDDsmKSJTwdNR71PWVtipy46WEIPpC2Yik12yOEq3INB7r
         ObWHzgDvB8mXbUaTYHSO2pWeaUEG40IEsQn3CNY5ClbS7/kAQoRuon4lr72hLZWc7fFp
         mu5w==
X-Forwarded-Encrypted: i=1; AL+hErGjASrFtfFJXc5O3U3aHoxpMxuLJtxXNEf/DBIIyIwpEaScvgOYL5J7I/02bvldq8d5oFlo+fSMCOFDzKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d0fWLo3vSXFHihRgdXrfLQ1hmukUVflSqxNLLgnaQZM7n7vKa
	TDNImesN/orXddltx1nmLjMqVGbZagHPwzCm9WkrOQTPApzd54JQbQau
X-Gm-Gg: AZFdTZexSn8+1RW63wvOGbZ5E7NiLLkuJKqhwP9/BoMB9XOwgGlFWIlwIFN0b6dEesG
	IS9iBEk3sC+hhKtpZ34b2PC9rN96a40eLGES6jkIkn9sorPPRM5pxOWA2f3uVrOP5p/wQnh/VXA
	EP5ExkOkGloUdSopmWjHV65A0H5nNceUEySPerUZUA5qEcPhw6lgTr4eLQwnxybnDZGZeXyapEt
	PulI4a6fQDI+Cky0t3fOTK9vz/y4kLcCzPhWnYJq52+gvl945rw1mpuSWd0+VdSOldjR9wGQDgO
	YZaMw2UVANxlAEq+f0qbamOGnejZlsJ3cz3VEuuykoQXHTHkNkQHpJh1cnX19QVJ7OPRSKF3k5d
	HJzVjcRnXsijXSC2ENci2V+1GA2eAwRCs4jQ7WX6MCzSJlFdN+JaN3OfbXxoYMNHlydJ0YlIujG
	JFISr7wc4uFjyoSATP5q+ELpzETOOB3dZzYqKedauo76Ob5n3JTJ27EYwI0EYulxKLgzPKEBNA1
	ibvkISC7vpHpXhnLsApmhKJshQURqou7aVeeCVRbr2UhRMNg2WpLaR475FiKYfZs9Zis0AjYL+J
	3B5YlT8Qgkfw99UT4Yu33qEZpjpr5HFkDdr8m+MuQWDuCyV0dhJ5HYA3WmzAmGKXwJkmfzvfraD
	42pX12hr//h1pcqTygP3cQYQPJp45h01fab1zqEYCyVVP+7ECXMgiCFsnct6AXbP0aS/f5ICyx4
	jJPOiig0Ln/eY4jBLawbsqNgKyYg+5LJcc2NUIqpDsjHu9GnXw2a/8Pg==
X-Received: by 2002:a05:6820:a788:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c29b68472mr2033997eaf.35.1796844949165;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:39 -0700
Subject: [PATCH v6 3/5] mtdchar: reject OOB requests that run past the end
 of the device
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-3-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD whose spare bytes run past the end of the device can read
part of the request before failing with -EINVAL. An OOB-only MEMREAD or
MEMWRITE of that kind can instead succeed. MEMREAD and MEMWRITE check
the data length of the whole request, but the spare bytes only one
chunk at a time, when each mtd_read_oob() or mtd_write_oob() call
checks its own range from the offset where the chunk starts.

Check the spare bytes of the whole request against the spare areas from
its start to the end of the device before transferring anything, as
mtd_check_oob_ops() does for a single call. A combined MEMWRITE whose
spare bytes run past the end, including any spare bytes in a mode that
has none available, now fails as a single mtd_write_oob() call does,
instead of dropping them.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 283c649af76c..7e1ea2f7584e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -595,6 +595,19 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			    (end_page - start_page + 1) * oob_per_page);
 }
 
+/*
+ * Check the spare bytes of a whole request against the spare areas from its
+ * start to the end of the device, as mtd_check_oob_ops() does for one call.
+ */
+static bool mtdchar_oob_fits(struct mtd_info *mtd, u64 start, u64 ooblen,
+			     u8 mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode };
+	u64 pages = mtd_div_by_ws(mtd->size, mtd) - mtd_div_by_ws(start, mtd);
+
+	return ooblen <= pages * mtd_oobavail(mtd, &ops);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -624,7 +637,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -731,7 +745,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}

-- 
2.53.0

