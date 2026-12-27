Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361636;
	b=cBZFSStcwSlEwtMl+Dz/ThoZbbyhgUHDm3xmma85wv9FmRVtdGGWvK25GYniUfQ9uQZY
	 nNkRvggNFWft9q/iqeB/XaSlZmSXHuB6nZ/fbrp27lEz7c2He5Ej6CDuc3VNorLdcdcSB
	 QD1oP8qDByER9Xpn1+sRzBXN4Np9Hqh7nlpsV/r+8tlxCjHkJfSmuoY28dUlkYrikvbi+
	 LtXAGU+3xaFGg+81/LumzFljqY7e2xFH3ca1GVgAzq+tib+7FcP13WnFlbC2fsVVUpGuA
	 W8ooR44vNukpzTiDqSDvV3t42B6z4XhJ7H5m0QYjtLzmxgdVcdsjO88gFNUhHlw+WIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GACjuvKgGGP6bs+RlqRfLorn32oJy+ZEd7jBb1cGnnE=;
	b=cP8btPi5tSD/E2d2VZ6w83Rx+bMZXJicbbAtP3lEBcX0kbSAMA1jfYwDxYqgFEapjsbF
	 JfWrr7m1Yowu/Q4YRLa32jogRwnAJUclEkdFjrMXaiJ26UolO0t+Tv0u26aNxikdqr9LL
	 ITAiBJO9pfsyiZYW9O8wXdNbAcC1B0bVVp95DlCuN7R0zqpor/JmERDEjWjwLSoXrFbWV
	 Si2AdkVitaPcVao+bGT8Dd8f5KBcnPcAQoGC6e4eX+kCQu663IwB7xIcfvt32gYW5rn3h
	 tWqOFlQzmIngmyYAItGKUuNBLYUSUF7xFDX4OVxHGKDUYhO5TEqpbezRgWitYgKDzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93B3606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93B3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f77ef016d2so16718045ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:53:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361635; x=1798966435;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GACjuvKgGGP6bs+RlqRfLorn32oJy+ZEd7jBb1cGnnE=;
        b=FZ1rLhkEC6Jf87QDLMD4/kVlfi/RfxVXARykaUNQ7giPxm8bwhSJiHMIb3o2NgfMI0
         iSSQpwW1qYBIjiAm0JeFaE2udJSJylH8ZrUpBmn19Fz2elsvLZtDZ227kLGzi2S7NA8T
         kuIKrFloGvL/5R/CKcegtHKMypLVVuZz5QJM6SwaVCuHZELirBtraeiIeR/Gkpc/8FNx
         33uoNJeaWhtXdZ7umzAeMn3nmEDDhqb+hkgjjoBgz44z9d9k/JFzw5tx8YvVl2LP4OMf
         wDxANNpfZLDjFOMWEeNIA+JuMJm3J87E/JeuHCNJGp6qlNnP5EmksqzOjts1e5qY9Bq/
         lIgg==
X-Forwarded-Encrypted: i=1; AL+hErH8/GdrAl9L8pDiLv/hAFwj4V0DBgHc7SGae3Kzei6Kf6IjUqtxsUP8+R5cVrV2qcwM9+I15A4LbdHPAH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQVylNhMKqQLgJsOusdEg473AjROIuO0DAsSM87uaNYNcXLC38
	LLxuFBcN5M4uUtZvTSO0TKDKQV81Q3AVcgj2Unu4oDkjBwlhmSTDcQ2G
X-Gm-Gg: AZFdTZfyqx836s+VFBTlaWeDk9tJ9NF/7k59IOEc6ix139JUmIqcyVndrm/2rke3bwj
	+Je8RQT3F2ggqoyTe1HSgZ/bFRWYXK4nhgWnzT/sIkuaYUl54kQ5X80PTrUV5+T9/c2Mlz8uuUC
	xXFN5ZQJn1dqX/US6vnnEm9vBIagqKTl0VtaNaNqDtgnLcrNfZKncJmnDIFXGobn10wro0WJp3+
	Yyk1g/Jyvi7e3QfmBwdSpes8+cLmMxqOjaxRj3CgzjxydxGy3WvEGQThWJ6A3C2jBhLwKrNtuXE
	sA2+ZqE2PnkdkeVIBuCCSF5ChKqcOwTWTH/V+a3oo7WFPsoX4YuVlL8Z6HpP0kKwhac4fFFQAMG
	YPWu4mJnNaa7bw8IuDGcNTwnlVFbu/Vs0JqgKGU8bKd84/2toDlvABJi6vL2sz8X3kG2kB3JHFm
	YHj9JmqET+MGjP29wvWevTKRx7SdN28vhS5lsjwS+8rkg98l+mA/79fEUMXWqFxdvl1Hd4z5RQ2
	SV4KUi88F2Qc5Gj1nNyOtVM4/vA/u9SzoWZCb3dP+sYkgTMtwh7gr+uvNltz8jGPBZf4LMRJbDu
	kRvNwR9NO+ThrOyE0Ff0KpQjdPtOZlyeQxymSQGkv/gLcYHlKpk=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr119033845ad.14.1798361634933;
        Sun, 27 Dec 2026 00:53:54 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm147203165ad.53.2026.12.27.00.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:53:54 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, djwong@kernel.org
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: respect read-only feature during recovery
Date: Sun, 27 Dec 2026 16:53:48 +0800
Message-ID: <20261227085348.3001686-1-yifeichu24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EXT4_FEATURE_RO_COMPAT_READONLY marks an image that must not be changed.
However, ext4_feature_set_ok() currently returns success as soon as it
sees this feature, before checking unknown RO_COMPAT features and invalid
bigalloc geometry.  It also only sets SB_RDONLY; later mount-time code
can temporarily clear that flag to recover the journal or clean up
orphans.

On a writable block device, ext4 can therefore replay (including fast
commits) or wipe the journal, process orphan inodes, or persist error
information despite the read-only feature.  Recovery and orphan cleanup
override SB_RDONLY for ordinary read-only mounts, so that flag alone
cannot protect an image marked read-only.

Recognize the read-only feature while checking unknown RO_COMPAT bits,
but continue to reject any other unknown bit.  Check bigalloc geometry
before honoring the feature's forced-read-only policy.  Do not load the
journal for a read-only feature image: if recovery is required, fail the
mount unless noload was explicitly requested; otherwise leave the journal
and recovery state untouched.  Since a journal deliberately left unloaded
cannot use journal mount options, skip the no-journal option check for
this case.  Also skip orphan cleanup and prevent error paths from writing
the superblock.

These changes preserve normal read-only mounts, including clean images
with stored journal options, while preventing recovery and other writes
that would violate the on-disk read-only contract.

Fixes: 2cb5cc8b09c9 ("ext4: support read-only images")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/ext4.h       |  3 ++-
 fs/ext4/orphan.c     |  2 +-
 fs/ext4/super-test.c |  8 +++++++-
 fs/ext4/super.c      | 45 +++++++++++++++++++++++++++++----------------
 4 files changed, 39 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..c5b8291db984 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2402,7 +2402,8 @@ EXT4_FEATURE_INCOMPAT_FUNCS(casefold,		CASEFOLD)
 					 EXT4_FEATURE_RO_COMPAT_QUOTA |\
 					 EXT4_FEATURE_RO_COMPAT_PROJECT |\
 					 EXT4_FEATURE_RO_COMPAT_VERITY |\
-					 EXT4_FEATURE_RO_COMPAT_ORPHAN_PRESENT)
+					 EXT4_FEATURE_RO_COMPAT_ORPHAN_PRESENT |\
+					 EXT4_FEATURE_RO_COMPAT_READONLY)
 
 #define EXTN_FEATURE_FUNCS(ver) \
 static inline bool ext4_has_unknown_ext##ver##_compat_features(struct super_block *sb) \

diff --git a/fs/ext4/orphan.c b/fs/ext4/orphan.c
index 847eca2d866a..d5150d332a3b 100644
--- a/fs/ext4/orphan.c
+++ b/fs/ext4/orphan.c
@@ -401,7 +401,7 @@ void ext4_orphan_cleanup(struct super_block *sb, struct ext4_super_block *es)
 		return;
 	}
 
-	if (bdev_read_only(sb->s_bdev)) {
+	if (bdev_read_only(sb->s_bdev) || ext4_has_feature_readonly(sb)) {
 		ext4_msg(sb, KERN_ERR, "write access "
 			"unavailable, skipping orphan cleanup");
 		return;

diff --git a/fs/ext4/super-test.c b/fs/ext4/super-test.c
index 606798ef0258..c20417f8a0aa 100644
--- a/fs/ext4/super-test.c
+++ b/fs/ext4/super-test.c
@@ -490,7 +490,12 @@ static void test_feature_set_and_compatibility(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 1);
 	KUNIT_EXPECT_TRUE(test, sb_rdonly(sb));
 	sb->s_flags &= ~SB_RDONLY;
-	es->s_feature_ro_compat = orig_ro_compat;
+	es->s_feature_ro_compat = orig_ro_compat |
+		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_READONLY | 0x80000000U);
+	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 0);
+	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 1), 1);
+	es->s_feature_ro_compat = orig_ro_compat |
+		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_READONLY);
 
 	/* bigalloc requires extents and s_first_data_block == 0 on RW */
 	ext4_set_feature_bigalloc(sb);
@@ -506,6 +511,7 @@ static void test_feature_set_and_compatibility(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 1);
 	es->s_first_data_block = cpu_to_le32(SUPER_TEST_FIRST_DATA_BLK);
 	es->s_feature_ro_compat = orig_ro_compat;
+	sb->s_flags &= ~SB_RDONLY;
 	es->s_feature_incompat = orig_incompat;
 
 	/* Hurd creator OS sets HURD_COMPAT and rejects 64bit and ea_inode */

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..f2524d472c24 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -759,7 +759,8 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
 		jbd2_journal_abort(journal, -error);
 
-	if (!bdev_read_only(sb->s_bdev)) {
+	if (!bdev_read_only(sb->s_bdev) &&
+	    !ext4_has_feature_readonly(sb)) {
 		save_error_info(sb, error, ino, block, func, line);
 		/*
 		 * In case the fs should keep running, we need to writeout
@@ -1131,7 +1132,8 @@ __acquires(bitlock)
 		if (test_opt(sb, WARN_ON_ERROR))
 			WARN_ON_ONCE(1);
 		EXT4_SB(sb)->s_mount_state |= EXT4_ERROR_FS;
-		if (!bdev_read_only(sb->s_bdev)) {
+		if (!bdev_read_only(sb->s_bdev) &&
+		    !ext4_has_feature_readonly(sb)) {
 			save_error_info(sb, EFSCORRUPTED, ino, block, function,
 					line);
 			schedule_work(&EXT4_SB(sb)->s_sb_upd_work);
@@ -3747,12 +3749,6 @@ int ext4_feature_set_ok(struct super_block *sb, int readonly)
 	if (readonly)
 		return 1;
 
-	if (ext4_has_feature_readonly(sb)) {
-		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
-		sb->s_flags |= SB_RDONLY;
-		return 1;
-	}
-
 	/* Check that feature set is OK for a read-write mount */
 	if (ext4_has_unknown_ext4_ro_compat_features(sb)) {
 		ext4_msg(sb, KERN_ERR, "couldn't mount RDWR because of "
@@ -3774,6 +3770,11 @@ int ext4_feature_set_ok(struct super_block *sb, int readonly)
 			 "first_data_block\n");
 		return 0;
 	}
+	if (ext4_has_feature_readonly(sb)) {
+		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
+		sb->s_flags |= SB_RDONLY;
+		return 1;
+	}
 
 #if !IS_ENABLED(CONFIG_QUOTA) || !IS_ENABLED(CONFIG_QFMT_V2)
 	if (!readonly && (ext4_has_feature_quota(sb) ||
@@ -5623,7 +5624,16 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 	 * The first inode we look at is the journal inode.  Don't try
 	 * root first: it may be modified in the journal!
 	 */
-	if (!test_opt(sb, NOLOAD) && ext4_has_feature_journal(sb)) {
+	if (ext4_has_feature_readonly(sb) &&
+	    ext4_has_feature_journal_needs_recovery(sb) &&
+	    !test_opt(sb, NOLOAD)) {
+		ext4_msg(sb, KERN_ERR,
+			 "journal recovery required on read-only filesystem");
+		err = -EROFS;
+		goto failed_mount3a;
+	}
+	if (!test_opt(sb, NOLOAD) && ext4_has_feature_journal(sb) &&
+	    !ext4_has_feature_readonly(sb)) {
 		err = ext4_load_and_init_journal(sb, es, ctx);
 		if (err)
 			goto failed_mount3a;
@@ -5637,13 +5646,16 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 	} else {
 		const char *journal_option;
 
-		/* Nojournal mode, all journal mount options are illegal */
-		journal_option = ext4_has_journal_option(sb);
-		if (journal_option != NULL) {
-			ext4_msg(sb, KERN_ERR,
-				 "can't mount with %s, fs mounted w/o journal",
-				 journal_option);
-			goto failed_mount3a;
+		/* Skip journal option checks if a readonly image skips the journal. */
+		if (!ext4_has_feature_readonly(sb) ||
+		    !ext4_has_feature_journal(sb)) {
+			journal_option = ext4_has_journal_option(sb);
+			if (journal_option) {
+				ext4_msg(sb, KERN_ERR,
+					 "can't mount with %s, fs mounted w/o journal",
+					 journal_option);
+				goto failed_mount3a;
+			}
 		}
 
 		sbi->s_def_mount_opt &= ~EXT4_MOUNT_JOURNAL_CHECKSUM;
-- 
2.45.2
