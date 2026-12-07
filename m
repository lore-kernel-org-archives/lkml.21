Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665363;
	b=JPLxFsobpdX1IB3c2bai0yNxeG9ZJ/YXJcl9O3skHVgwCm1l1L5PixfjwCqCoggsX33O
	 DySqeenSFztzm5Bc7uEQdk7srybI7YhpaY4rqWnyu5fypE2UQd23wcYUahn/LwrRmr98B
	 ImGUsljOWcseND4780ohmaK/yCTVqeINhuNQop8logToEphrSukCTYs1jtGcf98gMPToM
	 iqQ3Zw5aC7fvzj2vUAUpcs3XSVcWTqr930BC2ki4zRHjTDODmxwG+/GCwH7es6v2HIBVF
	 NcWSMP/+dNDeNZhiEW8It0adpXBcG2XQ6oP+7vt5BBbli3mbArdD43ZFXClkxdvo9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
	b=RjZPXwkb7i22doa9ka1RK+H2a5wCIQmJpCwAQVIqvEMGjZOfN3w9lp6M9AWAPeKJmamU
	 uwVkF6Dhz/Fk3XX5KnUKQBtEgi4qKyK5ro82VmtBXMFdyazw1kOeNovHX7+jS4vwJTSvp
	 5GCLR45rWjud9H+y6WzKCSOZkoFLcybdr/+IvqeFs4xUWLw52HwPtPqAlQk03mPd8zANA
	 CfBCCSODE9myBa/mNA2EipmEXdtcXAkKgxQFSbQqMlSEXMrR7zSUUa4UJgdflf723D/dW
	 e+kpyRD/irB4jlhV+asotElz3ZuSbb4HwWGPA5P6olJRgRupITGfpWNkjLMXnoS+0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QqdhxNuv;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF558606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF558606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QqdhxNuv
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so5084782eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796665361; x=1797270161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
        b=QqdhxNuvPKTiTnU5MEvm2SbYFmcsYrtkd9fXmPN9b0QDlQ6JYzJA8uiQCECfvH05iy
         yTIysqCLTVnapJksf5LI70ubMLbDcQwfes4f3HYvWviX89YBrie6G3TfzwAlHVGDJt4z
         t5D2b2EJJupB730BGjdzxsklgfiuMfTFMiItI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665361; x=1797270161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
        b=kWOgOrhQaieBG49u4Jjq7gRLUuIPBUR+vJXAgzXXWw5F90i/aYtWgLLNbL2wzFIKeE
         SCaqTGXlYFBDQVlnUWOSe2uFp9iBx6fURkdkBFMq9qudWdLw56cVAlDW7Mqeq3cZ0svE
         qe8SisjfrYKc2bcX+Hyp8Ji2ltzrYdRkJiXK1dW+n0dPDBGScfez3JXh82v68lGhnEND
         uw46fua63Tf3AOxn4r7189p6wpX+6RhpBt0FFkoRUDUFPDCmS6hfTCtt4eKZox/gj5he
         ynFyEKIKGSBWShNyU1iNX5T4DVhmC3putNA0WGZlmEqV4gkH1UHi6CXW8Q08rr5bRt0Y
         JhKg==
X-Forwarded-Encrypted: i=1; AL+hErGaKxFRikcuwg/Rii7y6Xb8Q9iKIROGF3tvJ776oPKnG2yBoAOaNWA36Dj+hX3Eh/VBGRRjniuScpDVEHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmbgxoZ3pYD4vAB7KCdaKcLAF0joA/LKZCJrChPUly6io6/ufT
	JxuxtsrpG3L3Rdt/dj37a5dvDC+/RKxjC1sS9bCbwA3BVhkMcxel3OmAQSTfW5MQvaj/p8C5bOO
	NcS7PW0YPSg==
X-Gm-Gg: AZFdTZecjL/ubUVd0NvgsmPf8/Zvf+DN2dC6SitDl58gvcppW+hRRREF85T8k1YllqJ
	pp+PL3sFOC6L4aWe9nVfIQDQOehT8soW2yCSkS3ZPr3h3faLt+23LuEeVKWNKvqv22y99jwLsVn
	AapbRO5VnaRrlqokghkiId3kUn0+vRCpVukBNrZ/+86Ahe2EoO90U6UcqIpApfrjJzX7VLgFNae
	fthnn/RAyy3DifUAeRuppl+CXY47GXPSXThCxHXDFOybHYtzuOGvt3wdMnYgP2NKjExi0qYCZ2b
	C0sKuVy86VjK1hrF2ab4JMulr8GRS1LXJ7Yg2+7Ei546OzwmdJKpBKm84oj+I+bg6h55QL6hOnr
	ixttVVY7VnZoVoQEMwh5HWsZV2JUAgq1Lld94VD3l/BvNX9wwe35cOm/l06Xxhf1h2ttjjFCbtx
	V2NgVXsiLvhZ7JV7ft+jNrwkT/UYDpwG2uJ/NqczEVSToKocvv+6DmM5kJuDaz2Fyi5aO2nkBPD
	4WvYIjbFMH6tZWDnxaBrH4fvld9WO1NJYi+Ihv4CIXi6SnnlY+SG+IIKdHWUHRMBbr4qGbRmeuE
	5ij6TRgSSMRqIMOlo8unDYNe6u66M4T+GcBqu2uF8DXkI4Khau00ULyJwpEHwKZMemUiv2gbQqG
	MuJaocJP9qusyacLAHMwwAHAtaL3/vIfECs17NE9SkBakZbi7tIB3fWMi6O3/bMOa
X-Received: by 2002:a05:7300:ac90:b0:387:4916:5f47 with SMTP id 5a478bee46e88-387521443ddmr13064647eec.30.1796665360813;
        Mon, 07 Dec 2026 09:42:40 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm41159611eec.29.2026.12.07.09.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:42:40 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Omar Sandoval <osandov@fb.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] btrfs: free-space-tree: reject items past the block group on conversion
Date: Mon,  7 Dec 2026 23:12:35 +0530
Message-Id: <20261207174235.2950703-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

btrfs_convert_free_space_to_extents() copies every bitmap item into a
bitmap sized for the block group, and btrfs_convert_free_space_to_bitmaps()
sets every extent item's bits in one.  Both check that the item ends
inside the block group only with ASSERT().  The tree-checker compares a
free space key with the block group's FREE_SPACE_INFO only when that is
the previous item, and the loaders' validate_free_space_key() only fails
the caching: freeing an extent of that block group still updates and
converts its free space tree.  With a crafted image whose second bitmap
item runs 64 MiB past its 128 MiB block group, the first free there
copies the item past the bitmap during mount:

  BUG: KASAN: slab-out-of-bounds in read_extent_buffer+0x270/0x2c0
  Write of size 2064 at addr ffff888048cdc800 by task poc/9457
   read_extent_buffer (fs/btrfs/extent_io.c:4461)
   btrfs_convert_free_space_to_extents (fs/btrfs/free-space-tree.c:409)
   update_free_space_extent_count (fs/btrfs/free-space-tree.c:513)
   modify_free_space_bitmap (fs/btrfs/free-space-tree.c:713)
   btrfs_add_to_free_space_tree (fs/btrfs/free-space-tree.c:1047)
   do_free_extent_accounting (fs/btrfs/extent-tree.c:3187)

With extent items instead, le_bitmap_set() writes past the bitmap the
same way.  This is on a kernel without CONFIG_BTRFS_ASSERT; the mount
succeeds and nothing but the caching error is logged.

Check the items with validate_free_space_key(), moved up for this, and
abort the transaction with -EUCLEAN; such a mount now fails with EUCLEAN.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: a5ed91828518 ("Btrfs: implement the free space B-tree")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN and CONFIG_BTRFS_ASSERT=n on d70570cf8003 (fs/btrfs
identical to mainline c3500c5ef648; the patch applies to next-20261204):
both forms overflowed in 4 of 4 mounts before, 0 of 6 after (mount fails
with EUCLEAN); with the last item ending at the block group's end both
mount as before.  They also overflow with next's e2869114a1de applied.
A 128 TiB block group (u32 bitmap size) still overflows with this alone;
e2869114a1de rejects that image.  Reproducer available on request.

 fs/btrfs/free-space-tree.c | 60 ++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 25 deletions(-)

diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index b7a4a6ade30f..4b6c7cda5c73 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -193,6 +193,29 @@ static void le_bitmap_set(unsigned long *map, unsigned int start, int len)
 	}
 }
 
+static int validate_free_space_key(struct btrfs_block_group *block_group,
+				   const struct btrfs_key *key, u8 expected_type)
+{
+	const u64 end = btrfs_block_group_end(block_group);
+
+	if (unlikely(key->type != expected_type)) {
+		btrfs_err(block_group->fs_info,
+			  "block group %llu has unexpected free space key type %u, expected %u",
+			  block_group->start, key->type, expected_type);
+		return -EUCLEAN;
+	}
+
+	if (unlikely(key->objectid + key->offset > end)) {
+		btrfs_err(block_group->fs_info,
+			  "block group %llu has invalid free space key (%llu %u %llu)",
+			  block_group->start, key->objectid, key->type,
+			  key->offset);
+		return -EUCLEAN;
+	}
+
+	return 0;
+}
+
 EXPORT_FOR_TESTS
 int btrfs_convert_free_space_to_bitmaps(struct btrfs_trans_handle *trans,
 					struct btrfs_block_group *block_group,
@@ -248,7 +271,12 @@ int btrfs_convert_free_space_to_bitmaps(struct btrfs_trans_handle *trans,
 
 				ASSERT(found_key.objectid >= start);
 				ASSERT(found_key.objectid < end);
-				ASSERT(found_key.objectid + found_key.offset <= end);
+				ret = validate_free_space_key(block_group, &found_key,
+							      BTRFS_FREE_SPACE_EXTENT_KEY);
+				if (unlikely(ret)) {
+					btrfs_abort_transaction(trans, ret);
+					goto out;
+				}
 
 				first = div_u64(found_key.objectid - start,
 						fs_info->sectorsize);
@@ -395,7 +423,12 @@ int btrfs_convert_free_space_to_extents(struct btrfs_trans_handle *trans,
 
 				ASSERT(found_key.objectid >= start);
 				ASSERT(found_key.objectid < end);
-				ASSERT(found_key.objectid + found_key.offset <= end);
+				ret = validate_free_space_key(block_group, &found_key,
+							      BTRFS_FREE_SPACE_BITMAP_KEY);
+				if (unlikely(ret)) {
+					btrfs_abort_transaction(trans, ret);
+					goto out;
+				}
 
 				bitmap_pos = div_u64(found_key.objectid - start,
 						     fs_info->sectorsize *
@@ -1554,29 +1587,6 @@ int btrfs_remove_block_group_free_space(struct btrfs_trans_handle *trans,
 	return 0;
 }
 
-static int validate_free_space_key(struct btrfs_block_group *block_group,
-				   const struct btrfs_key *key, u8 expected_type)
-{
-	const u64 end = btrfs_block_group_end(block_group);
-
-	if (unlikely(key->type != expected_type)) {
-		btrfs_err(block_group->fs_info,
-			  "block group %llu has unexpected free space key type %u, expected %u",
-			  block_group->start, key->type, expected_type);
-		return -EUCLEAN;
-	}
-
-	if (unlikely(key->objectid + key->offset > end)) {
-		btrfs_err(block_group->fs_info,
-			  "block group %llu has invalid free space key (%llu %u %llu)",
-			  block_group->start, key->objectid, key->type,
-			  key->offset);
-		return -EUCLEAN;
-	}
-
-	return 0;
-}
-
 static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 				   struct btrfs_path *path,
 				   u32 expected_extent_count)
-- 
2.34.1

