Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844949;
	b=duuBsWIhpxFF80Oq2sWUQbA9svPoN9NEkOVFjEUQXY0hXZd1rtN241qmdFVL4DL6ikrp
	 FBaMaFD3Qw0sEmZzP9QnVTozFCKiKbx/rSPayJUrYFPdTa9pUAp8Jb0vy4uuk8uFnD4de
	 T/yRUzJT3XvF2oOVdkvbAE5BvsEDAnCNcmwFZCCASQ/1UDkrCO/VSxSRjh1cG0tHycrGR
	 xhdEfa2hRNlLTh4O+Yg87H1cYYqE8tiXB1UVxAV8J69/yUNh76EMJg+MEIZillcMwtsS5
	 niGdVfwYQUgGaps+Aa4r2XMgUAsOUUsZauSxSzgMH1JGmRt4rtW8XfH7udL4URABesg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
	b=FslhlHBKBOMBwcYpFBGAj3U05bLWXxBypcid+f8/CjlvQaY/pk+HXH29uXzdI+DfQQuh
	 nEKok8f/FaIdG/EARVPLmzkwfBMjD/k6q8417xgb1qBAMI8yb3ZEy0iCGEWXqtnooLQoJ
	 dRxqhFx3AMauxo97wwhSMPzQ59UGXPZcR5EMT7u8H2NMEB6bUvCBd+tqrr7PjSIxltUrO
	 hba0vhV2+qKiyZtxFEJb+r8/LUIJegmv1Sds90sHDS+T7W7Mg4GYbzIWYUXbIg9z0q2Fq
	 y3cugngH4CHJSJCjCuDlL4xnJNE3E03laqxFH5+ng5O46CKwxC98LOB+D7cLDLGG/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PigOv39t;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863FC606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863FC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PigOv39t
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-84a248254f4so803145a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=PigOv39tj1onhTIx2KYM98dOPltqxDDGHzLCOp7FajLfhQGGuj9IBg8Sz2SgOgMTN0
         OtDSGpq3YiGo7XuiF/GGZwBDvtHtX1WCVemibedXOGRSdnQoWVteMz368819neVk3RDU
         +XWe8X5jVAp6pX+CH2tEUcxBLmeJtwEGy3aJUIDHbWKiA04UJvq/Md2SibgSDgYARk+r
         xhXD9wnT6ykxVo83MUC1Z/Eni2DEmKh/W5oK+AvEvLniSYISHRiUoaOWw7+Ehsuk+ymI
         kKmabJzYFMzh/xbDe62A4a2UuhCM3m/1qAzBc/xPMAXX7VOf7THGXgJ7a1UXNVX1mxGc
         P6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=abViPvc8qQ/yEkjLJFFQDtfH4aLljNmKqBRDHRp5RMyy3gCLYLhAM+2KFPTC/NhWz+
         SU36z9JsIEyU8O86og/Bg9nLlbH8Tal/FT3dv7rx7WdZlKt01+gO2Ll4P5XWRXvAls6K
         NwCsYFcobRs4Gc3CsNoyK1xZ2WjHrf4yTBhZrfQZv7zfpHZZaIGHeou1oPauxx/5JRiP
         OACPwOIs14yoYCHnCADhCt4uY026a6TvcW5e47znBr0V0JL9vGBO5oULV164QpsUg5Ac
         0jvw14eJiplmfhtnKOrWCf9xzijeXILB1mneyZde+7xPG4OJwjH/QD3ISiw3OsqO2sAN
         /JDg==
X-Forwarded-Encrypted: i=1; AL+hErESmRjvQ+eHbfycefqg1uHUTjvm6vt0zKQwqFJEu0H8tqkE13F1tJxLRiTNw/mCPozqz3CvqyyqgyhsAKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yTS0JtU5qDIWkYdCZ8rhjQhVBtUWIUVbwHEjnuT1qUtz9IDYk
	OuMIE4GoQzFlkFoRf/qqF34k0g7AQAXraAQ/eWzxaRVBW1TgXVgXS59t
X-Gm-Gg: AZFdTZcU6ewROvu1fPv9LPz3mVNvlQVvU3stJTATCIqzKK+uZMtK/ZDituC/Ad4JSpj
	6MUiykX5H6sIeOJt/TQw3ORwKmFDnH3RFj7lRjCehlMRhQlALmn1+ylY0QKl0aP4xRNmNohYJe6
	yAiMrf1prGBAokGVWDWtcc1kYjHxDMy7lQoccRZXdgbdTz17g+6ygy4OVFvkk19wEuKIVeKVaoJ
	V5WzmIdon6F2tkYpFh7UNKQZfudKw9xhp0ZedBHlXBL5enQlRZlaRmVNLJBh7dX7blaw1ntM7mQ
	E8z1apz5CfZtoBnPXggbj0t7gEGU0Jw4qs4XHRGpz2cYI3+0y/WXEWgNnGDQp5vSQ0zcfIaRSLJ
	fWahex9/h+jS/lngs6ktCm/CUhaW8KMy8bVPrY1oWDGSo3fKQK3vkCSy8RgEypX4iN23o7REPBf
	15n6u8u02Yj/mzyWWqmfPBEHseJkDb9kPsWR395DlqH9yoVtD73h/GRxYlzMsaaofFjHKFASoFJ
	Ya5hRLEEeE+Na9F7VeKdXOOONg5vxvk1toHWNP/1L8f5EEjpy3Tqp7r410bbIBGZnv94UMiALb+
	qz2FiI+Ihw+pkCqAXLdbH7zvXSqnzQCuQXh+5TLrwrIDQdVIeudin0i/n4SdErcz51FOh2ex/ZE
	72PSERtgh7oyLOSVtyH5FoAKduS5H1qvjmUDsFW6Hyv2bbAu5A58bT41E7kdzGKDkUAbjAWEJFG
	fZiTmOXPqCIAWA9PnpDS4/BvdRzV6Sk1ZufOLKOxSuyRF4xxOss1OMdi+qlZxBekMP28kbeR1Yr
	v4=
X-Received: by 2002:a05:6830:2e01:b0:862:88c6:1843 with SMTP id 46e09a7af769-8643c4feb42mr3165996a34.19.1796844948418;
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:38 -0700
Subject: [PATCH v6 2/5] mtd: concat: keep the ECC statistics of every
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-2-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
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
index 5f53bebe3629..6251468a8014 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -269,6 +269,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -282,10 +283,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (devops.ooblen)
 			concat_limit_oob(subdev, from, &devops);
 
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

