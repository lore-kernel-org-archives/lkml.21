Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368463;
	b=OpQT6oMm6dR4ohrINeNf4+XPM2sMbb/vDMFfZVmdcQymNKVoX4PZ6HSE7BRruE29vMAm
	 WVEbcvMWV9aor4jNNNdNHD0ZjbRxdtCtgB6F1Y+MGSiQW2B+vLPMovQWtB1Qm3hs9M0Vy
	 85mW3JQWghvJ61EUzXF0gzt2etiToZ7mRZQhpF25EKbaB9D2j8pwr0TlqnTr7s+bZeW1/
	 c94zlhk3htpDKP0nYFgF2PpvjFNNsV5aJt3AdPOnxEcKeU87Zqk4bA1CsMJlM1ACWlUga
	 Ep5jh1wlUtayGzJ2v/wfG2J6V0vd6k+kVxQX+2b5hmiNNioSkQP/stnpQ6uEcIfit2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
	b=z+hdUKvvuhvBwuDfkaiuy+BNsUCXLozi828L9mMHHzuxXgHeGzrK9rqEOHDUtK0D77V2
	 VLfvxv7HKZVoEhcf+iqhrXgG9jjkwOLouCn4F2JpaIZ3BdZaGTY3eXhXrRBXydQ41KhjD
	 uQCkkXoX1+sOq09UT4HeXSThPNqaQcTX9ntlUhnizFah1S7lGCWr2J8atp3yPIHj8UXN4
	 cZz9KR6Ken7QA0ejeF7TDfDWb6pn1vmUJA8zdN1UgFRQFIBiQt5XPoCsKA2c5lSK260r9
	 E1KDcvrqtCex4CiTx4BKkd+3Djk51RCiKNLshJK4dNsQD54YRh/1KxDF3TUyYB7ixwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfZkb9CU;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53046606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53046606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfZkb9CU
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1627649c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368461; x=1797973261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
        b=KfZkb9CUj5B/qbxUf3t9d8ASKgZHd+cDQotKryd2DVe66GirT9m+f2BuQZC8Poly68
         XrVjs7wt7Npv9puAegJeEOOhm+NaKRtCMdZzYUS3KrAVf4fb0zV3JNz6AbCAYyNVR+j7
         gexldSGSgk/lbD8/80CMGmUfELUvMUjAWj29QBqWVh12NvruMlXYDNpryFBqikVn3yPv
         TJ7/OM/qvmazj+XE2+5NL/gi6LKy9bd5LjGRuySyjMEBY9oP4MvT8lHG35y7g6PtBd6u
         1Zq6VQEKQo0/oxDzGruXzt0/noEupUlxw6DkSL00KR8Z/GRE34F5bp8/o9u41nAhSzz3
         XPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368461; x=1797973261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
        b=ow9ufP119lvxKGkPzqacL4VGiUAPY0x+5A8g3zS7fiTJsp3SsOdAi1Sie1d9ghJ/Cf
         YFjOGmpxC+kyw1JOcRA29e5HIpyt+rQA0U33wm8bw3tHutteX+heKehSIK0CuX4megvt
         OLN8HokCHWu4tsRP8tjNbSBGPVyCqsFURp8omDLBtkNo9Or8wRYGad46Fp9a/JAQi/Sm
         gEpGWx3HV3QlBb7AvuJpV/RiKjcwluGOyqlZyjyHpn2NuqG5SXDbe21va0+OyreLQTRv
         CBbULjedK2A15bpX8OZWIL3+j4EdDDqRCMq+2o4PMZaNYkpw0hOcuO4yIL0S9BFvZ+9q
         YG9Q==
X-Forwarded-Encrypted: i=1; AL+hErEtVcc5btqAzQjaTMDvEu5Fxbr+56w6Rh2afhMYxEpYm6CNJX370G4lzbu5dYqY1Zxye4NsRRq3irP8/B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMSM6kFn6Uqr0IeBzunkzUjXJnUpyvyIlF2Afe1xgW7/gGRR1U
	vFUkt+A3lTM7OeLfXhUTmK5CwbXu5p9NqNFApz9/KPC6kkWbVDtYnQLe
X-Gm-Gg: AZFdTZdmBUlKpD4o0uQTA74lg9Pm7doFxXGm96hANrxaI9TULz2KK1vTUmXOyKRTTCW
	PUHqttKRCaw7Pv1aaI9IxbECdSJdOyNZIGYf2bAFfyKhQsJCaFOu6BBwfAS/DQxclzuB1eVx/dq
	Bz7KLl19vrrH33OCPfDTIlPmIwf15+D767iJUewW6UoQLOgaxCIzS30lgdXs+3RBEijkPrD5O44
	w/UuoR93picFrtqQiaf9JOjDRcVUNqhsHoJOcSu/OfiNXKr7tcoZbckWznKiDPdY5Qqqd9GNiCZ
	0VylQi24Cq9sFJbQICp3b0kPTjo/tTNuQcRPBj9Xlwgu1UwYDpB9EveDlxVTV8/HY5NP0gzazhd
	VYAMuVrhxIBurnfaiQL17MX+rqYRolIyGwslH+vW5b2TZOzBNKxMXOZjcNZN0sQKmlqHPRvd+OG
	Qlk1Lm/HpjS0RSqrk5qKNzuHtWd6qsaoymxhxNEDQCJVTnJDhaldqVlqVpNMoqD1GKWncmtOCvM
	8uq8WrBuWZYwXh+naAkbCe2bIMDFZ+GzDxydhl+JhHkBIClk7ZlborT6PUv6VxEnyyU778azIbg
	O7Ic9EoqtHabTfY9mD1lvOdUUNi5PDluIN9nhgVVkkVbKLpOwZMXrHPxd4WdMk8QdgK9ddI2QV7
	m78OkVyevreVx0pj6LkQtgq+2xdUZrsf6VHVE6w==
X-Received: by 2002:a05:7300:f691:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38a53be53a2mr903769eec.0.1797368460672;
        Tue, 15 Dec 2026 13:01:00 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1892573eec.19.2026.12.15.13.00.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:01:00 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: DaeMyung Kang <charsyam@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] ntfs: apply the mount options of a remount
Date: Tue, 15 Dec 2026 13:00:57 -0800
Message-Id: <20261215210057.38494-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

A remount parses its options into a new struct ntfs_volume, which
ntfs_reconfigure() never reads.  So a remount accepts every option and
applies none of them:

  # mount -t ntfs /dev/vda /mnt
  # mount -o remount,uid=1000,windows_names /dev/vda /mnt
  # grep -c 'uid=1000.*windows_names' /proc/mounts
  0
  # touch /mnt/PRN
  # ls /mnt
  PRN

Record which options a remount names and copy those to the volume at
the end of ntfs_reconfigure().  The other options keep their value.
uid, gid and the masks then apply to the inodes that are read after
the remount.

The character set and the case sensitivity cannot change while the
volume is mounted.  Accept them with the value in use, which mount(8)
passes on every remount, and refuse another value, as
streams_interface and mft_zone_multiplier do.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: apply only the options that the remount names, as ext4 does. v1
copied the options of the volume into the context when it was created
and installed all of them, so a context made with fspick() before
another remount undid that remount (found by DaeMyung Kang).
v1: https://lore.kernel.org/r/20261214223409.44282-1-evanfengff@gmail.com

On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) as v1 was, with the
same results, and with the case of the review for 15 options: the
option of the other remount stays (with v1 it was lost). Also on a
kernel with KASAN and lockdep: no report.
Found and written with the help of an AI coding assistant.

 fs/ntfs/super.c  | 70 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/volume.h |  2 ++
 2 files changed, 72 insertions(+)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 1e60d68e376d..f482a492c655 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		break;
 	case Opt_nls:
 	case Opt_charset:
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+			if (!strcmp(param->string,
+				    NTFS_SB(fc->root->d_sb)->nls_map->charset))
+				break;
+			ntfs_warning(fc->root->d_sb,
+				     "Cannot change iocharset on remount.");
+			return -EINVAL;
+		}
 		if (vol->nls_map)
 			unload_nls(vol->nls_map);
 		vol->nls_map = load_nls(param->string);
@@ -292,19 +300,70 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		return -EINVAL;
 	}
 
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		__set_bit(opt, &vol->remount_opts);
 	return 0;
 }
 
+static const struct {
+	u8 opt;
+	u8 flag;
+} ntfs_flag_options[] = {
+	{ Opt_show_sys_files, NV_ShowSystemFiles },
+	{ Opt_show_meta, NV_ShowSystemFiles },
+	{ Opt_sys_immutable, NV_SysImmutable },
+	{ Opt_nohidden, NV_ShowHiddenFiles },
+	{ Opt_hide_dot_files, NV_HideDotFiles },
+	{ Opt_check_windows_names, NV_CheckWindowsNames },
+	{ Opt_discard, NV_Discard },
+	{ Opt_disable_sparse, NV_DisableSparse },
+	{ Opt_native_symlink, NV_NativeSymlinkRel },
+	{ Opt_symlink, NV_SymlinkNative },
+};
+
+static void ntfs_apply_options(struct ntfs_volume *vol,
+			       const struct ntfs_volume *new)
+{
+	unsigned long opts = new->remount_opts;
+	int i;
+
+	if (opts & BIT(Opt_uid))
+		vol->uid = new->uid;
+	if (opts & BIT(Opt_gid))
+		vol->gid = new->gid;
+	if (opts & (BIT(Opt_umask) | BIT(Opt_fmask)))
+		vol->fmask = new->fmask;
+	if (opts & (BIT(Opt_umask) | BIT(Opt_dmask)))
+		vol->dmask = new->dmask;
+	if (opts & BIT(Opt_errors))
+		vol->on_errors = new->on_errors;
+	if (opts & BIT(Opt_preallocated_size))
+		vol->preallocated_size = new->preallocated_size;
+	for (i = 0; i < ARRAY_SIZE(ntfs_flag_options); i++) {
+		if (opts & BIT(ntfs_flag_options[i].opt))
+			assign_bit(ntfs_flag_options[i].flag, &vol->flags,
+				   test_bit(ntfs_flag_options[i].flag,
+					    &new->flags));
+	}
+}
+
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
 static int ntfs_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
 	struct ntfs_volume *vol = NTFS_SB(sb);
+	struct ntfs_volume *new = fc->s_fs_info;
 	int err;
 
 	ntfs_debug("Entering with remount");
 
+	if (new->remount_opts & (BIT(Opt_case_sensitive) | BIT(Opt_nocase)) &&
+	    NVolCaseSensitive(new) != NVolCaseSensitive(vol)) {
+		ntfs_warning(sb, "Cannot change case sensitivity on remount.");
+		return -EINVAL;
+	}
+
 	err = sync_filesystem(sb);
 	if (err) {
 		ntfs_warning(sb, "Failed to sync the filesystem.");
@@ -415,6 +474,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
 		}
 	}
 
+	ntfs_apply_options(vol, new);
+	if (fc->sb_flags & SB_POSIXACL)
+		sb->s_flags |= SB_POSIXACL;
+	if (NVolDisableSparse(vol))
+		vol->preallocated_size = 0;
+	if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
+		ntfs_warning(sb,
+			"Discard requested but device does not support discard.  Discard disabled.");
+		NVolClearDiscard(vol);
+	}
+
 	ntfs_debug("Done.");
 	return 0;
 }
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd9..6374c0b37820 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -93,6 +93,7 @@
  * @lcn_empty_bits_per_page: Number of empty bits per page in the LCN bitmap.
  * @precalc_work: Work structure for background pre-calculation tasks.
  * @preallocated_size: reallocation size (in bytes).
+ * @remount_opts: Options named by a remount, one bit for each Opt_* value.
  */
 struct ntfs_volume {
 	struct super_block *sb;
@@ -167,6 +168,7 @@ struct ntfs_volume {
 	unsigned int *lcn_empty_bits_per_page;
 	struct work_struct precalc_work;
 	loff_t preallocated_size;
+	unsigned long remount_opts;
 };
 
 /*

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

