Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095609;
	b=kxZeAUXL9xL4auzsj1W87OedeRoE+dpVgZ3cLyKQPws1uuwBPSiKgR6tb569580z6o94
	 5rnJXv/x5ezThUngw4KNUto6S3QlDVtrudFqhTAGw3Y787fwuxP9/Jub5m5qvIrH3Z4Ov
	 nnTDtVxGs0A5C/zRaWZBYJ+2BKasb7YxnEqAemPozM88U4QJdYlSA1IP5Lnxwjtc1SDXt
	 lC9ISW6P0H7OH37B4pqSaar5xphXWy4Js5BbtOP+wr7KQM/Gj6+WwX2H6HSyyi1y05JvY
	 NG+dR2Ii5M6ALCtyvMwKTWdff1+RlolYM55cQxrJj10k/JpRyCYYNPniy/HfaYCx8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+wc/gT7/owW/vmUEWLpTuKufuG/Nor17ElBhDh6R/zQ=;
	b=Au+Y07jJ3e6Uz0scbb3nfutQ78yUq9f7mRenCDxWIaoK4r9tsIIEttoRLotLS3ZPtOJK
	 gBwv5WyEq/fczdhM3W1/3bkJkI5cfD+eZN7h5NXMJKXutL3UHdJOXtWpyJ8sRmVPScllu
	 5qsCBD0ogJfjvJWD+SctgGUxTHz385RNk/POtgKPft755SxkQ0HIadtDxMllTKbDPiMjz
	 ETekMYH9pNnMW47n9gX6tunUl2mcoWGq+z6dlvBdeRyt37Vmegz85ocV27mKYR3lbxexD
	 A3b5m0xpQGeqJqTTY1MjAOcM36+Fr0j8NKMzph4OH4vRiz+L01QLWCTZrcDORcOdwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JldW1qB4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FF4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JldW1qB4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso3616766eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095607; x=1797700407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wc/gT7/owW/vmUEWLpTuKufuG/Nor17ElBhDh6R/zQ=;
        b=JldW1qB47tr6hKvkdRZMVTE+tGl+C6j+ZbrJLWk0tDATVLD3pUlEmHxxn4/jds1xEG
         mW7TEjoK/sjuqVMgLxiAQwQG2wL/EfLWxXvfKTJqKpx2TWPFZTmBrjfTyT3adLNmTLyY
         OteGxvtphB9w8P5fLVOXyQInnJwqYvPJJc83SxPDLYLc9XOat5Z6uOEpLYG1L055Px1h
         uimoOO46QY6WrGGaEKXGzl1g8eMFjSQNHrYiUObTCzin7Bd2JP2d/Rov+VSdp0QPz3Jw
         UKa6FTzJuvTOZNAIiT4G+i/t4Qi6vTT3XSLE4ZK1nNtKc4xcvXtvYV5p0Zz0HBTDtUEW
         /6HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095607; x=1797700407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+wc/gT7/owW/vmUEWLpTuKufuG/Nor17ElBhDh6R/zQ=;
        b=U1AXvR3IUoh9Kl16YTLRtyfOoXLWUwXEillNpUgfxbNUaZNBx6naudSTIkegBNipv6
         de3fNVLcRaZlDJbDO0mhSVZ3Ba4l08slbPtGZizzojokqSIq4dFysLpLOmzANQOSeMaY
         wKQmSfOXLekn/9DjUlGPGtAVP6upnxTqMc/IqMJ7Q3XI1Ym/brJfQ3UIEMX/1bmqKLPl
         LFadklfK8ml3zZAziYjjuz/QZiUUt8wt3KtJxx1Yf4xPQYmm/jiIuX2DhkQl+ECUoD+b
         iTiA9cWfI87KIu1p1Ll28pWP4wF3EXsJgcE3JfsI0tQnSPVbJiigGyDJigYX1m5KSu5V
         GVHQ==
X-Forwarded-Encrypted: i=1; AL+hErFBHfe5rnfDsE9N1nzvmJsbWRBbEiUVPltzKF9TnaUUpo0VnP25TZdW/V4cXJHigf8txnWAnG/JjPXvOMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvw7kz6Mjv2x3xRDtQE+FLDwz12KT17T7Dx7MseyhtMCtQt+U6
	iCs6sgVyrxa2oSlDlganESAdwjoZVin9yG6vBK93h2ndt+R9waX/BuSONqq8jSiT
X-Gm-Gg: AZFdTZcOYdFKGHkeXnXxFvKwdAsRqX5N5/8ckVnrraKOB7LCLaViUoLeOHjFwVw8CEm
	aU79JPuB5EP0ZoQrhY1o/0Imv4Juj77WoEeEIKEwbKD7WtZChe4gD+5C8+r+YlriN+OUc6lju8d
	rNSIZKedOg/oRFZHicnMzQtOncNeWOeaKUgrpWwJ2Iay75MPDapuCOiR27lecSw9iVhq6BQhxA5
	YSluMpoVZAVY8qzpZz+MQyJW4ALVvAk4/Ahtv1EAEsgRGX9DhfHR9D7w9zVVlTN7pYEv551IbUm
	1g+vSKrerBExP+SWR5eVsxgMzwCmEB0cbJmWIkiuXHhXm+h4ek69MmSgQIhDVEQBkr2UeulWP6t
	4HgWc8nDIy3fIwQkutqqNFUP3kpbr9ZkS7UwZmixE7XxrVXeaO2OFKeFaXMYWpLoltuylpXhrAb
	+Pv5Rm38tzAsoZWu7H9edOXT+fVxhwphVTgb6W0SDUDJ8LqMr+72rxeuWidQuWTNa4hnKIwg8Ws
	4nk6Fjy4t42n5Obx6b0a0s8L9Zl/XuWAg5PxIoWdQDMdb3jCzhSNBfj87RL0df37wKz0kjc6KIu
	n52nzeo6d25BIEtOjx6J9dHkvMZY951u05Np1AOubFCy
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr2735080eec.41.1797095606744;
        Sat, 12 Dec 2026 09:13:26 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm10244515eec.3.2026.12.12.09.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:13:26 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com,
	Song jeonghak <thdwjdgkr123@gmail.com>
Subject: [PATCH v2 2/2] hfs: keep a corrupted volume read-only on remount
Date: Sun, 13 Dec 2026 02:09:15 +0900
Message-ID: <20261212170915.92524-3-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
References: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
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

hfs_btree_open() forces the volume read-only when the map record of a
b-tree is invalid or does not mark the header node (node 0) as used. As
in hfsplus, that decision is only kept in SB_RDONLY and
hfs_reconfigure() does not check it again, so "mount -o remount,rw"
makes the volume writable.

When the b-tree then needs a new node, the allocator can hand out node 0
while the header node is still hashed. hfs_bnode_create() returns that
node without taking a reference. On a volume with a damaged catalog map,
a mkdir hit the BUG_ON() in hfs_bnode_put() that way:

  hfs: new node 0 already hashed?
  WARNING: fs/hfs/bnode.c:491 at hfs_bnode_create+0xa8/0x2c0
   hfs_bmap_alloc+0x486/0x4f0
   hfs_bnode_split+0x4e/0x4c0
   hfs_brec_insert+0x104/0x4d0
   hfs_cat_create+0x3dc/0x4a0
   hfs_mkdir+0x5b/0xd0
  kernel BUG at fs/hfs/bnode.c:536!

Remember the corruption in a new HFS_FLG_CORRUPTED flag and leave the
volume read-only in hfs_reconfigure() when it is set. Also set it for the
CNID count check in hfs_mdb_get(), so that both mount-time corruption
checks are handled the same way.

Claude (Anthropic) was used for the root cause analysis, the test images
and scripts, and drafting this changelog.

Fixes: b4160f6325a8 ("hfs: port HFS+ b-tree bitmap corruption check")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
---
v2: new patch

Tested in QEMU (x86_64) on for-next, with an HFS volume of 301 files in
which only the node 0 bit of the catalog or extents map record was
cleared. Without the patch, "remount,rw" makes both volumes writable and
the catalog one hit the BUG above. With it, both stay read-only after
"remount,rw" and after a remount following "mount -o ro", the images are
unchanged and all files have the right checksums. An undamaged volume
can still be remounted read-write and back, and the damaged ones can be
used read-write again after fsck.hfs repaired them.

The CNID count path is not tested: hfs_mdb_get() fills the counters from
32-bit fields, so they cannot exceed U32_MAX at that point.

 fs/hfs/btree.c  | 1 +
 fs/hfs/hfs_fs.h | 1 +
 fs/hfs/mdb.c    | 1 +
 fs/hfs/super.c  | 4 ++++
 4 files changed, 7 insertions(+)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index 21ab54585889..d26ef7f0b82f 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -269,6 +269,7 @@ struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id, btree_keycmp ke
 			sb->s_id, id == HFS_EXT_CNID ? "extents" : "catalog", id);
 		pr_warn("Run fsck.hfs to repair.\n");
 		sb->s_flags |= SB_RDONLY;
+		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
 	}
 
 	hfs_bnode_put(node);
diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
index a07675e29fe6..7f4c53282be6 100644
--- a/fs/hfs/hfs_fs.h
+++ b/fs/hfs/hfs_fs.h
@@ -143,6 +143,7 @@ struct hfs_sb_info {
 #define HFS_FLG_BITMAP_DIRTY	0
 #define HFS_FLG_MDB_DIRTY	1
 #define HFS_FLG_ALT_MDB_DIRTY	2
+#define HFS_FLG_CORRUPTED	3	/* metadata corruption found at mount */
 
 /* bitmap.c */
 extern u32 hfs_vbm_search_free(struct super_block *sb, u32 goal, u32 *num_bits);
diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
index d17d7f9ac4f5..1512515cdebd 100644
--- a/fs/hfs/mdb.c
+++ b/fs/hfs/mdb.c
@@ -238,6 +238,7 @@ int hfs_mdb_get(struct super_block *sb)
 	if (!is_hfs_cnid_counts_valid(sb)) {
 		pr_warn("filesystem possibly corrupted, running fsck.hfs is recommended. Mounting read-only.\n");
 		sb->s_flags |= SB_RDONLY;
+		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
 	}
 
 	/* TRY to get the alternate (backup) MDB. */
diff --git a/fs/hfs/super.c b/fs/hfs/super.c
index f4983e39daf5..3aab71023c88 100644
--- a/fs/hfs/super.c
+++ b/fs/hfs/super.c
@@ -135,6 +135,10 @@ static int hfs_reconfigure(struct fs_context *fc)
 			pr_warn("filesystem was not cleanly unmounted, running fsck.hfs is recommended.  leaving read-only.\n");
 			sb->s_flags |= SB_RDONLY;
 			fc->sb_flags |= SB_RDONLY;
+		} else if (test_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags)) {
+			pr_warn("filesystem is corrupted, running fsck.hfs is recommended.  leaving read-only.\n");
+			sb->s_flags |= SB_RDONLY;
+			fc->sb_flags |= SB_RDONLY;
 		} else if (HFS_SB(sb)->mdb->drAtrb & cpu_to_be16(HFS_SB_ATTRIB_SLOCK)) {
 			pr_warn("filesystem is marked locked, leaving read-only.\n");
 			sb->s_flags |= SB_RDONLY;
-- 
2.43.0

