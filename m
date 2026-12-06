Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573613;
	b=kZGTXUJ8tNCE+oh4Gr8LR34bZBG0xqfYUdh9c9fPvwnAMg5qyR/1STnp2wDC6kGweIuS
	 P4bbGYCWBYa5bGtR+dAyWRLKTUP7HkjXNysufbYj/xOTUfJAfm0RslyCMoawWBmpxLpAV
	 t3Mu/wjPncgN8Kmvm1f78Z6Lj1yMqFfIIkvWnH/p06G+0OIKWIBxeYcMesSdKW63KeTBB
	 JsEa+ihkz0fwE8UqwDLYEqJC5+Ita0gC4HfGn0j25jU9t2R8ZoHPV7oOntAmQp1Bp1uZB
	 fkMMxhtnqUfWKhDKMKjBzx2ZWizEfT3GnLgNqntvCauSUAlrHVyB3xY5yH2m+i6w51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
	b=snSxg7b/Ssa1f0y4UQeXUt8UZ3HLnvazVcO61uf/zO9ZsJ7yAabH81NJgsSjc+IIzPSf
	 9exBZnd2HkTwFqOkAvOOpE12Wb/hIc6VJF3ceLuU4P12pzinHJnNUU7PhfIKYqdhSxXAC
	 hGntnpTvO/67+jGr1EEFcramIwCFiYseG2GvlFHIPkhvtzHjStC/dM3Azmkv+RUI9VDwq
	 RHWkd+q/dpXBsvwsXVwQjxgSUT2TRgEhn6aQu8u0BlI1jmo+p9R8VxKVsGDBReHyhhNND
	 y/vMG7T/fRSD0lcsxsgRbXT1Sz8XpifbQnAoh/KKR5itbKlZRq2+W3SmJ/mjQ0DoMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPLF6AD;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D63606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D63606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPLF6AD
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso11028265ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573612; x=1797178412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
        b=BwPLF6AD0e9vhJyr5gm6d5ZfyWVhAcmHMdvbjWv095iQ/afa13cwRSsxbbN+nH06EY
         x8zazbSvveIflfkW2OGwuy9AysV7FNkn7/ZSKwEwWowzZ+k5o7WMBxRvIlvbmSwrBTuT
         MsZlQ3S1MtKNF/W4mdEh6/39UaSV2jOzEZE/xx3zDK9VjmySmRJiGGGXtnWYikvWLDP6
         vbH3xNA3VfaXtDBGxV4yhxEHbC6Lg93WJppFFvJNxSJQGCyPyflWcCDtxj+4Xc9TWZpi
         l3Abo2Ca3kOujovx4oOrL2u2wysPchefpr0j9yKAKJCUdrwrUW7hIRhPlnIBf0nXczyM
         aI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573612; x=1797178412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JYDkzquHs5c48OoP3vqxeh0stcg2c5tXbW2CIhvxE0=;
        b=AHyErcVYqrVqa4Vv9TFTzQe4JGr1a0JT2Vh/9HQhuV27bnCacz0k0qMdA6KDBCK5p7
         gy/UR6O13iBAK44PxekxofkRPAu4GmU2bnedsHGscOXUjJb5V+vTBx2EK1XPbKXT9aZS
         84s3SoDpbJcniOd30Dl35IqCTEOneJm0QmYsjJdys0HkYyrKQCKeGMBxvasyA2XivcuX
         E6BFBue/yJO8d9TCUDBMtBjHu3XtqQVCKdP/KUI+5jxhoo+UQzLzAYFE045szc1wJTNQ
         1u1DMRxt82cepfuZVMesUQdkRCzpQeh0ie2BmTB9kpPAiLNa87T0AesnoUCATvGFoAYg
         D3Vw==
X-Forwarded-Encrypted: i=1; AL+hErFUTwQg/c+U9EinLBN2WcD0I63d7zm98dTT0wFzj25y90MHjiMG7q+rYhJSgR5ZCoSXE4eUvnz+eGTtXkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbY27zBbw9Kkc9+hBjfEFzQT9YgW/DIAedQ93oo4pAHOxBrALY
	OEDPYa++tZs/Okae/egkQRTSE+NIrKuVVZXQA1BQkTFnEOsnpWfMQiqx
X-Gm-Gg: AZFdTZcGjsZcbEk6lrcrFM0tXzwdaLqV7Ab/fMJco7iEsvUDfIufw/0hPXTAUCb/TJ9
	T04yDnoaWR+9UQfEn0e/uUV1kGI4fBm3v+rn926Fhx3/htu7m9CygcN7GORqTqON9uaz3MGFP7v
	95iHnATnQQpmMFgLEOsQXcXFmtuJLLEZlJb2yibUJzh3aAfzp36n7kFOJVhWTpX7mS4MlpJKLPl
	n+ftzFJsYLW+NBHV1MWrD11FJUosaIC/Xw1kOl2nmz5xrAse+expO6AjVO5UfyzWMrfNhsspk1Q
	YzV6ocJ14ukWMy7D5g/a/q2i28zidC9S2AEie1dmpkdNZ4/YFSjJo1VQWESDpij1Ms/jWnEkPAl
	zdc5XIOCko/7yZswOv9igP822c6zy2aQIO1s3zwePKXZu9eXfDfDab8THP20U3PwmFYK0CBPIxN
	SGE7sx9A+py82GXDt2CEPSUaQO/4Meyl3iwqI6T7bvW0+we+2ayOJovq2Q5ny+0MAf244oyJ1LN
	NrgwhybPNbMeJ+Rll8oH8SuONBxVEFo7QWw0PNhy2Ku9p1YuxxMb1wC2Qvq0t4F+w+Uvt0v9u4k
	Umv+BzpGPfQg0OgeKdsHlutKMw==
X-Received: by 2002:a17:902:ec8c:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f1ba0c8428mr70564985ad.16.1796573611968;
        Sun, 06 Dec 2026 08:13:31 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:31 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [REF 2/3] btrfs: zoned: track active metadata and system block groups on mount
Date: Mon,  7 Dec 2026 00:10:16 +0800
Message-ID: <20261206161017.50644-3-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206161017.50644-1-waautomata@gmail.com>
References: <20261206161017.50644-1-waautomata@gmail.com>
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

On mount, btrfs_load_block_group_zone_info() loads already-active
sequential metadata and system block groups into fs_info->zone_active_bgs
with BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE set, and
btrfs_check_active_zone_reservation() deducts their stripes from
reserved_active_zones. However, fs_info->active_meta_bg and
fs_info->active_system_bg are left NULL.

As a result, after remounting, when metadata or system writeback moves to
a new sequential block group, check_bg_is_active() sees *active_bg == NULL
and activates the new block group without pivoting and finishing the
previously active one. Across mounts, untracked active sequential metadata
and system block groups accumulate, driving reserved_active_zones negative
and eventually exhausting active_zones_left until
btrfs_commit_transaction() aborts with -EAGAIN and forces the filesystem
read-only.

Initialize fs_info->active_meta_bg and fs_info->active_system_bg in
btrfs_check_active_zone_reservation() when active sequential metadata or
system block groups are found on mount. The reference taken is released
when pivoting in check_bg_is_active() or during unmount in
btrfs_free_block_groups().

Disclosure: Root-cause analysis, QEMU null_blk reproduction, patch
implementation, and changelog drafting were assisted by an AI coding
assistant (Antigravity / Gemini) based on a production zoned btrfs
incident report; see the bug report email for full details and testing
scope.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
---
 fs/btrfs/zoned.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 08065e9ca41b..67790900aee5 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3187,6 +3187,7 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
 	spin_lock(&fs_info->zone_active_bgs_lock);
 	list_for_each_entry(block_group, &fs_info->zone_active_bgs, active_bg_list) {
 		struct btrfs_chunk_map *map = block_group->physical_map;
+		bool has_active_zone = false;
 
 		if (!(block_group->flags &
 		      (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
@@ -3205,6 +3206,24 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
 				continue;
 
 			zinfo->reserved_active_zones--;
+			has_active_zone = true;
+		}
+
+		/*
+		 * Record an active sequential metadata/system block group so
+		 * check_bg_is_active() can pivot and finish it when metadata
+		 * writeback switches to another block group after remount.
+		 */
+		if (has_active_zone) {
+			if ((block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) &&
+			    !fs_info->active_system_bg) {
+				btrfs_get_block_group(block_group);
+				fs_info->active_system_bg = block_group;
+			} else if ((block_group->flags & BTRFS_BLOCK_GROUP_METADATA) &&
+				   !fs_info->active_meta_bg) {
+				btrfs_get_block_group(block_group);
+				fs_info->active_meta_bg = block_group;
+			}
 		}
 	}
 	spin_unlock(&fs_info->zone_active_bgs_lock);
-- 
2.56.1

