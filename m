Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596562;
	b=pqp3SOHTZZ8umYvJhbSxOLA8Qy9fy54fSRxvzneE/xSi5tW13nfHJl2TuVO1rlCm8kNm
	 NkNTtJODDZFhzNG57PA0NSu8xAAzM4rsU20KFu3XUq+235vRF8r4kR7mtpEy6Qw5a8x/n
	 MGQGTd2tpqkURk3zEkRO3UbTVIXgFqaQbK9gaBXK5wGktk2E+mbO/Ta36U+U6gCLF5c+t
	 IwnsdDTH3K5w/L15NAsrB6h/qTP2RdTHOhaIpR7xEJIKeNMXOm8kZTkweZ6WUiDUJbd93
	 FQfIC9wHZyqz6VYwNIK4MwzVqHYdJnK+3lRqG6LaIxfecUCRz572DKFza5Ff9gYAJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3spo/+OpAbmURqP+XCoZv/Ybl5omV5fv1PLOIfFRwo=;
	b=1x2Hjuo6lNnbdcFVnu6fNVOcc+lKl9OfszwYCq/+Iq0DaWaidlltrDb/YSJ97TgTF5Ew
	 af5QzZHXGs+omV6QGHxrDzhH5s/A9t2YwFgyAZ8RufsYQHKMQ/prLnwyE9t0Cyf6SGk84
	 cPiL77XJdM8ElwNAVS1DU2RC903SPFHEqY9UGC2StyKINsG175LUqW12cpYdtweg3RA+g
	 QMXU/uQF+gqXuouaILu1OPIPQ6vSOYyuHDTOB4Chw6PUPdT9/ksRfmv31QBNj6pgUOJ7I
	 Ybgpray/AwmlBTuYJm0ay0054IQ+htTGBPgorLGclH4FX1pZOo1CXVOjCewnQ2bO+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPL9Fuvn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC41E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPL9Fuvn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9581F1F000D9;
	Fri, 18 Dec 2026 12:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596562;
	bh=w3spo/+OpAbmURqP+XCoZv/Ybl5omV5fv1PLOIfFRwo=;
	h=From:To:Cc:Subject:Date;
	b=hPL9Fuvn/R4uFgOwXf5d6lJBZbBpq54CD0KVMf8X1dEkMDpyWbB2RtbY7pxrkPcg7
	 jP6JREGrQ45KKdWB9dcKQTGchUEg26LdUYq4mJqNBFocq+8jS9hMeqJGLRbpyY5acp
	 9TH81PKLoLWYxp238OSYIMHS7tcy0dJcJseJZ0Tyd5+dSEcskjBtj6zIV+TqoXAzFW
	 83aLwQuzQW3jZxzM20IklNZUBPxtNgKfcUh2iooQnzaZxgOWCfs/lN3daP8swpn35m
	 GeIeTMn2EIK1O6ufFjyerklspc/hmNHDM4DPUyZxKmIP4SzGg/PTRaxMDTAOdxlHz3
	 zh9eH22w4+oZw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] f2fs: remove invalid error path in __write_node_folio()
Date: Fri, 18 Dec 2026 12:22:34 +0000
Message-ID: <20261218122233.2894155-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

From: Chao Yu <chao@kernel.org>

nat.blkaddr will be NULL_ADDR in truncate path, in race condition,
before __write_node_folio(), we should have checked folio->mapping
to make sure the node folio was not truncated, replace the error
handling w/ f2fs_bug_on() to catch impossible case.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..960785d31fdd 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1826,16 +1826,8 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
 
 	f2fs_down_read_trace(&sbi->node_write, &lc);
 
-	/* This cache is already truncated */
-	if (unlikely(ni.blk_addr == NULL_ADDR)) {
-		f2fs_cache_clear_uptodate(entry);
-		f2fs_cache_update_tag(entry, F2FS_CACHE_TAG_DIRTY,
-					F2FS_CACHE_TAG_NONE);
-		dec_cache_count(entry->cache->sbi, F2FS_DIRTY_NODES);
-		f2fs_up_read_trace(&sbi->node_write, &lc);
-		f2fs_unlock_cache(entry);
-		return true;
-	}
+	/* NAT entry should never be NULL_ADDR at here */
+	f2fs_bug_on(sbi, ni.blk_addr == NULL_ADDR);
 
 	if (__is_valid_data_blkaddr(ni.blk_addr) &&
 		!f2fs_is_valid_blkaddr(sbi, ni.blk_addr,
-- 
2.49.0

