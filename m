Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989734;
	b=JUY/2NAPIEKiohw1j7Ls30I8YQhTekmXTgnOrXfObJ6oWC4YAJgvcNVdhhrimHDvBNa8
	 ylG0+LzRblQG6PxUNLKtTWvoMUFOVlqcWW0p9kO3lv71iPwQnjw3dCRQxe8PrKA75ic0H
	 xdFUfU9Ghp/CgNgxqUHw9GAdYQTpckZew0ZhWaSzh4xpTMqMOfoNzyIdi9a1uZGCO+AFK
	 ThYp0NCcnySt1AlCVOo5Qwzyo+SRX/VByVxg2JvYVWxmBvTIRbQXH2GRep93kWSGuxwwJ
	 CiHudFLxJ9QK+Cdu/DAH/D4Sn+5geVd5dFKqCke6QRi7124AoyT6KfCZB/1HCGX99wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1A1JEF+Ue2TeT9HUx1nkQt5HoJLxtrXWhaoyiOhPtAc=;
	b=SX95K9uJb+iiqltHyx64wLSiqWOxUdoOI+iwxH2/GFAci7XgEyNDvS2CM4SZrZnKrzhE
	 rpG/A+0uzhZf80kMfBmmv0zOjws5sjNcfLkofBXyXyKw2sYzienUCCVcgJ436coVC4zGN
	 mrKJzlYqBgi5ZUE9SFHIqc/wtKe9l44jQeMZN6rsxuSF5fkKGDMtFmmKtRbqrwr3e2H9r
	 tsj1/6gngdvFm9SemvNfSniyWnNO1ju7dQ+qJ3ZuFQIh7xA4jcfu+ydsHtEtWY54gYnMB
	 YtBvBaq6QOdD6UxpRWh0HzG64rMz259A9jiv6uFms1ZE1MwdXylMLopPti4qPc11sww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkufOuFo;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E3F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkufOuFo
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so4315345e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989733; x=1797594533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1A1JEF+Ue2TeT9HUx1nkQt5HoJLxtrXWhaoyiOhPtAc=;
        b=GkufOuFoYWS7RdLo8GGXE6KTH1nrsPamNAaDAkTR/W2RdUJ2wWOcM0VQbzxsJl1Tcr
         E0xJpEZKMcd6AGlyJyK6ns7mQA3AAAE/V0bZatSjQHdw7zhW9IyKUBiGKrRKOlMDeAMc
         +witXQw17XZ85YU6U7t0mC8Ng+ETcO1UDHPwamNez0FK+VsfXv2xp6Vg5scpjQGwl2Xz
         J8UYAmQ6Uz1mwpc4tqwinuYFUo5cN6jfhO09QvvaJIKhcTIAE9jwvKeQfjl0338b3/xu
         AfCmYwhxTthILsWeHw/VHU/IMejB5H51O0w5H/ZOQQEFDyvYNFBazfYt1/PEqLkz4h3m
         Yhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989733; x=1797594533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1A1JEF+Ue2TeT9HUx1nkQt5HoJLxtrXWhaoyiOhPtAc=;
        b=XpdeiuPvKyEZOM2reUJsx9ioOBW7Ezyx4ODL3tNzRi5IgQn5N6Q1ILQYV/KX5dzrVf
         JLzLkdglMpGFKZK2scd2LsYJmPvpRX85Be148SVwC46midZo8py9MY1dJ1d0jdDcxud7
         /1izuUBh9rC4rrazJjFP5AIgTU1CS82YRhHOH2VexAOC3tkCDHBSMC1BqGu5FKZpHGCh
         0IPg+4g22C2EcCWVoKnnb+RgOdBMAGRusTZ9Z9HeM5LIVNKdtJUDYcZGEaewpXDMQl8C
         ZL9y6VdrUPdLrtZNhmN9CAbh2EiP2hqZIeLOTQE7PvWKUGlEV33AC889sed4oiO34Twi
         X8AQ==
X-Forwarded-Encrypted: i=1; AL+hErF6L0lcsmqH76GleDAU0+d/GP1wIySRk7tYBpNfPebN1P6jgPzFVZXNXUu/Ckv6yomJftOKFCnZXqGT0NM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NFDduUyNjRqVZwADsLwuCAYw623hATM2oYFMozVQUT/cTJpLu
	/lV+5GwL2qYaG3PTK4purHUZpu2fLzlUccosbmdtEj7rcuBUeRB7R5Ws
X-Gm-Gg: AZFdTZddfv5D/HP8SnOGXk1PvXLFOMpZkDStdRsQS6H/zq4aKFI+YzdwI6zUX54zobv
	N93iWYd7PLtKuBIXXaLoEudcjyw1slpqt7Yx8CJ+NuQSKjRbqgTwtHxrgi7oPFbw1RzKn1fMxr+
	Rm0700zFFnZUxGK89MHTe6FwTod4xH68PzrQ02mVNeIYy4mtXX1/G/yG2HiaIzwoA8K6AH4ra7F
	YYdlAt1Z0olc3fCnV5h9L+pFfKpk2FFQ009yZFvSY5dfL8qBIl0UH6dzwh3EoVdsP8CsxRQ93Lm
	IQQerQuQK6Nuz+QKmNUJ71SgBc5TkihPitaoACBnPirlWJzXGjSrT30iM5/3Xm9VVNwYN1LiupS
	4pjGDOAWhzKALPjqnFTQ41skxTRd04Pj1Q/UNTq3jzsaOLgL0FtutSBuDF/PTwEb0nS9VETi4nJ
	mxYtDMjsVMGTSRYtad6puTRU0wV46ajTBxgN9H9+zXO8Cw5Q9LDOLJrsteLVGOj3bVDXSjQX019
	txNj9brvG8EPhMob8OnxFGDAilk3LER0WYmsyEraFrX+O7F35EBzpMgNO9eqVCqkdT8dLrO6JxE
	M69NVXAcZYKXuv8xPJlXqtnlmOXOcK8zXndNiSWZwFhPl2hZ3Emti3U=
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr41731375e9.33.1796989732745;
        Fri, 11 Dec 2026 03:48:52 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm50443705e9.5.2026.12.11.03.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:48:52 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] jffs2: check the data CRC of a node in RAM, not through point()
Date: Fri, 11 Dec 2026 11:48:51 +0000
Message-ID: <20261211114851.3803152-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

check_node_data() points at the node data when the MTD supports it
and runs crc32() over the flash, which saves a kmalloc() and a copy.
That paid off while the generic crc32() read words (slice-by-8). Since
commit 5e3c1c48fac3 ("lib/crc32: remove other generic implementations")
it reads a byte at a time, and on a CPU without an arch CRC32 and an
uncached map, such as a NOR flash on a boot bus, every byte is a bus
access of its own, while jffs2_flash_read() copies a word per load.
The MTDs that can be pointed at today are cfi_cmdset_0001 (Intel NOR),
lpddr, map_ram and map_rom, and in mtd/next cfi_cmdset_0002 on maps
that set map->cached.

On an Octeon board with an 8-bit AMD NOR, with the point() support
of cfi_cmdset_0002 in mtd/next, the first lookup of a 46.6 MB file
checks the data at 2.77 MB/s through point() and at 3.37 MB/s
from a buffer (16.8 s against 13.8 s), the rate of a plain read of
the partition.

Always read the data into a buffer. MTDs that can be pointed at now
pay a kmalloc() and a copy per node, as all others already do.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: point() for cfi_cmdset_0002 is in mtd/next now; the message says
    so instead of linking the series. Sent on its own: "jffs2:
    reschedule between the data CRC checks of an inode", the former
    2/2, does not depend on it.
v1: https://lore.kernel.org/all/20261118214045.107562-1-orgads@gmail.com/

 fs/jffs2/readinode.c | 65 +++++++++++++++-----------------------------
 1 file changed, 22 insertions(+), 43 deletions(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9d..18a47b432 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -31,7 +31,7 @@
 static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info *tn)
 {
 	struct jffs2_raw_node_ref *ref = tn->fn->raw;
-	int err = 0, pointed = 0;
+	int err = 0;
 	struct jffs2_eraseblock *jeb;
 	unsigned char *buffer;
 	uint32_t crc, ofs, len;
@@ -61,48 +61,32 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 	dbg_readinode("check node at %#08x, data length %u, partial CRC %#08x, correct CRC %#08x, data starts at %#08x, start checking from %#08x - %u bytes.\n",
 		ref_offset(ref), tn->csize, tn->partial_crc, tn->data_crc, ofs - len, ofs, len);
 
-#ifndef __ECOS
-	/* TODO: instead, incapsulate point() stuff to jffs2_flash_read(),
-	 * adding and jffs2_flash_read_end() interface. */
-	err = mtd_point(c->mtd, ofs, len, &retlen, (void **)&buffer, NULL);
-	if (!err && retlen < len) {
-		JFFS2_WARNING("MTD point returned len too short: %zu instead of %u.\n", retlen, tn->csize);
-		mtd_unpoint(c->mtd, ofs, retlen);
-	} else if (err) {
-		if (err != -EOPNOTSUPP)
-			JFFS2_WARNING("MTD point failed: error code %d.\n", err);
-	} else
-		pointed = 1; /* successfully pointed to device */
-#endif
-
-	if (!pointed) {
-		buffer = kmalloc(len, GFP_KERNEL);
-		if (unlikely(!buffer))
-			return -ENOMEM;
+	/*
+	 * Read the data into RAM even when the flash can be pointed at:
+	 * the generic crc32() goes through it a byte at a time, and on an
+	 * uncached map each byte is a bus access of its own, while the
+	 * read copies a word per load.
+	 */
+	buffer = kmalloc(len, GFP_KERNEL);
+	if (unlikely(!buffer))
+		return -ENOMEM;
 
-		/* TODO: this is very frequent pattern, make it a separate
-		 * routine */
-		err = jffs2_flash_read(c, ofs, len, &retlen, buffer);
-		if (err) {
-			JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ofs, err);
-			goto free_out;
-		}
+	/* TODO: this is very frequent pattern, make it a separate routine */
+	err = jffs2_flash_read(c, ofs, len, &retlen, buffer);
+	if (err) {
+		JFFS2_ERROR("can not read %d bytes from 0x%08x, error code: %d.\n", len, ofs, err);
+		goto free_out;
+	}
 
-		if (retlen != len) {
-			JFFS2_ERROR("short read at %#08x: %zd instead of %d.\n", ofs, retlen, len);
-			err = -EIO;
-			goto free_out;
-		}
+	if (retlen != len) {
+		JFFS2_ERROR("short read at %#08x: %zd instead of %d.\n", ofs, retlen, len);
+		err = -EIO;
+		goto free_out;
 	}
 
 	/* Continue calculating CRC */
 	crc = crc32(tn->partial_crc, buffer, len);
-	if(!pointed)
-		kfree(buffer);
-#ifndef __ECOS
-	else
-		mtd_unpoint(c->mtd, ofs, len);
-#endif
+	kfree(buffer);
 
 	if (crc != tn->data_crc) {
 		JFFS2_NOTICE("wrong data CRC in data node at 0x%08x: read %#08x, calculated %#08x.\n",
@@ -133,12 +117,7 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 	return 0;
 
 free_out:
-	if(!pointed)
-		kfree(buffer);
-#ifndef __ECOS
-	else
-		mtd_unpoint(c->mtd, ofs, len);
-#endif
+	kfree(buffer);
 	return err;
 }
 
-- 
2.53.0

