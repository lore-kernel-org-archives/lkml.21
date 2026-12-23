Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060531;
	b=y4mOMSpMJT0OGcof+g9jBY+S9tK6FZc99iBsFCNksb1AXv2Ms9ZPx7j/AHATr4sc8LqZ
	 bP67auD1xexwNpXQ1o5bnHxKuCouNBgn3YGOC7aVX0CouXbNiE5r5H3oUQyxXdHCdzmyA
	 x6PNt8Lncdbkr01IzyeV1XIb682ey0+fR5R05CDLFvC1fGGgS9otc69oUtJceU4yWAafJ
	 VHctPC3+1rzIM8YlueWrgITCBW4Gl/SlvCVXb2RpUQWK4nx/F1EAkZkZpN7G0EzIgFj6q
	 CE3LDhoWQZcdJQ7YMsIs0bVcVS+xPNHmT8nz/bqJK+Ysxpa2/jVsZWxrqhYmJlnfIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060531;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxX7/7kUwInIXilV+ggSfxm/2T8km3/ifvPARUORKFw=;
	b=yEMFQz1S7BzehyhjbFlqsfaAk2Z+ZxzKRKwSdtQqM+/9MJE+HitU76akoBqkkt+4aW8y
	 ZEWzDnCsZdJDAjnFai7DKRj5Zf07hVgZoChRKG290/pHlJYdyLbpry0YKjDV2LS53Zrs+
	 0yOQnNAqHr7L27whCdALrk0NehC20eXIwQPcvJC6FHqbvHXdvCuy0SxzSdgvp4tFpJoPm
	 UVGuu4Wc3Za4zdW6tkHf2v1KPBIJBr1P2OXHgxQ2mLgPEWLB8MzbGWhDqGBtyIy1OuAG+
	 W4wUV9JRxFSB2j5RT9/gCXExH54Sbibi6TzsPxLaqkSsaFRaNleFXw7rT+2xSJZkFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dNRRJ4YI;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C132606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C132606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dNRRJ4YI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798060528; x=1798319728;
	bh=GxX7/7kUwInIXilV+ggSfxm/2T8km3/ifvPARUORKFw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dNRRJ4YIRUb87GuYAa9Y3Ul5gsU0eRu2+Vuk1lxtkiGCs4rZ7WMobYmo2Up+4sNoq
	 O3FtAmIj/rjPqYW4IzjU6rAYcnIMKBPc4O5hyW+sqAHZQlpnoo7QzZGZpSao0m8JVQ
	 xVa2/Jh546wsBx2gn/wBOhzEX6WzHe6/dFwhscIz/3zrIEFyPq9o7bQD6HoLTYOWqb
	 CP4pH2C2zray4fE6CgsVYG45FxNmkkTRJD+Sn6wut6UA/TPavallomWwPoHIabDNxj
	 Yd6BqaS4W8wU38BJ3qD2N4weNOtlgwZZsSevlJA7FepffdzTeqldW/hAg6jMpu8JBG
	 OcsbwAiQ2PndA==
X-Pm-Submission-Id: 4jvlC13gjQz1DDLf
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] block: reject writes past the zone capacity before plugging the zone
Date: Wed, 23 Dec 2026 21:15:15 +0000
Message-ID: <20261223211516.2422186-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223211516.2422186-1-mc@raidlab.org>
References: <20261223211516.2422186-1-mc@raidlab.org>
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

A new zone write plug takes its write pointer offset from the first
write to the zone. If this write starts past the zone capacity, the plug
gets a wrong offset and the zone looks full. This write and all later
writes to the zone fail.

If zoned_qd1_writes is enabled, a report zones does not correct the
offset, because the rejected write does not set
BLK_ZONE_WPLUG_NEED_WP_UPDATE. The zone then stays unusable until it is
reset. The same happens if the zone only gets REQ_NOWAIT writes.

A write past the zone capacity always fails. Reject it before getting a
zone write plug.

Fixes: fe0418eb9bd6 ("block: Prevent potential deadlocks in zone write plug error recovery")
Suggested-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 block/blk-zoned.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..df5eb3ec26d1 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -1609,6 +1609,7 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 {
 	struct gendisk *disk = bio->bi_bdev->bd_disk;
 	sector_t sector = bio->bi_iter.bi_sector;
+	sector_t offset = bio_offset_from_zone_start(bio);
 	struct blk_zone_wplug *zwplug;
 	gfp_t gfp_mask = GFP_NOIO;
 	unsigned long flags;
@@ -1636,6 +1637,16 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 		return false;
 	}
 
+	/*
+	 * A new zone write plug takes its write pointer offset from the first
+	 * BIO. So fail a BIO that starts past the zone capacity before getting
+	 * a plug.
+	 */
+	if (offset >= disk_zone_capacity(disk, sector - offset)) {
+		bio_io_error(bio);
+		return true;
+	}
+
 	if (bio->bi_opf & REQ_NOWAIT)
 		gfp_mask = GFP_NOWAIT;
 
-- 
2.53.0

