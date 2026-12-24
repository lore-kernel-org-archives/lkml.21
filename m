Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117276;
	b=ND3tg2b8XflzBehipRuFHUx56lpxHx8BIqlJ+bZUu01KDao/qiQbbTLvKQC6TxF7M724
	 v4aX+clC7AiTnst/9bMLC9dbo+rSe2QMAdQ6L1AqGAEgbVRCYsS983ZVqSkVwfQi5ua4A
	 2ww0S7qkNM1w0lLgR/tmlfiqByXkxSmM8sYohgqb3YZRrbPCKzIm3PbhzAOj+Kk3zILmX
	 zYHbwqXWN5NPiInCBM2xqWoKmc8MP/+O8OMhZHnEm9BumtUqi6bCNAZq031IIbmVfMmdh
	 mkkCjeV1nJzvdmUx4YA9uIDDrJu8SJeSFdgJ1yy57b9odTgAZxH6Aky+biow6bFf6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117276;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGaUhn8I4qdFoKtPYae6pxKpe3BZVFQN2RNt3hPO+Cg=;
	b=fVAZVWp2biAWe/UJgoohelx/hjfJufXDzkr2+JvJpTlVeWFSeqwvl+2iRpgMWN5bVlM1
	 /GhnpzJQ2mtBrG46dYRf6khi8YFqjSFX99ljDJz5DHgML2EztMzW11dEd3xSQvFSe7yXB
	 sYq0Klms7e1MA4XfwRMGcBkDtILm10R7k9uKjn3iEHXifxA+gyB9poTy4NVYt3+bGVXff
	 rR+0Xd9rSUFMjp1/7/pBUe0f2h7LUJROdRvYDmeB7hb8DL80dXOObcU/Vjbd/q1SGXnPQ
	 0A8GH8Nh8n2LAkQ5ZSekXcPHQejb8rnK+J5Dp8plzzg+Z7E80BJwBRO93kxfoWhaOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=SDpHEwQZ;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFCD606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFCD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=SDpHEwQZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798117273; x=1798376473;
	bh=mGaUhn8I4qdFoKtPYae6pxKpe3BZVFQN2RNt3hPO+Cg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SDpHEwQZiOYfuxOLVmA0blfZe2vhu5LrHHq2a0B2BjSHsRPm2tJQY40APrxkwDFuV
	 i/hR1O3or5742e+z0M+rfZhFRdJIXE8WDHh9xSXBlYfamDZK8y5XnExzqT4PW7OT+q
	 wARmkalJxNFiw3WDIqv9SBRjFqq13rwnu3EeMxgCBj3JkAhMlOCsMpM4kdPk77FoMT
	 7y5tCROOGVz5LxMRcMVsm4g2PhI/aJ0gwbEQ3xPasNxND02xOtokNkxFrUccIve/iF
	 W2OyhFCUhMKIn4FvZOsyGUIBm9FA1Hh8K+YaVVVC2uWwEN7FVkIQWcW8Wfphc1OO43
	 iwYiULRGCzaCw==
X-Pm-Submission-Id: 4jw8BH19LMz2ScWV
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	David Sterba <dsterba@suse.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] block: fix the zone capacity helper for a smaller last zone
Date: Thu, 24 Dec 2026 13:00:59 +0000
Message-ID: <20261224130101.599720-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224130101.599720-1-mc@raidlab.org>
References: <20261224130101.599720-1-mc@raidlab.org>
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

The condition in disk_zone_capacity() for checking if a sector is in the
last zone does not work in case the last zone is smaller than the rest.

  if (sector + zone_sectors >= get_capacity(disk))
          return disk->last_zone_capacity;
  return disk->zone_capacity;

Example:

  A         B (last)
  |-16 MiB-||-8 MiB-|

With an offset of 15 MiB into A, it returns B's capacity: 15 + 16 >= 24.

Currently, the only caller is btrfs, which calls it only with the start
of a zone. Therefore this issue had no effect.

Distinguish the zones by their zone number.

Fixes: c1a79b1a5836 ("block: introduce zone capacity helper")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 include/linux/blkdev.h | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index a0aa17a59cd2..bcf9b8ac8991 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -945,11 +945,9 @@ bool blk_zone_plug_bio(struct bio *bio, unsigned int nr_segs);
 static inline unsigned int disk_zone_capacity(struct gendisk *disk,
 					      sector_t sector)
 {
-	sector_t zone_sectors = disk->queue->limits.chunk_sectors;
-
-	if (sector + zone_sectors >= get_capacity(disk))
-		return disk->last_zone_capacity;
-	return disk->zone_capacity;
+	if (disk_zone_no(disk, sector) < disk->nr_zones - 1)
+		return disk->zone_capacity;
+	return disk->last_zone_capacity;
 }
 
 bool disk_zone_is_offline(struct gendisk *disk, sector_t sector);
-- 
2.53.0

