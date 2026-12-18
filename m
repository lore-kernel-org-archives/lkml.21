Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590647;
	b=PAesjoX6QIkZYrIYzZQmEbBWdkcGCmcLH4FDSPBL0VSoD5FfmIV3f7N/5OY6+Z3GgbTg
	 iMur+ATOlpMKmfA+gDVf0mmnaNtvW/qrFkh42LOPASdsBm3qUeKwKrB4wKqm+Ani4xK5R
	 HD/JbrJjxTeuoK5MCk2i/l1GcrA+NJzB2yEhGrBfxTVayt3mNK3NLYZzEh1wNVaCh44rH
	 bc+qUkLPVt/VWe6dYfvcmI3nOPVt/2x8PbKWkeOQHkVojjBgx7A2qTZzl2vB1s5sp/1oM
	 wKyadFof3kjHPhAPoqG/YsC3jmtjXTgeRWWHSWXetnkl5HgjUfuQjLc8yUTEGFeVRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
	b=ps6Nc1ckbuFSLZ4CN6G9K5Myf9vlFnDbtE50+JUtaSpjvBKSQvHPm9J5eMnR1oJrEcIS
	 b+yLoneWZ7dki+pIJ9H7AFN2ewjAtoGnp2k4ZcfM6x5941tqh/kBDLMlY0qS/rwRqZOGK
	 /ZnyK9BImRD+D/QEu/GDwWM1ltuL+G5US+u+82UBma4t/RgSRW6RCsEvB854bbZv3ibSe
	 quI655220qJbNzWImKbjpJfLOVMrQNnN9/qsJ63eq94K9zFO9qakL6rIV90rR4Xl1PD8o
	 3c5psrYgst0oasR+dU4upRMJ5njlfv9/5mQYyGQd7Ysfy89u/SW2mhwkdPjf9RD6LsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH8uVN6G;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A448606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A448606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH8uVN6G
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so439118c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590645; x=1798195445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
        b=fH8uVN6GBFr/cm/cIPOBzpmZjD9eqiqcGgGWrZ0zT99sa5PZhoqpy93cLkqr2QK5xs
         7kAo6XsYQQBRJR+P6aClHPnbVy1/P684O3XClmlLAIsq5z9BnFY14hsWMOj1uOkV2/Iv
         v58goEknw7IAcG9p26egLMF4OIV0VnVVGfudSjOd5VHh7DjVJGlAOEZImFeL7sGRv7Kk
         O/TCjkzA5m3GxDIGE3a9AJ1TrzcMsQxJxQI33BFIHvdtPk6hKzmN5bpYX+RqcY7SCFlc
         GSsi45Nf24fzkDz80jDYW0FmTNe0ARMKzNkGu57eu/B9lWp6lyPjYrJFioCdeq0gP/91
         kUIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590645; x=1798195445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
        b=Jr+dstlwRrEPWk791RixpbsSjLL/NL/9d7VExO//WUjar5miEwH2wTehk7ECgZSfIU
         RsNhxcn8AoJQjSPDI7pmtLDrNlnRyZfQqpEsxSIvD8+vQ12X8VI3NjTtlbJqmTSnyWgu
         i1mtg+esaLVDxeW0tAyftjh95CCzEJT69RBbrhLT4a0c1FBiQjAE4eYRmCQHcyIWr+ru
         qxKEUnL/VFzS0IBW1WPwMgikByAQY8Zy4hSEfuMMqMYRXgrt6BqmJxkix/0blEzim+Eo
         lL/RiawXnGTU8PB3Mb+TN0IvimqAKTyd64k7t52scbUzQOQB6RrLm0P6pyqCTki3UYEB
         adWw==
X-Forwarded-Encrypted: i=1; AL+hErEKat8+5QeCZ51B8pVjUkrp9Ct/ZxmPUm5Z9GKuWscfi3VrtmSswRNIVtOA5fhhPJDBU8Fq+hdINXqnvhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4rsDyprkLXYNLGIf978Bqw2mp3IfEixTT0TAbQ4JH4zLSKh/0
	nVDCtqVaWXNKwFLASVU5Psc+u3w3RwUv3mpjexZPeV6WX0hhhJVSnK8y
X-Gm-Gg: AZFdTZegjrldUJX1ESLdxAhqQIIBoGDJynReLo4nZyRhs38jVr/mZEMjub8QSgsPd4/
	2MBxWgzktug54vdPqTKpUSCFFycWyt/IC4O2l+cVb+yl/Tj4DTzpjKH8LI3duf/bjnACIwe8mbl
	ehg9QEnS2eP2pgUFQ6td831nDlFA98W2FnTxJmBVkQrqEWaH7fi4qzTGCVkkevvJyGtpzVyXFb7
	ZLJT5RYz0UXv1iLbbDOdajHU89212BJR4x6ogczRdvt9Zqcbga76Rrd5dORi29NydLKLw4Gejjy
	SK4MZweLthOw+JAAdvh6+TC8DgwEiQD/kWQkSY9l660DJXBF3lgRiFgzejkUdOzuzgP82kOvNYD
	d51anSUiVdy1T04YAsJ34FuIfMdB5gIV4R/CKXHMt+duN53KCCmX7B9rCS6SlHxU9Kw31Azbv8w
	0/soVrHksFvGtR4nncgq4QQwiwVuPk8HIeorAkyCzFYGMmEw28hJjn+43wb6FvFfFYQheJNUpQW
	tQx2RWSvTjP0nON8WVAiUbZ/NGh9ctwY/B7z/cNZSeV+yUrUyMTNj+XooArvw+t5z4YoIYioM37
	uNghFPZO3Axalv6XYEDNvkKCFdnY4R3guOTkQGv1bCoPmDSPCuATyzm8q47VUaGM4sBRFKjATLp
	JdAT7kT9O11BC3PgccFyWOfcwFXPy4V/E0J51kKCJfrQR2dOchcGP9WJefzrzUuaFPzCjtCLq8v
	7sVzFx2Q==
X-Received: by 2002:a05:7300:80d2:b0:389:f691:d3f4 with SMTP id 5a478bee46e88-38a84d78870mr2172266eec.15.1797590645013;
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:04 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 01/10] filelock: move nfsd's delegation bloom filters into file locking
Date: Fri, 18 Dec 2026 10:43:46 +0000
Message-ID: <20261218104355.47010-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

nfsd keeps two bloom filters of recently recalled delegations so it does
not grant them again immediately. Move the filters to fs/locks.c so nfsd
and F_SETDELEG can use the same lookup and insertion functions.

The nfsd filter currently hashes a knfsd_fh, which the file locking code
cannot construct. Hash the filehandle that exportfs_encode_fid() returns
for the inode instead, and the inode number and i_generation if it
returns none. Different knfsd filehandles of one inode now share an
entry, while inodes that differ only in their filehandles, such as files
in btrfs snapshots, keep separate entries. FILE_LOCKING selects EXPORTFS
for this, as FHANDLE and FANOTIFY do.

Encoding a filehandle may sleep, so callers compute the key in sleepable
context and keep it. nfsd computes it the first time it tries to grant a
delegation on a file and keeps it in nfs4_file, so the asynchronous
recall callback can record it without dereferencing fi_inode after the
delegation has been returned. An OPEN that does not try to grant a
delegation does not encode a filehandle.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/Kconfig               |   1 +
 fs/locks.c               | 124 +++++++++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c      |  92 ++++++-----------------------
 fs/nfsd/state.h          |   2 +
 include/linux/filelock.h |  17 ++++++
 5 files changed, 162 insertions(+), 74 deletions(-)

diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..f8981917773a 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -114,6 +114,7 @@ config EXPORTFS_BLOCK_OPS
 config FILE_LOCKING
 	bool "Enable POSIX file locking API" if EXPERT
 	default y
+	select EXPORTFS
 	help
 	  This option enables standard file locking support, required
 	  for filesystems like NFS and for the flock() system
diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..af00c9f6ccc9 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -49,6 +49,7 @@
  *
  */
 #include <linux/capability.h>
+#include <linux/exportfs.h>
 #include <linux/file.h>
 #include <linux/fdtable.h>
 #include <linux/filelock.h>
@@ -61,6 +62,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -1486,6 +1488,128 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
 	return error;
 }
 
+/*
+ * When we recall a delegation, we should be careful not to hand it
+ * out again straight away.
+ * To ensure this we keep a pair of bloom filters ('new' and 'old')
+ * in which the filehandles of recalled delegations are "stored".
+ * If a filehandle appear in either filter, a delegation is blocked.
+ * When a delegation is recalled, the filehandle is stored in the "new"
+ * filter.
+ * Every 30 seconds we swap the filters and clear the "new" one,
+ * unless both are empty of course.  This results in delegations for a
+ * given filehandle being blocked for between 30 and 60 seconds.
+ *
+ * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
+ * low 3 bytes as hash-table indices.
+ *
+ * 'blocked_delegations_lock', which is always taken in block_delegations(),
+ * is used to manage concurrent access.  Testing does not need the lock
+ * except when swapping the two filters.
+ */
+static DEFINE_SPINLOCK(blocked_delegations_lock);
+static struct bloom_pair {
+	int	entries, old_entries;
+	time64_t swap_time;
+	int	new; /* index into 'set' */
+	DECLARE_BITMAP(set[2], 256);
+} blocked_delegations;
+
+/**
+ * delegation_hash - return the key of an inode in the delegation filters
+ * @inode: inode to get the key of
+ *
+ * The key is a hash of the filehandle that exportfs encodes for @inode, so
+ * inodes that differ only in their filehandles, such as files in btrfs
+ * snapshots, get different keys. If no filehandle can be encoded, the
+ * inode number and i_generation are hashed instead.
+ *
+ * Callers keep the key, so that they can look it up or note a recall while
+ * holding a spinlock or after the inode is gone.
+ *
+ * Context: May sleep.
+ * Return: the key of @inode.
+ */
+u32 delegation_hash(struct inode *inode)
+{
+	u32 fh[MAX_HANDLE_SZ / 4] = {};
+	int len = ARRAY_SIZE(fh);
+	int type;
+
+	might_sleep();
+	type = exportfs_encode_fid(inode, (struct fid *)fh, &len);
+	if (type > 0 && type < FILEID_INVALID)
+		return jhash2(fh, len, inode->i_sb->s_dev);
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino),
+			    inode->i_generation, inode->i_sb->s_dev);
+}
+EXPORT_SYMBOL_GPL(delegation_hash);
+
+/**
+ * delegation_blocked - check whether delegations with a key are blocked
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	if (bd->entries == 0)
+		return false;
+	if (ktime_get_seconds() - bd->swap_time > 30) {
+		spin_lock(&blocked_delegations_lock);
+		if (ktime_get_seconds() - bd->swap_time > 30) {
+			bd->entries -= bd->old_entries;
+			bd->old_entries = bd->entries;
+			bd->new = 1-bd->new;
+			memset(bd->set[bd->new], 0,
+			       sizeof(bd->set[0]));
+			bd->swap_time = ktime_get_seconds();
+		}
+		spin_unlock(&blocked_delegations_lock);
+	}
+	if (test_bit(hash&255, bd->set[0]) &&
+	    test_bit((hash>>8)&255, bd->set[0]) &&
+	    test_bit((hash>>16)&255, bd->set[0]))
+		return true;
+
+	if (test_bit(hash&255, bd->set[1]) &&
+	    test_bit((hash>>8)&255, bd->set[1]) &&
+	    test_bit((hash>>16)&255, bd->set[1]))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(delegation_blocked);
+
+/**
+ * block_delegations - block new delegations after a recall
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * New delegations with key @hash are refused for the next 30 to 60
+ * seconds.
+ */
+void block_delegations(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	spin_lock(&blocked_delegations_lock);
+	__set_bit(hash&255, bd->set[bd->new]);
+	__set_bit((hash>>8)&255, bd->set[bd->new]);
+	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	if (bd->entries == 0)
+		bd->swap_time = ktime_get_seconds();
+	bd->entries += 1;
+	spin_unlock(&blocked_delegations_lock);
+}
+EXPORT_SYMBOL_GPL(block_delegations);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..e383c2ceebc3 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -41,7 +41,6 @@
 #include <linux/ratelimit.h>
 #include <linux/sunrpc/svcauth_gss.h>
 #include <linux/sunrpc/addr.h>
-#include <linux/jhash.h>
 #include <linux/string_helpers.h>
 #include <linux/fsnotify.h>
 #include <linux/rhashtable.h>
@@ -1195,81 +1194,24 @@ static void nfs4_free_deleg(struct nfs4_stid *stid)
 	atomic_long_dec(&nn->nfsd_delegations);
 }
 
-/*
- * When we recall a delegation, we should be careful not to hand it
- * out again straight away.
- * To ensure this we keep a pair of bloom filters ('new' and 'old')
- * in which the filehandles of recalled delegations are "stored".
- * If a filehandle appear in either filter, a delegation is blocked.
- * When a delegation is recalled, the filehandle is stored in the "new"
- * filter.
- * Every 30 seconds we swap the filters and clear the "new" one,
- * unless both are empty of course.  This results in delegations for a
- * given filehandle being blocked for between 30 and 60 seconds.
- *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
- *
- * 'blocked_delegations_lock', which is always taken in block_delegations(),
- * is used to manage concurrent access.  Testing does not need the lock
- * except when swapping the two filters.
- */
-static DEFINE_SPINLOCK(blocked_delegations_lock);
-static struct bloom_pair {
-	int	entries, old_entries;
-	time64_t swap_time;
-	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
-} blocked_delegations;
-
-static int delegation_blocked(struct knfsd_fh *fh)
-{
-	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
-
-	if (bd->entries == 0)
-		return 0;
-	if (ktime_get_seconds() - bd->swap_time > 30) {
-		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
-		spin_unlock(&blocked_delegations_lock);
-	}
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
-		return 1;
-
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
-		return 1;
-
-	return 0;
-}
-
-static void block_delegations(struct knfsd_fh *fh)
+static void nfsd4_file_set_deleg_key(struct nfs4_file *fp)
 {
+	bool valid;
 	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
 
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
+	spin_lock(&fp->fi_lock);
+	valid = fp->fi_deleg_hash_valid;
+	spin_unlock(&fp->fi_lock);
+	if (valid)
+		return;
 
-	spin_lock(&blocked_delegations_lock);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
-	if (bd->entries == 0)
-		bd->swap_time = ktime_get_seconds();
-	bd->entries += 1;
-	spin_unlock(&blocked_delegations_lock);
+	hash = delegation_hash(fp->fi_inode);
+	spin_lock(&fp->fi_lock);
+	if (!fp->fi_deleg_hash_valid) {
+		fp->fi_deleg_hash = hash;
+		fp->fi_deleg_hash_valid = true;
+	}
+	spin_unlock(&fp->fi_lock);
 }
 
 static struct nfs4_delegation *
@@ -1282,7 +1224,8 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
-	if (delegation_blocked(&fp->fi_fhandle))
+	nfsd4_file_set_deleg_key(fp);
+	if (delegation_blocked(fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
@@ -5599,6 +5542,7 @@ static void nfsd4_file_init(const struct svc_fh *fh, struct nfs4_file *fp)
 	memset(fp->fi_access, 0, sizeof(fp->fi_access));
 	fp->fi_aliased = false;
 	fp->fi_inode = d_inode(fh->fh_dentry);
+	fp->fi_deleg_hash_valid = false;
 #ifdef CONFIG_NFSD_PNFS
 	INIT_LIST_HEAD(&fp->fi_lo_states);
 	atomic_set(&fp->fi_lo_recalls, 0);
@@ -6386,7 +6330,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
 	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
 					  nfsd_net_id);
 
-	block_delegations(&dp->dl_stid.sc_file->fi_fhandle);
+	block_delegations(dp->dl_stid.sc_file->fi_deleg_hash);
 
 	/*
 	 * We can't do this in nfsd_break_deleg_cb because it is
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..ae7a1ffb95ad 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -813,6 +813,8 @@ struct nfs4_file {
 	struct nfsd_file	*fi_rdeleg_file;
 	int			fi_delegees;
 	struct knfsd_fh		fi_fhandle;
+	u32			fi_deleg_hash;
+	bool			fi_deleg_hash_valid;
 	bool			fi_had_conflict;
 #ifdef CONFIG_NFSD_PNFS
 	struct list_head	fi_lo_states;
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319067..4131599a14cb 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -234,6 +234,9 @@ int generic_setlease(struct file *, int, struct file_lease **, void **priv);
 int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
+u32 delegation_hash(struct inode *inode);
+bool delegation_blocked(u32 hash);
+void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -436,6 +439,20 @@ static inline int lease_modify(struct file_lease *fl, int arg,
 	return -EINVAL;
 }
 
+static inline u32 delegation_hash(struct inode *inode)
+{
+	return 0;
+}
+
+static inline bool delegation_blocked(u32 hash)
+{
+	return false;
+}
+
+static inline void block_delegations(u32 hash)
+{
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

