Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227190;
	b=OiMQ7NPehBQ5P8IYl/2FGJwXlACF2zGNhFjcPOBlB3YiNu7TFZJzTqyM686xIKltxWgw
	 R5cHaarIQuLDUkBH/EUnLzk49KNXWjRBJKSvMgupY4H5sQ6oFiK/bFPqfSPTWIteH5xSY
	 be5fYoWaxAo2f7ea+LMS3Jh4S2poecSXr+UoVh+PEh0Sk7yhKgxRLCV0/zIG/A9H3/gHz
	 1bnnrTVts7OiH9quodxtY65taIsYkZwwPBt+qGYJh4c0vvYWFAP0Mno8H81j7gKFbiltP
	 2klVgNJlvFNUWGOmBuTv2QxXWEq9YOCW60MNW5deFUWl+WClugNYXgNL6SaLLWS3jYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
	b=3jpY1uBK+O7NwV4S4okgIKke1xdE7NaDt198tM5pfiQ0JRJA8EUatIq/4LZBykBTh0jU
	 YNO5B/p2iWhXqjdb9i0/Zp3kwfpVk9pxBvYQYGmvzdxF8/620wE5sZbeBgvA2CGmtbdUo
	 BgI+iyH2Z8wxUwd+C5iggqfJBM1QZGr/hHM1ONGqQqT1tRzBsDHTiAQiDE2KmjtFrWZ+w
	 G4+iLtzhzw+YUT3N2WvCywnQHs7yCpugdmb86RE6L3dbms4y/aIb6ctvMCq3rcpwOuty8
	 V3CUrBTXYAaUGeLuQSfP62P7IHaM5UjixBI2SI8L0VD2mF7sZDFfdYHXgzwsLqylVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9A0606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4636592eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227189; x=1798831989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=d5SNZDgwXFCcrnQYYFwMDgIJhcXsANMOE6HvTDV8YDWj/bme+uZihF1izbADm6WMux
         beia+yFYKU2+qqlcXA3fQFpAzu6SOrk3ZYE4wLMniEt16sHQkpGaGSwXuY0d0gPApN5L
         dJLBPWiBqR6nbEfRrcDog0WbnycGev26vwVo5tl3dcy631xD0YP5PffKSf+tFJWkQYNK
         87W0LCXlF0VMfpEzMNVFG4zGnQlG0faYTKfrWapU7tsr+UNXGJaHBBIthpaFiXdQP/5J
         ngbPwgJ6Xn2zwxoKvmYKZ+5gqgpZL3+ly1zPpRJPOjMIoxYISw3fSKCZZ+HkSuhjKAvO
         7zfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227189; x=1798831989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=VsGv7sJ5K2J96spec3ihYDFuunbUcqzdD3HzAkuVH76o8IQH08glYzyJjSPq5aCX9v
         yJd6sbyo6SAeuxDKJDlu81+608cPEYSIjpGGhcqaGwzsCQKEOC3dKxt+QpmoCwheghmn
         VB/a9IvDcTIaG9TQbU6ueMiDDXv4Kbfwo3GyMdYS+aw+93APyD5JzVtZ/jpTPOOL3Erv
         +pZuz++yIP62FVJvO8p4ZzSYOsupL+lEJMnPbdYkpRcb5KBWq5hSSuk32hwnE8DC4Nnw
         QVavxQYAeoBP1BBelTQygBbEuAkqIJPAwnXddhJRM811fVDbstzPoptktSmGY20PvkGA
         SdbA==
X-Forwarded-Encrypted: i=1; AL+hErFwCw3zJQorsnHLkfqJ4vymEjhpr97Av5u1EXV/dzieaqYNpsA4F3lljHUsyzeAay+VGJwGDCZrt7VePlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1J64sjwrGb11cIXXvdm9ajnmxZnSk4h5lvN1sp74VIw8k8goY
	D8ROJ4EDH6p0ep6kuz/NHcM/Ss8SkUlssh+6wD/9u6Pd1gVJX4mst44=
X-Gm-Gg: AZFdTZcrEOS/Xx44x1Xx+ZwNI4aMxBh6C8udGYeq1jilQMkgXlCjwrgSB6jWvb1c4Ym
	ayvJZ6RIz1eRcrRcw2fZIY/C03feMNI9hS8LuOFVs5kH0sjQkcfX6p2K2yu1Nm1Pq2ZwoN/0yeP
	EYS9RDmUj3eClMATWGcpB5XwRUzk71jr7NhAFKoeVA92XzJqX7ZbXOuucVk1uZk3Uzkjys/Ghv+
	PQ0bbIskKJA/CGaGUWAGUcBY70zHECtq/QZzsqU6AzVbTC/CivXbsAWnIKoMIXdDuz4Q5UpvjSv
	w2ma3yvuVIYaMQbYR9MCLH+7iRg0NeqA9gznAkAV1GH0WFqigwTe0ArhPdi1J4WLR7hxpPHt6PG
	dg7mdTs4JHDmFHKBaVPgCTbvvco2fhFfeRyJAG6NjnxqD5eQcs21+Y68q9BnCdbwVpgPA3A4xP6
	e0YywlN7+N7eP3KY7lGW4r9+4DMHoYqlegx1FPNlB9l3VdAJjxmD35imqGb6JVFCMJ/u2l98/kU
	I8F/mzITGeKwj3mX6QbgOry/Y5cuLMlAS5kVmO/o26ytwpRDocImYV2xsp4VC5Nury2O/cpRVsJ
	nEwHRg6QtXmN3eyN/Vsx/rO70NADtabdclNoeyjA/n2YxHa7YTqnpN5or8tvMp1fKkdO79a2zy7
	4HC6jwMx7UpWC
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr17856755eec.24.1798227188892;
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm16488229eec.7.2026.12.25.11.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()
Date: Sat, 26 Dec 2026 04:33:03 +0900
Message-ID: <20261225193303.970026-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__map_depth() uses sb->map_nr to find the last word and returns
sb->depth - (index << sb->shift) for it. sbitmap_resize() updates the two
fields one after the other, and scsi_change_queue_depth() and kyber call
it while bits are being allocated. When the bitmap shrinks, __map_depth()
can see the old map_nr together with the new depth. The subtraction then
wraps and the callers treat the word as almost 4G bits long.

With a scsi_debug disk, root switching queue_depth between 192 and 1 and
uid 1000 reading device_busy from sysfs:

  BUG: KASAN: slab-out-of-bounds in __bitmap_weight+0xc1/0xe0
  Read of size 8 at addr ffff88810166d300 by task exploit/76
  Call Trace:
   __bitmap_weight+0xc1/0xe0
   __sbitmap_weight+0xa7/0x1d0
   sbitmap_weight+0x18/0x30
   sdev_show_device_busy+0x18/0x40

If the last word is full, sbitmap_get() can also return a bit behind the
end of the map, and freeing that bit writes out of bounds. With uid 1000
reading from the disk instead:

  BUG: KASAN: slab-out-of-bounds in scsi_device_unbusy+0x171/0x310
  Write of size 8 at addr ffff8881016bb340 by task exploit/113

The per-word depth that was removed in the commit below was never larger
than a word. Calculate the depth from sb->depth alone, limit it to the
size of a word and return 0 for words behind the end. Both tests run
without a report after this change. I have not tested kyber.

Found with an LLM-assisted code audit.

Fixes: 3301bc53358a ("lib/sbitmap: kill 'depth' from sbitmap_word")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 include/linux/sbitmap.h | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index c06c4bd..b3a7425 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -173,9 +173,16 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 /* sbitmap internal helper */
 static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 {
-	if (index == sb->map_nr - 1)
-		return sb->depth - (index << sb->shift);
-	return 1U << sb->shift;
+	unsigned int start = index << sb->shift;
+	unsigned int depth = READ_ONCE(sb->depth);
+
+	/*
+	 * sbitmap_resize() can run at the same time, so @index may already be
+	 * past the end of the bitmap.
+	 */
+	if (depth <= start)
+		return 0;
+	return min(depth - start, 1U << sb->shift);
 }
 
 /**
-- 
2.43.0

