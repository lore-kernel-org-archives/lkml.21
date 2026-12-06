Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573605;
	b=QzF3DlDck1TuTkRx4ykbEuwft8alDZhgZISjNcCKfI3Pi9+VTtxGQaLprkg3U6hugUS9
	 1Lb2gKvXIPfZ/mUKzDFDuhDznfuwXoQmk5Zy5523p2Ug/b9TeCuIZ1euL63uEizHLcIsX
	 n6x3i11yiQr2nV3AsBjs0gewnr0cGWhugl9RFL/paV8BBhl4MH7E40I4M0bSvPfZAFr9D
	 AX9wHVrTiRkDzWsxYF9Z/llFs4woTTCXRMfSuIKpNhlY1N3Cpl6rpU7bzsV65uHsamKHE
	 g5egcYJ5wo3/v9IUjoHavosVxXx4HMxT9YQBDwjK6pPF6S/0nFFDEbpdd5oazpPareA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
	b=5iWNXFNMMpApFhtnlC3Sh6SABloGxyQsyD9O2zaBP5NPSPhhpKnCvmSqvlC7ocnJ6D7c
	 cBcJ7AHHRH1kPjjWVxWjXZwowsJiFZFc85Jr66Vv5p2xE1e4NXKaZHESkzFFEZ95VXIbN
	 hXUXyXi5cGHYnm0PxZGl1cmxffmyXm8Gk4y0ftY1u2LGtqK7vGgXbdOESYtDy5q4CJoXB
	 x2c9oubU3ME8xtdDmAN291uU4a3b4h01SbsdrCiolCIfukRqxEe0zJKbKPrHysRV/1MF7
	 DhcKXqc6/Z1zT1bHGwxHMRd0uT5nQMgRnz/hn7tNdYcOv4+lV3lzyRK1c3DKxrCI90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOc1bPxw;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871F5606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 871F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOc1bPxw
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so8964495ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573605; x=1797178405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
        b=pOc1bPxwIkWztdzi9QNtfCkP5yW7nheLgMsTEuLIVMedrTxm9jQN5GhCYLtmY5GiVa
         9nRB957od46WuZe51cXMvKfeADIIN2QPw2rx9H+xw0jOisikYW6gSRrvCPWm5uMbce/0
         3MnQRsNi934BJUOOhSNSFTwZNghI5RWvqMMZ8877+lrtQ6fGfzBuV3ECE4F1k0EMJWeD
         a2K+UdnoEFSCqS6flBVRb48KEeNi4ZSME5yVeC9vWx7NM5dVbtRMavCsfYOfiDzqgidu
         9DpzIC9hmr1wPc/Ca99THQ/ci8P546CswK4jFdY7EQCEAPDyKeU5AxMiVldokZxk1Nzo
         Rgvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573605; x=1797178405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8pqwUXSgfLeZ82V1eKPlLhaC5zhoTzsdWpwhgfnWsQ=;
        b=RXyN+xnQGZSqrSQ+wbO6A1eVKLycW5pBQBfpHuqzJ9QFRLWvZJaPvgC2LcphVJZwEJ
         1MOPMW8Hp8LVUrWeR6MHOWdrH8kEhF6dC8MA4R4e4UrzVdWra9HOmpj4leQAbZSyqjA8
         9wKDXgnx/IRRSRxo2o8zzlCwZH0vIt6avOjwNBU5xsiHD5P4f391WQYSe6OFRMLiIUpB
         s1DCxFZ9GkQ1AMbk06944u8jWPXyhBDewWPzLDdhNdkxfAW8SG48eOb5a7binggr9NNO
         YGU1MYHvVE1aC77Qtcm4zx8wiVvKWbBgQo2Zv0Nyoa3w4LUefIxnQTnILo8lVUy2oe/j
         f1Zw==
X-Forwarded-Encrypted: i=1; AL+hErFP5RnORZKIzguZHI6PFBFjzPMnaAhHiYOurzqOsLcjBl/bWk4+8Pc0PA60mohEqR8idJhuzLeaegdMH7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF68mfi/uhSAN4Vw5SoU5mkR2ARebX042Z+l+v4hJWdCXQeEZLb
	3JnRUA5HinahPsoD1dHykNOYpWKg4EAhgRXsco8fSDOt80CUiZNwYmePr/FMDNXQO7GaNybt
X-Gm-Gg: AZFdTZc133U/Dk/BcxMsfNhM5fk+RaR/DgohdpMaPgfuMZzw/RQQb+NRjwuBEjchO9q
	jtArFNIYO5KfRLPbCHuRijKhTKhU3ArkYfYYFUOao9241DdLGFJmzImLPMvyA66+EgSAfh8ekaD
	nZiNIW6wbzInxwgmxlk2JQi8tPI5//Ac2QFsFLl+fB1VZQqVlITDv2sxqPwKlVrHFOSTLyKVGlz
	OSX4R0Y+L6PnE7AqzeE2LzcqGiTkltf3lTzxwytiYOILkvAUH0mtxI0zCZhMa4FKA8T7sfWDsM3
	gck9JfvWS/Lb8r1kmZzfaQSSTC4sIpG+xErAFdFHIlZKd9TLbYOycIlU+FE/CiDa1byJ6xUkfLH
	wDDH2lcIao6wPt5pFa+Oildm2HHgdXXdSLKBOZlSYr/Zffuhiv0Ovjnn4k5Ya9xH8w/rMYs4CTV
	UQhwTDwuB7IIHvj0teDl14PXdUYplu1IqpfplJwXSXhieG33l7hleWCQAlq6nnP9Ygo6clKv/7q
	Zs1Mfd6ffNgmcYt40tEjBJqGW952bxNeD4YoYZttmypKA4qhA/0+PXprC2yvbkV6hgH7SyKykRp
	xUiO8+dadPTC+QaCAAXb5z77rA==
X-Received: by 2002:a17:902:da91:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f1ba15a35cmr84183005ad.23.1796573604579;
        Sun, 06 Dec 2026 08:13:24 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:22 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [REF 1/3] btrfs: zoned: avoid partial zone activation leak on failure
Date: Mon,  7 Dec 2026 00:10:15 +0800
Message-ID: <20261206161017.50644-2-waautomata@gmail.com>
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

In btrfs_zone_activate(), each stripe is activated and accounted in
zinfo->active_zones, zinfo->active_zones_left, and (for non-data block
groups) zinfo->reserved_active_zones inside a single loop. If a later
stripe fails the active zone check -- for example, the second stripe of a
DUP metadata/system/tree-log block group when active_zones_left is 1, or
another device in a multi-device profile -- earlier stripes are never
rolled back. Their bits stay set in zinfo->active_zones, leaking
active_zones_left and decrementing reserved_active_zones without marking
the block group active or adding it to fs_info->zone_active_bgs.

In addition, if a stripe's zone bit is already set in zinfo->active_zones
(such as during mount recovery of a partially activated multi-stripe block
group), checking active_zones_left <= reserved before testing the bitmap
can reject an activation that does not need a new zone slot for that
stripe.

Pre-check all stripes under fs_info->zone_active_bgs_lock (which
serializes all callers of btrfs_dev_set_active_zone()), skipping stripes
already marked active and counting multiple not-yet-active stripes
targeting the same device (DUP), before mutating any device's active zone
state.

Disclosure: Root-cause analysis, QEMU null_blk reproduction, patch
implementation, and changelog drafting were assisted by an AI coding
assistant (Antigravity / Gemini) based on a production zoned btrfs
incident report; see the bug report email for full details and testing
scope.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
---
 fs/btrfs/zoned.c | 47 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index cab12a8374ce..08065e9ca41b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2443,20 +2443,47 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		WARN_ON_ONCE(block_group->meta_write_pointer != block_group->start);
 	}
 
+	/*
+	 * Pre-check that every stripe needing a new active zone has enough
+	 * active zones left before activating any stripe. Otherwise a failure
+	 * on a later stripe (e.g. second stripe of DUP or another device in
+	 * RAID1/RAID0/RAID10) would leave earlier stripes active and leak
+	 * active_zones_left and reserved_active_zones.
+	 */
 	for (i = 0; i < map->num_stripes; i++) {
 		struct btrfs_zoned_device_info *zinfo;
+		unsigned int zno;
 		int reserved = 0;
+		int need = 1;
 
 		device = map->stripes[i].dev;
 		physical = map->stripes[i].physical;
-		zinfo = device->zone_info;
 
 		if (!device->bdev)
 			continue;
 
+		zinfo = device->zone_info;
 		if (zinfo->max_active_zones == 0)
 			continue;
 
+		zno = physical >> zinfo->zone_size_shift;
+		if (test_bit(zno, zinfo->active_zones))
+			continue;
+
+		/*
+		 * Account for earlier stripes on the same device (e.g. DUP)
+		 * that also need to be activated.
+		 */
+		for (int j = 0; j < i; j++) {
+			unsigned int prev_zno;
+
+			if (map->stripes[j].dev != device)
+				continue;
+			prev_zno = map->stripes[j].physical >> zinfo->zone_size_shift;
+			if (prev_zno != zno && !test_bit(prev_zno, zinfo->active_zones))
+				need++;
+		}
+
 		/*
 		 * For the data block group, leave the active zones reserved
 		 * for metadata, tree-log and system block groups. A negative
@@ -2464,12 +2491,26 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		 */
 		if (is_data)
 			reserved = max(zinfo->reserved_active_zones, 0);
-		if (atomic_read(&zinfo->active_zones_left) <= reserved) {
+		if (atomic_read(&zinfo->active_zones_left) < need + reserved) {
 			ret = false;
 			goto out_unlock;
 		}
+	}
+
+	for (i = 0; i < map->num_stripes; i++) {
+		struct btrfs_zoned_device_info *zinfo;
+
+		device = map->stripes[i].dev;
+		physical = map->stripes[i].physical;
+
+		if (!device->bdev)
+			continue;
+
+		zinfo = device->zone_info;
+		if (zinfo->max_active_zones == 0)
+			continue;
 
-		if (!btrfs_dev_set_active_zone(device, physical, &new)) {
+		if (WARN_ON_ONCE(!btrfs_dev_set_active_zone(device, physical, &new))) {
 			/* Cannot activate the zone */
 			ret = false;
 			goto out_unlock;
-- 
2.56.1

