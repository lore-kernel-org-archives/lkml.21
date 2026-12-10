Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862556;
	b=4hMGdYot//MQKla8NAh3kqHSrQ98M4gMxW/DV4rZCuRRf5ZcCwH7zNVGjUgcWIaJm8k7
	 hi+Y23/rBCuUCRRSuQMWj1KyZedLzYqBNYN48Tnlu+8rDyBE5ABTPvIJanHnSXYqCLED6
	 W1pfvqyCZTs9S3IXw4cUAaj/p3pKHo2lZbpv7UAqOBgkCahEWweuSwu/NigNlRj5h6FKk
	 RzH9x+vNLXcP2i+bImuURvUnJwuPKvWe1mZ3feIvWy2Gkijxvwtexiym8ioacbDSB3a7l
	 u9djs5Wgi4hWLk2UItn8u0u4sZhL5fkLaNYV1lGXBlWDFgO0sjdqy/oIM299qG97isA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
	b=GyzchmDc90wRQ1zB8p4o68ZKhyvbSME+caQKTX+KVZ11tDuraLOS+ZRVRsh7npAh6X62
	 0E2T7DBC4nDy6mNidcLPlrjxwi44pv29HkQ1TY6yD9P5HCNMDhBE7U7S5wYU8KJ8n6xs8
	 6My1+eVWN23Ut58OSyAvfW+fMkR1EQzoHwfb1d2YCMorWrmn4AQSXcGlVolyL3R2OQxw+
	 bD8x27YNkGStHsOMghlcNvZn+KVonjSeKFhl/ANMkAOWs4qZKPEZ5Rm1vJOlo0VgHv2Qg
	 89exTyOievc67SDBTUHoPSg+lZP3EfhNfJt9lqNdpNKVuZfpDQwrGGJkJtfmmbKqSUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zryzsCwG;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3F7606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3F7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zryzsCwG
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71b30ed75a1so857325eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862554; x=1797467354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=zryzsCwGi4iZrY1mwAi6umEOpGSp0ZC/vKYs81I2JP/83uyaw6UdAl63TO6Xtxo+X7
         SiMF0+vPv31BgSr+wYgMqK1VffcMxa5HIEpEWQtGzbG/YhIzlCV7apBYbtjDJ5JdV1z9
         YcEIPlvtcm9auapzvLuQVaacCPtcCmH8kQfWKpO5AELr2Qc3tksuvB0J+ZnJ4EIduK9/
         uLXxPKh4GnVqC4XtE/5NJFupvj+vrC/1HHXuAMIt05bBoSdW9Zor62vmVrCVcWwEQmuf
         31lmDxu6qSkLOAIAwIT2oAmUOEvRvD7vHzSgIssfO1zYGFst8FKHiKBR5Ot3+9ythxm4
         1skQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862554; x=1797467354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=n/Dpg+qV5k6AnRBpRGZufvdzkdgU7x+CTUeeJ/qvq+0IgQfpCdi7vGubpXPh8Ww+Hy
         giEuslzLOQIJZb6p8ICTekCK/COAhjLuAwMv2smng0/t/VbGfK9bFyhhrelWAdFQ2SEP
         MjueVTGSFTGrWlxLIh61/jUS8AznNzE6XPMfqNQhN3/IgaxJyq06mgCUJlXxY6yAnteh
         PdpWDZUh0A1tY4MLThP1ZaOfomFetR7oRNB9UV3DhGghtQza+qb0uR/IbfWq/v2txIxo
         a4kMppl6dmbrL9Gn37OoTKm8/n/tSWzKRHCEGlwCuxxl/LXuQ5VHRlsPswHEeJBLySrN
         lLGA==
X-Forwarded-Encrypted: i=1; AL+hErFpW+RLY7S2pB/+ksypcY+9fMJO1VPpm9hqSBdfj757EYU2oRDkAO5gjYPOIm9N8wwNECoaLDa9iC3wsAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c178OWwqRChWC+6t6ilUKooBbQvVbshOpldKmj/p41wqiWNE6
	lcgsl8/gibsh/MCY+Uu3HTOEc/eGlCN0CchAo29ojWB92WpTfsVVfTvV
X-Gm-Gg: AZFdTZch7Z7OKizXH6HNM7ni01K2C93jfkTc8k/Fty7QU86a6pt1btGtW3flcei/AM2
	6GpNMDyIKwITQUyWpsVjnIHcabqfL0kcOgHpAaeS1hBuaGLdRmdWcfBGcJ4HEOJtYOcR9g6pC+y
	e44Hy+S6rSOyHl846kJ+f2oOQDUG/T0yNHTcLH70D6AOgZE70xZ2f6MyvKg0OMtTv8O2LQpj0BD
	xZStg6sKnbzAzeYXvBtEYixKri4NWvVyx0gVfSGwKHQLtMOZjqSpFeI1vPwVmHlXwS52xxxyg/d
	D/gOi9EjxlISAWwR5ew0VN09Q7Ghv3I7iI5/ox+9c6b7wqDItuAsmqzCsb2cR81gpI0gPbVs/pQ
	2MXk2E245Z5FJyN88N0ayPgP5fS8uLA2Wf5wAZ4khk4a3zrrav0qXG6IzPVa90eW36E8B9JRdC7
	5Owo25/OKEQOkC97iK3qqLT43WqaFyW7mKp+ieQAAIOFegl+RlqIpJB9gXlu4I/9nOY4lZid7pe
	3HqhaenaqCXZsp57bwZxAeIJrZlM1LIguBrt/+Xmirlr1e60R0DND52+QQQk3yKb/oNEk0REaG+
	+FRWxiBYIhKIYnfQAKMJHoVlzWs246hdsIDu2PwibTtFq2BRoWx6nP/2KzGKn0S5bWRVR4HyeyD
	TAYT//2gWaKYFOZ3RAGxqqzPvOF2CQrrmGI8PFNVpLk88OwX4s9DOznUA1mb7VLDEUWcP6LvrDq
	Xd2bKRRdw7c16kgaX5UkQrFdJ+VyDPR+WKnxbbYeWDBs0LbrnkqPin5dU=
X-Received: by 2002:a05:6820:a70d:10b0:716:c021:56eb with SMTP id 006d021491bc7-71c2973ddb9mr2472089eaf.28.1796862554563;
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:06 -0700
Subject: [PATCH v7 3/5] mtdchar: reject OOB requests that run past the end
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-3-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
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

