Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551162;
	b=IQckKBhh0xhzxew1JyZw2PXTdY++xTPbHF4IXr5BG5znN7kbgf9/8219t6F/PYEWe/Zp
	 VI/a5HLVresaliPZncTuBH0Q7kUz1uY1oC2roryOdimBciCUqAlxXKDYTAoARkl7RER2f
	 P5CvyqRID2AGiuzzoa+2FmoFUP8tqPRLFUrj+LN9bS3bXbMKkKBQfXebAYroaog40OmJB
	 zElcUBlWxehFtwxR39348w0d0gmBG7Q0qdWtGixyLMQP9AQFJaUTViHzbvnetbWh/4MJb
	 33IXCJHR5mBpox5aALmkWW0F+RHb+YQWZQLMpjfuHoJ42/e9VbbtUTtgUblEr8SgNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
	b=Cn+0pg9nsPs87DW8cLH7wFKRexp95pnon9OYvyYhp+TMNTAVEbqjG+XEDE0CiTjgdgNT
	 TIhaiBepvPRlK48F1rcQISLA8OI4du/3cNAIeBoZpk0U4zsIsUFUebobwQmNRKuf3re8a
	 cLAr4ificWxiwzISJ/oHNTNRQtF+/sK+LynfQNUqkHgtXFcOVtPlBG+w2wegCKGH24QBT
	 +VCbhcLoMeN+kBSQRf0tubPuqN/Zn7oQNS8w0hqMw2EXSw2+L50TxMe0ihS4Ww8HYKC0I
	 sLXdgtxLFQhhhDe5gfjLrolvoUvZqWVA6i45DVWC3v0n6SV2o4mwVxmqFOXielz1OcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfqBk8VA;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD12606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD12606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfqBk8VA
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-85a5455bd3cso1335035a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551161; x=1797155961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=nfqBk8VAG/dRjNGOcpfkiFDJcrsfdieOFNYZaFpPqhnUnQWHX6QrpJARxdbAoeTVsd
         VHYbIihuEWovti1/2jEhK8zz/x32Xb4/xbFz0cCwE01qGIDmQ42IRgsqlNsromSk3QTT
         IXUM1BIz7ecL8qIEjWXd/CSrVlxHyXgKXZ28ztLAXyAmrA+AZU7IY9Pe65F19uIRrgFC
         XB4QSTLjf8Yoojtp8ApU81sexmczDWTntG0oDhnSrJWCE9ju2URrce/ghrxeBUzBaRpP
         If679rckzCOaXpjcVL0/ug0dh14K7VI7XS88WvlyKJDkNU6uov/K9mjdTCicRKIFQbRD
         l5kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551161; x=1797155961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=OxrLoSftXQ9SEjeOf5U+PitfLUFpj76dnU/b2SIFOTacrPa0iDCO2CguHhSWyUVElg
         Aq8X4FPY0bWKOru0zdXh7mZNG9jhAYyRxtlokugttRluHcc30F8RAB8WO4BCiWpj0GBj
         2Js1Wx2r16EEWU68KLf/zesmx9c1siI291qCHigxsYt/MdjVogM0QhQCye2WTCjq2l3H
         Chx2Iq59X3HcTCSjL0TWgBqZCBCGu6jOPcmYdy+TGSRW6hRvZhmudjXGz0dgck9x/MV8
         pdLf1VKvz2MZlJ9CVQek4ADNsh7c6v45SrqOwoU+nFD4nRlufd1KfEs2N+GS7k/+SMPM
         vzjQ==
X-Forwarded-Encrypted: i=1; AL+hErE1rS46JSKkso5j6/ltZ61s/IuQDerTBLSbiY3DeosaFHcjLylzUmrRMcw0G3OYpK2J2NikvqRgWCQPMOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4oklYm6aXsx/wNcYykdQK9TE0tPiJAIX4CpKj1vPXSSB0hENe
	tbsIbLot4jXv4ZZf9a7fu6VGQN96R6VBZZSuKPOiKSkoekO4W6jMmvxU
X-Gm-Gg: AZFdTZeHs8cmZs/UUumRMIws8HURhSHQVmL5uuB+947+mzOPuwaAgzSVFGWEEBwbax/
	28zfKqIYlF0ur6NPKWkbAbTeH7SfyIV3PT1f8z2VqM8g4PfnG1x7QopB9kAIM5TfXXoX+gQmXNm
	vZLoe4Sx0/7lgTzaPrPu5v5F7jM63MJ2SzW0XSBUYkakKXPQLtg0M4lcSdrSON/tvEvpTyFWmFQ
	NP+P1UA0cEfBq8fZdoRtGJDN4akIdRj8cMajimRBSoSHGfg+Fq5zBU4Y6DzwrRz4jFCjJbDlJ6p
	t3FRPAw9ld0x6P/eD3TSKfVubWDXe1PdczzhL2aqzi9qEUrDXGaPmz55tj1cHAy/R6UyHlxFlrG
	BMN/I/Q3L9zIhlbWM4O+Tm+lH58/8w/JsbXInMYw7odqWaCQcJOV/s3I6r0fOuD/HFIH2A9sS5P
	9jYu04Nmjd9XiItk/0HNsTqADgRsk1LwMNzIcMDIei8i6FxBLRZ/h3BCj3iiMFl+boj8od7i7o6
	ywCgKCh4SzZfByl2qaRNfdwvBlVWv+3niU6MDI+ERZsg0MUxclmctufEFSHIHjxCJugVCB51oI0
	4PHuMZrAf9OM8+str+mCdN5LKRWj6Rux7i9lPed9OpV/czRfToaQF69MpiAJ+HMD4tKLiuTh0Aj
	guQ8sA0bChOWpCNEXk1FnRitCY/FGvcG40jchAP4npvmi66e8qWntDu6VRNmSbw86iTPGb9vLq8
	f93doy26lsiSxokRt1BzAlIZG1DtBcukKqwMDa1AXIBmvVDvZeAEDigVg=
X-Received: by 2002:a05:6830:640c:b0:824:e29:e00e with SMTP id 46e09a7af769-863f89bfa34mr7656235a34.20.1796551161572;
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:53 -0700
Subject: [PATCH v4 8/9] mtd: concat: return a short OOB write before
 advancing to another member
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-8-5b23c7487d38@gmail.com>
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

If a member reports a successful but short write, concat_write_oob()
can program the next member with bytes that belonged to the first one.
This can happen even if the original request fits in the first member.

Return the counts accumulated so far when either stream falls short.
Let the caller decide whether it can resume at the reported position.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 4dec8cc067cc..648136711e44 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -363,6 +363,10 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (err)
 			return err;
 
+		/* Return a short write before moving to the next member. */
+		if (devops.retlen != devops.len || devops.oobretlen != devops.ooblen)
+			return 0;
+
 		if (devops.datbuf) {
 			devops.len = ops->len - ops->retlen;
 			if (!devops.len)

-- 
2.53.0

