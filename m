Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590650;
	b=wwE/Jqhp15jUEdRzP2Y+ZnccfixuEdn17Lgyjih3PKiaqRK1jscN59TVxowkDtA4Lz8P
	 2Yx56SN2h9YT8gOl/98QFDLMmLDrTkGpG1/RvbalptsgaqtlU57Ssv/od0oX/m4GEsoUs
	 6Om9oAceTxs/JgEXOrlStlArnq9KIaj4OgAfSYi0cRoR81vAM8evqYj8cLGvamH3WXBYD
	 vxn5qXzUDcYQ7TzFzX/ujOFzOtsRBgb49UzFeRjdMqAVqKdsAXd59XP+UT+nuFnDegh4Z
	 eEWSJpUv3UGjbq5Qv998vQ3vd+VnUThAXV2UaH6JNA+pSyxlrIRda7qqlGr2f5yxUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
	b=2yTK9vnzsMXHl5pOPkV7PovdoT9JZMvUmNhp0UIhSwubwiAIN0oDsa6qV4/cj6E6FmqH
	 66XSoGjE72ex31LMnm3gkdzGQSGgf+swqa7E0PgbgE+rE7pgDNgqcRSvPU+rbjY68O4/d
	 0zKzeHc++kA/NqSxyPW58c+/QeRzrqeloUFINAGJw/4fJanntP9R48f8JawrpyyyaqZig
	 nZG00sRNfatM1tNRBBPgVnV/pZ8pK6/5wtqkBjz6r8o8WjuFVPOFXvmRTCl4obmUySsRb
	 JsuNHbjuBpldC1uvr6M8Pkmaqg2dvPB/3G18pX4poL67aFMKnGNpOneq2zwmXDlC0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FDC60A2614
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FDC60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389adbf7965so37583eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590650; x=1798195450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=VjgCQDPiDf0GeVvhFdiPNxptwsOcCQU8WN99nPbm2/n3Svqxw+YFYtjJwehAyoxfQ1
         uFJ58lbUzu1P+9flOI94Rcn+CmjDiUP7l0N9fbKfwQwW8yMTXBiFcvqhbGw+o1tBRkKs
         dX0W/+eGHNjpcm4UAlhMCxTWlCVnH5ZNgBm0/xWO9zQM80oe7uiBK3qYJYh51NHNVW3x
         lesz2H0HyMWD+PmhA9XnhR17aC/bfs2ATsv7Tk7UyJt+kPbC/PYioALtQSlx8T4bM1yH
         2Z2UU9246ndhIC24qRpVgp6draU8lQ/pFM9SQSk0VOm359Xg5Da8loojz1sUcib0Wn7y
         Qv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590650; x=1798195450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=cma2L0E8XXzDNl7o/ie5FB0Fa2LWwgUouhFwQbhkGze/kRl27hqtcfLAXznZ1ibvFj
         oL0mHJiA9IT2HDivtXeXx1vMiuin5FK3XH6HpHT6C5JN+TwTIc9t0SaSL2Y0KEUGF26+
         qBfOwn/BOYPA6x0c3aFauRtrX6XYSqotqPpdX8lIymx3iPJQrdS/CA/mouyh6Julp+1T
         EM5qUrXXF4QMEmd6ore6EmTZs5vFZs7v/PiVsWFHcKtw6sNHlwvsnnPjM4LTHMitIUVT
         PmUyJ/03YvBptSiRMHLKjtLbkGWJcHn1hHXcYt53dkEaolcdtx0bzfVRHyFoyoelPTpG
         ntMA==
X-Forwarded-Encrypted: i=1; AL+hErE/pYfH5owwZ764do7PFlfJsCYbE5NuAML9LZYh6Df7HLFaWRMq8FQ72mLSX9+1AIDYQiTGvaGsmTNFblU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEHL9HtM8vzfZpvmfX5SgiMu+E7XBWy4hg3c35yfSo1BceYhHY
	/U7PXCX05NCIxj+J/4AjM5vFJnQixg0x2u7M4aGttNHRF5vrE91fvZfq
X-Gm-Gg: AZFdTZdNJSCv7JTrREdsUc/JOssrHa0BCjhP7S38Q+r3OTQ9GCVmquOfDsnE9k2nPJN
	dbfAP2nqDizwrq+1IuPe8xOGh5UiEerFF8l/GKmuCDeNJwZAnzYHCvWaFSTYlu29jGb2QCztfYD
	w1LHRh5tYBgd/z/ZvXwbGwUx2W7i8yL8VSx59vnF4suJC/Nn4wZQLM+1y9rLk7YohkpHLjxIN/K
	cwSnSCyAt4VfNyp8GMZpB/qgK29SvAucsK3sThZ6Em22SR1GBnvXyxTqCg1DF/tvE7AAFIda/qQ
	SgQMwJCMaChQmVcbXa/Yismic9fhtdC1PUrQEroltE2cXCD8QQqnfKV56V9pTufdgS3HCBokNFc
	GbzmNXQvqfFsw0h/CL6XPaky17t5MEy4LRKPz6jwbHMBfML5z4lziviFjX4FEdE0YNDzN0IEmVc
	DXcWt4dKvYxSmVvFEutaXcHdn+xmAVofBfebLvQX553Idm0yFoCwfWciJNDVnCBc7Zj3i8ApqM+
	zswnjuhmlU41/deCu6fWJznwmHdTNCowfG6wApHmCxqtpeNwUMOiHwvl5EMfO28cl51RN6AE8lh
	nYMwJXLKuPhlY3860WS0iPhgTNkk72jl4ixZAXYbjwOUTxUU3GNJVwgBepMS+T2DxIxjEk91WjF
	UENuhPNGkiZV6zeutCokxGxkZPLwt/eREZEFr5INCcW9W3V3sxM20bo1kerc=
X-Received: by 2002:a05:7301:1686:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38a72603cadmr7235257eec.10.1797590649665;
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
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
Subject: [PATCH v7 05/10] filelock: trace delegation grants blocked by the bloom filter
Date: Fri, 18 Dec 2026 10:43:50 +0000
Message-ID: <20261218104355.47010-6-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.
delegation_blocked() now takes the inode along with its key for this.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      | 33 +++++++++++++++++++++------------
 fs/nfsd/nfs4state.c             |  2 +-
 include/linux/filelock.h        |  4 ++--
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 4 files changed, 44 insertions(+), 15 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 18242eea32e4..34e613c249e1 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1564,17 +1564,7 @@ u32 delegation_hash(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(delegation_hash);
 
-/**
- * delegation_blocked - check whether delegations with a key are blocked
- * @hash: key of the inode, from delegation_hash()
- *
- * Other inodes can share the key, so this can also return true for an
- * inode that never had a delegation recalled.
- *
- * Return: true if a delegation with key @hash was recalled in the last
- * 30 to 60 seconds.
- */
-bool delegation_blocked(u32 hash)
+static bool delegation_hash_blocked(u32 hash)
 {
 	struct bloom_pair *bd = &blocked_delegations;
 
@@ -1597,6 +1587,25 @@ bool delegation_blocked(u32 hash)
 
 	return false;
 }
+
+/**
+ * delegation_blocked - check whether delegations on an inode are blocked
+ * @inode: inode to check
+ * @hash: key of @inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(struct inode *inode, u32 hash)
+{
+	if (!delegation_hash_blocked(hash))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
+}
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
 /**
@@ -2114,7 +2123,7 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out;
 
 	error = -EAGAIN;
-	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+	if (is_deleg && delegation_blocked(inode, lease->fl_deleg_hash))
 		goto out;
 
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e383c2ceebc3..58ca2da9fecc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1225,7 +1225,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	long n;
 
 	nfsd4_file_set_deleg_key(fp);
-	if (delegation_blocked(fp->fi_deleg_hash))
+	if (delegation_blocked(fp->fi_inode, fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index ed07ede323df..2bb0c489ddc3 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -236,7 +236,7 @@ int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
-bool delegation_blocked(u32 hash);
+bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
@@ -445,7 +445,7 @@ static inline u32 delegation_hash(struct inode *inode)
 	return 0;
 }
 
-static inline bool delegation_blocked(u32 hash)
+static inline bool delegation_blocked(struct inode *inode, u32 hash)
 {
 	return false;
 }
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

