Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091768;
	b=cu30+9aXrPgg5SkUzfm61pH++/XgUNeWUJmMEHJVhEaAgESNyWBJUl47qgUxgB9UKrgw
	 6VX5zed3EYwaKJRVgLvsAlAy41CxYT61OIvpZ9cOtJdx0zQQML3OnOKUC3ccZVvJiL+CJ
	 gYRyorz/aJA1W6/K6h6nQ0MGKQaSmgjl+O5npxDhjqIJOa63VPTz/P72CxfLkLWL3yOQ7
	 5MUt8YdLA2VH4op8ntlGU6Lq9tlVZNpucIKwGfQ82ClHENVW4KuUruRUM2+JSSlvwbCUg
	 ldJ62A5hkd6MgosQOUVv6+umzyw4h9rugXZVr7Up7xUWG7CcFTUsOLe3c2UQYEP55sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RrpZIP6P4itk+1dQ1UqPIQVmcmQ4x+djJhGnPsWIWlE=;
	b=JTlWc+B6u7vzDcsLCZEzA3UeDmmDOf4dTepxAtxdZMFYQAWQa8ad/+tmE2lKBCDH4jpe
	 5U6PUEV/uoqwlxzUymaZsnlaJ+en6PqRdvn6PR5DBFUzEv0R94qF5tSmhrnNXaqwBImuE
	 LwTgllblEOjQxo1uvcbBXlEjtpa/Y6xUYOfHlSlNXyZ+D+glF6asscL9HQ6QPLx2a9vQX
	 I8G9XQpM/utG4ZBT3+YOUYeEGX9IgsK+EdsRue9rJ6a5Cng6P27rMscXOqkqdHOqwC1ad
	 pdbnPcjtA/VE4jEBLacFzAFMn1MqL9fqIpE6WhWam5v6uq2RV+5VtPHROCn0RfK5KmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eViry2TK;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B44606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eViry2TK
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so8510735e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091766; x=1797696566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RrpZIP6P4itk+1dQ1UqPIQVmcmQ4x+djJhGnPsWIWlE=;
        b=eViry2TKbIpK0ZAzq0yFZLGcqBxEKDwVszpPpMZyIK+tB4lBFHF36yVnLdWsnTUYIS
         z6G5QntKaEDNhfsfk+f4qCGeCtuyumedVwnVG9epQoJD/whniQGlTXmnwWgxkVGYiNoz
         U5EElxNSORLz+LoYV9+pBk3JkAy/gDvHoGNsn0uMVaSaw3GuyBouIRAxOoNSnV9xY0er
         IDNu0huGu4qiyueUiw3bv1+VQEd8ISgh/4l/05NwgfuJS2D8e1dC8UqtKg96O3CG0tgD
         RHXWO1H7qEYH/MyZlQDi/i73SY5Gafrz3NsLVSE2tmcbbtYgf9LKzQXrhB3Tt3Scy/wJ
         IleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091766; x=1797696566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RrpZIP6P4itk+1dQ1UqPIQVmcmQ4x+djJhGnPsWIWlE=;
        b=2YqrpP9ATw2uZjGC/g8twnR8K+Ms1N/aaLt0NnSdib86WGb0JEXgBLdzWGLUG4zGuA
         EIUKeMk2pO3ane04KZqF3yG15GTuyf8P+QsXzCdn7eL3CxJYOuZ7aACyG7pp4JHfrbH/
         bPDQ4ph7h0BqL9RGBwmi5NrNY3hiwO2yoA8d9EQC46H4LKEHTag7mqq6Mgs20I8urbzr
         cvrBXYNE1boQYlAseF7KIRUcw0Ct4Bc/1YPKDYfWPiRUqdpbcg/3vG8QL0iAQ0g5tbjs
         zIO5EsFe0XW27WZ1S1XKrG5ofdD+BnP83e2wlrsY8DijULENWDLa8hcHopF8SW/keGdP
         SY0w==
X-Forwarded-Encrypted: i=1; AL+hErHSIGHCnLL24U2ewo0cWNjXlCu+CEhzZM/d/oX8UDIzbL0zM0FEaczgKLKfXgSdFmj6E2J8mJWN3Wbw82U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kb5QwXWCkVax+ZVaro03x2tfLEj4CQxI90WzenQW2XtMCvn9q
	8q49Qo5yIeoqkY32DpYkMP+P6rWjCpXWqckKh/QETGRbLgoG7O8Flr48
X-Gm-Gg: AZFdTZffHeM6+YGmmn+lWx2U5m/jjctpcZb/Ye7NRY0J9xbXVmXSMyDSRmHwN+xbfrB
	v2rKmoIfcZsSKqzqmAegDqjO8lrWrpiE4LRMUf8RisO01WO72Y64YBaMaRgQSMegZNkRg5gT8nM
	wwcRouurBDvEGkgKouE4EYnKKaTOty2WdEC+ZdMaNTKvbwRcoYmbRmqElAI+8aIx0mUAJODZag2
	r7jGkZH+vbGSeiGUXMmzBihbJCnqfr5Gj0Mgeh/IlPOsJ9pSdMfnepVFQFcJRQNFg+xe+Hobvdk
	QyfS6a0Ki6NsoOFo9djoas3WfcEARetvQZv1z+VVMGiCpuzJksQUoMR1Stk686++RoyrkWG7DJY
	hQPksL8hVuiTGkznA1V6j43SBXp58PkSwDZZCALdeMST/ElhaRgXMo9YTXwpPoOYm4L7pfin9gx
	sv1HEaOOu3lcOBIcD53ARNy4NM6PPMXtwzssAF0jERKyhOtCXAjhJ1rPNGXzJaKZXCOruvQ6BCg
	xNDm9m/48Xrcdi5r4jOtsjS7SEEF6J38Pyq0scj5QlHhJfoaNva0dus6EipDu1EF31REaEOuPD+
	D13dzLo1nggJnfzlb/LneWAICxPNMu2T8ifB5UhM+wMNVZLa1bf5xQ==
X-Received: by 2002:a05:600c:3b86:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bc34ce4b4cmr42262465e9.2.1797091765900;
        Sat, 12 Dec 2026 08:09:25 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79951sm13374683f8f.21.2026.12.12.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:09:25 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v3] jffs2: check the data CRC of a node in RAM, not through point()
Date: Sat, 12 Dec 2026 16:09:22 +0000
Message-ID: <20261212160922.141565-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211114851.3803152-1-orgads@gmail.com>
References: <20261211114851.3803152-1-orgads@gmail.com>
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
Besides RAM-backed MTDs (map_ram, mtdram, phram, slram, pmc551,
uclinux), point() is supported by cfi_cmdset_0001 (Intel NOR), lpddr
and map_rom, and in mtd/next by cfi_cmdset_0002 on maps that set
map->cached.

On an Octeon board with an 8-bit AMD NOR, with the point() support
of cfi_cmdset_0002 in mtd/next and the Octeon map setting map->cached
in mips-next, the first lookup of a 46.6 MB file
checks the data at 2.77 MB/s through point() and at 3.37 MB/s
from a buffer (16.8 s against 13.8 s), the rate of a plain read of
the partition.

Always read the data into a buffer. MTDs that can be pointed at now
pay a kmalloc() and a copy per node, as all others already do.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v3: commit message only: list the RAM-backed MTDs too, and say the
    Octeon numbers need the mips-next map->cached patch (sashiko):
    https://lore.kernel.org/all/sashiko-outbox-263333@kernel.org/
v2: https://lore.kernel.org/all/20261211114851.3803152-1-orgads@gmail.com/
    point() for cfi_cmdset_0002 is in mtd/next now; the message says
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

