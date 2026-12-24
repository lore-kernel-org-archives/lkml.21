Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074955;
	b=KZzRI9ipVjA1O4Awb70Fg6dtIPHwucSElOvFu9ZfC73CidukgD61xhC55TYR5q5hTorV
	 uWyFHFPuazycreQQRXWXJlTJ/sXmFXYJF8vgTM0KCjt25gSDu6j6+kyrkZKpK4cYPQADq
	 EcpBXMAO1ESMm8m78+51yYfHKXPLYdNSipq2MKLHHhF7QvErKAjc1ZYfC2dHDsB2jVNM2
	 d157yhWNoHHo8c0jBzv75fDbI4zy0qCyazcN0fEe69L9UwvxlR0OQyI80KjaorlM/BvFX
	 V4eFvcc8fz4Ld+WiEwQKPEMsXdeOf1l3DJ3Z9tYfCTwZzIauF9G37xqmGjb/1bDEAwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
	b=zlb3qin2tPinXAY4I6vpedEBZJyalq72kGLzQHlYnc5j7P7xWg+RrzYakI4bDLWfzkGr
	 B2hTCAUkDXm7zc++ZBudYparscujfu6ShnBYmn9PKRdTGuIWi9OqwBNaonY59miPQm4KR
	 HskZ8hclhEmAaIo0+FUlCC71ETmHXgOWS81OG7oCT1xS3eBiOLMRQ64tQ0cz+NiH4Yqi0
	 t18fUixS4Jat4nR1hubeekUjiH51bLK9PTqmmpM0BQeRfzb4Kn5CF8wgHoVDZUoE2tvXk
	 /vuhnQ9UOJAkCkMeTNc/1aXDE62leK3/rWfbG6NypzDbbVzH+6Qt7Ll2xCsMn6Wgyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNKsMP6o;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916D6606A680
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916D6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNKsMP6o
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1462552eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074953; x=1798679753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
        b=YNKsMP6oWea+VcSP8aZWl0EN1FiTi1la+fB4gTIL7qTMO7+IySzTZgXdYtGGfe6Lny
         0MjhOl/vrouBUPrFx9lBZC/YTIdV+/fiO1G21lCce8v+9ViyEi785XI1oxvV3yoIO+mT
         T45CVdHxz/OZM3WDGVYTbdOHVacg12kgpFkAGN7Z2YqYHUY/YmZMzkYDyTpKNkiTl01U
         dMxYC8MgyiYdSC9JVmtN6PXgncdmQuFcjukDJSPCyfzwiy58li18H2+ZVMQul9wegUMd
         cGNhboka9LbPco8z/hu3swY7IHiP98WtTL3v8CcWuZ30qb/MS9PjAZqiOBH5dBL/lHqI
         M+wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074953; x=1798679753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
        b=g2O63PoA7eiMFbXXAgrLpd6DAJThNdKtQnSNNGvcwQAi2oWcRaSpJwMNwef3fr80Rj
         BVkJkvrRWKgMKCF15ONaQ1Vpot4bkuu80H5R6MFEYwnBtmsA8j4cj8aFMLSGcD3Jnqc/
         KhtX/FvZ7PrWuD/Jy/wX6QT4GgmGlDi3euJ/wP8xQoL+bih/MCBv9kaL/DRw6Yz4LIGG
         o/WVMf/uOZseGf8dtqhiBLS3istc8pJD96aOMLqDNNnV4PpdPNnyJQDUdAwsI1BETl0Z
         FMHGNKbXhW4X765Je4ing5RQy4gub+ok418jNmQdmQpUlXVdVuwdLMNZePsjAhfj4dnV
         HEKg==
X-Forwarded-Encrypted: i=1; AL+hErGhzJVP1e4GL6sHrtFuW3KoZe2jqX1LdrPC8ue+zeTR0WVXau0rPUfPw4zOejUychb11R7K/+uExMas9RM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLe3JvmD/hn9CSapDu1We2M/v+YqCnIuAfpDyOqnFr278mhvGo
	qRBj1XFbhS6HZWsF5P8akUFmGiupCkyaLGbFm+fB8zYgvciMx55qmN96
X-Gm-Gg: AZFdTZdt5zgqEaQCujnIeU8jHbssV+pNPhyGxWtsU4rwSKGXIfSZx2dFf/eY4rW00UR
	Dv5Y0tdoO8QqGDa2TuF33t788UJBjbpnVSebnScjhaX10Z3B6bccgC12LGAGNSHh1N+7B2HhOZQ
	4fY3KzQU4fsXopi1+gQgf7Wj5q3ElLCfk4eJNgCJLdtFO6BVRlL9ORfnaKN+yH3T7xx2IFFl7mu
	Uh7gzz3OZwe5ehUr/18804BjknwMukMy5yfn0xjKf4DRPn+3IXZQcCZAVDopw7neDOKdMSKDiRA
	Ez53+WbxGUNjQYnIXhPUiN+N7CfzjGE7LGu43ORM0sbPE05C1w+OOYqAm5JB5N+E5l0pUc/7M5N
	blFpdJLRIESI3X2ukCXdv6JQExWvlKqxczTymeQHEMojM46kAV4DG34hS53UzYnWFE4EycxHgxk
	3+r/bXjNMZSpLhyREAfKlRAIFVf4x1maz2VuvTIRWZDegV2vxE74r8CQYbPUiJmQFhzzQcwlHCl
	fq04Hpplzr2ynPOL4c5qYlm4e5kj5jUtt6bUsXx8DB2EMyEtbfpQBp8c3YOW12B+DXltsG+4VYj
	htFW0ZfHpGLmA6X3bXh8mQg4IXZCnillEHccn/Q8H3bgxHzrTfxKp1ZGeT0VHOL6TUF7IRkMxj5
	WsfBadLQgr3Xs+zs=
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr10304713eec.26.1798074953328;
        Wed, 23 Dec 2026 17:15:53 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm49355868eec.9.2026.12.23.17.15.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:15:53 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 09:15:49 +0800
Message-ID: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
$Reparse and $ObjId system files, and reject keys that do not cover the
file_name_length of the file name attribute in ntfs_collate_file_name().
Pass the real attribute value length when updating file names in
ntfs_inode_sync_filename().

It is still possible for a crafted $Reparse or $ObjId inode with an
unnamed $DATA attribute to skip the view index validation when it is
loaded.  Reject such inodes when opening the view index, validate the
index root and entries and their collation rule in ntfs_index_lookup()
and ntfs_read_locked_index_inode(), and reject unsupported index block
sizes before using them.

Fixes: af0db57d4293 ("ntfs: update inode operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/collate.c   | 15 ++++++++++++--
 fs/ntfs/index.c     | 48 +++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/inode.c     | 41 +++++++++++++++++++++++++++++++++-----
 fs/ntfs/object_id.c |  9 +++++++++
 fs/ntfs/reparse.c   |  9 +++++++++
 5 files changed, 115 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 5417288..02d1b9a 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -90,16 +90,27 @@ static int ntfs_collate_ntofs_ulongs(struct ntfs_volume *vol,
  * ntfs_collate_file_name - Which of two filenames should be listed first
  * @vol: ntfs volume
  * @data1: first filename to collate
- * @data1_len: length in bytes of @data1(unused)
+ * @data1_len: length in bytes of @data1
  * @data2: second filename to collate
- * @data2_len: length in bytes of @data2(unused)
+ * @data2_len: length in bytes of @data2
  */
 static int ntfs_collate_file_name(struct ntfs_volume *vol,
 		const void *data1, const u32 data1_len,
 		const void *data2, const u32 data2_len)
 {
+	const struct file_name_attr *fn1 = data1;
+	const struct file_name_attr *fn2 = data2;
 	int rc;
 
+	if (data1_len < offsetof(struct file_name_attr, file_name) ||
+	    data2_len < offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+	if (fn1->file_name_length * sizeof(__le16) >
+	    data1_len - offsetof(struct file_name_attr, file_name) ||
+	    fn2->file_name_length * sizeof(__le16) >
+	    data2_len - offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+
 	rc = ntfs_file_compare_values(data1, data2,
 				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..af792d0 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -20,6 +20,8 @@
 #include "index.h"
 #include "ntfs.h"
 #include "attrlist.h"
+#include "object_id.h"
+#include "reparse.h"
 
 /*
  * ntfs_index_entry_inconsistent - Check the consistency of an index entry
@@ -910,6 +912,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	struct index_root *ir;
 	struct index_entry *ie;
 	struct index_block *ib = NULL;
+	struct attr_record *a;
 	int err = 0;
 
 	ntfs_debug("Entering\n");
@@ -923,7 +926,23 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	if (!ir)
 		return -EIO;
 
+	a = icx->actx->attr;
+	if (ntfs_index_root_inconsistent(ni->vol, a, ir, ni->mft_no)) {
+		err = -EIO;
+		ntfs_error(sb, "Index root in inode %llu is corrupt.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
 	icx->block_size = le32_to_cpu(ir->index_block_size);
+	if (!is_power_of_2(icx->block_size) ||
+	    icx->block_size > PAGE_SIZE) {
+		err = -EOPNOTSUPP;
+		ntfs_error(sb, "Invalid index block size (%u) in inode %llu.",
+			   icx->block_size,
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
 	if (icx->block_size < NTFS_BLOCK_SIZE) {
 		err = -EINVAL;
 		ntfs_error(sb,
@@ -932,6 +951,35 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 		goto err_out;
 	}
 
+	if (icx->name_len == 4 &&
+	    !memcmp(icx->name, I30, 4 * sizeof(__le16)) &&
+	    (ir->type != AT_FILE_NAME ||
+	     ir->collation_rule != COLLATION_FILE_NAME)) {
+		err = -EIO;
+		ntfs_error(sb, "Invalid $I30 index root in inode %llu.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+	if (icx->name_len == 2 &&
+	    (!memcmp(icx->name, reparse_index_name, 2 * sizeof(__le16)) ||
+	     !memcmp(icx->name, objid_index_name, 2 * sizeof(__le16))) &&
+	    (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS)) {
+		err = -EIO;
+		ntfs_error(sb, "Invalid view index root in inode %llu.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
+	if (ntfs_index_entries_inconsistent(ni->vol, &ir->index,
+					    icx->block_size,
+					    ir->collation_rule,
+					    ni->mft_no)) {
+		err = -EIO;
+		ntfs_error(sb, "Index entries in inode %llu are corrupt.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
 	if (ni->vol->cluster_size <= icx->block_size)
 		icx->vcn_size_bits = ni->vol->cluster_size_bits;
 	else
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..09d8d75 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,12 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				err = -EIO;
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
@@ -1196,16 +1202,21 @@ view_index_meta:
 			 */
 			extend_sys = ntfs_is_extended_system_file(ctx);
 			if (extend_sys > 0) {
-				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
+				if (extend_sys == 2 || extend_sys == 3) {
+					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
+						ntfs_error(vi->i_sb,
+							"View index inode is not marked as a view index.");
+						err = -EIO;
+						goto unm_err_out;
+					}
 					if (extend_sys == 2) {
 						name = reparse_index_name;
 						name_len = 2;
-						goto view_index_meta;
-					} else if (extend_sys == 3) {
+					} else {
 						name = objid_index_name;
 						name_len = 2;
-						goto view_index_meta;
 					}
+					goto view_index_meta;
 				}
 				goto no_data_attr_special_case;
 			}
@@ -1739,6 +1750,24 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi, struct inode *vi)
 		goto unm_err_out;
 	}
 
+	if (ni->name_len == 4 &&
+	    !memcmp(ni->name, I30, 4 * sizeof(__le16))) {
+		if (ir->type != AT_FILE_NAME ||
+		    ir->collation_rule != COLLATION_FILE_NAME) {
+			ntfs_error(vi->i_sb,
+				   "$I30 index root has invalid type or collation rule.");
+			goto unm_err_out;
+		}
+	} else if (ni->name_len == 2 &&
+		   (!memcmp(ni->name, reparse_index_name, 2 * sizeof(__le16)) ||
+		    !memcmp(ni->name, objid_index_name, 2 * sizeof(__le16)))) {
+		if (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+			ntfs_error(vi->i_sb,
+				   "View index root has invalid type or collation rule.");
+			goto unm_err_out;
+		}
+	}
+
 	ni->itype.index.collation_rule = ir->collation_rule;
 	ntfs_debug("Index collation rule is 0x%x.",
 			le32_to_cpu(ir->collation_rule));
@@ -2858,7 +2887,9 @@ int ntfs_inode_sync_filename(struct ntfs_inode *ni)
 			continue;
 		}
 
-		err = ntfs_index_lookup(fn, sizeof(struct file_name_attr), ictx);
+		err = ntfs_index_lookup(fn,
+				le32_to_cpu(ctx->attr->data.resident.value_length),
+				ictx);
 		if (err) {
 			ntfs_debug("Index lookup failed, inode %llu",
 					index_ni->mft_no);
diff --git a/fs/ntfs/object_id.c b/fs/ntfs/object_id.c
index 89002c3..bc2e44f 100644
--- a/fs/ntfs/object_id.c
+++ b/fs/ntfs/object_id.c
@@ -79,6 +79,15 @@ static struct ntfs_index_context *open_object_id_index(struct ntfs_volume *vol)
 	if (IS_ERR(vi))
 		goto put_dir_vi;
 
+	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
+	    NTFS_I(vi)->name != objid_index_name ||
+	    NTFS_I(vi)->name_len != 2 ||
+	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
+		ntfs_error(vol->sb, "$ObjId inode is not a valid view index.");
+		iput(vi);
+		goto put_dir_vi;
+	}
+
 	xo = ntfs_index_ctx_get(NTFS_I(vi), objid_index_name, 2);
 	if (!xo)
 		iput(vi);
diff --git a/fs/ntfs/reparse.c b/fs/ntfs/reparse.c
index 2a64802..e64b801 100644
--- a/fs/ntfs/reparse.c
+++ b/fs/ntfs/reparse.c
@@ -648,6 +648,15 @@ static struct ntfs_index_context *open_reparse_index(struct ntfs_volume *vol)
 	if (IS_ERR(vi))
 		goto put_dir_vi;
 
+	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
+	    NTFS_I(vi)->name != reparse_index_name ||
+	    NTFS_I(vi)->name_len != 2 ||
+	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
+		ntfs_error(vol->sb, "$Reparse inode is not a valid view index.");
+		iput(vi);
+		goto put_dir_vi;
+	}
+
 	xr = ntfs_index_ctx_get(NTFS_I(vi), reparse_index_name, 2);
 	if (!xr)
 		iput(vi);
-- 
2.50.1 (Apple Git-155)

