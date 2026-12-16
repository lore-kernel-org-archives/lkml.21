Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433669;
	b=YA5I/E5MH/F4NK1Hr8/HPZ4dgDIXXWZVDAn+A7Ue9K/GZeiqt3owCk3FyQEU7ZpwICAe
	 mNc9AakJgGrWDYASQPMPpFxgy9C1Io/fDD3asWvLQ1nAzCaF8/68iNHs+wXSRvXSbRhPl
	 BIItmy0tU4/WQn5epBuLe5BBSPxR7B4vQbvqTZs91JHmLFYXRQ1Sb0WrDX1SJBHucXAtf
	 yvSIZxBiFv2IaUTEeJ1IY+iYdE/pxrNoE1hIfNodsG1VSe0vgSG9xIFtM8r4gzvAxY0En
	 SOO8+63CjqvCmIkvxSaLua6fzXDa1nqHxGOxpfMh4i+0HXYkwTxf30tcT3Lru/oFXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
	b=MOhy9Ysm0JwMTtTKqzgZBME7vz4T/y6BwN0dCIJquJIpPgMPeqN09SIlABMBieRwc9QB
	 pBSDJ1M6t6l5Nwdz0IOKEYGDCZWmWgHAoi28Wy2aOEfia8pslu3DWnJAuPE0Ax6YNNPO5
	 G7Vbx18j7vggBRpGE3IkzFaahKt6GgPIkoWlu1rnDU5vzWM5j9IP3wwrUUPJw5y2/zX+2
	 L8zF0puJAQy4zu9TomGLFJ0DJqr+MAyw/JwsJLzEnOScVMm/dFEIqHv4KLLzdcrua7Ixe
	 2NS4lHqz1l46GN68996tei/mETn98n2c7njWkjmYYF0uh6uZfMf5sFaTSek5WvgdJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xKpzMIy;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5539660A2619
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5539660A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xKpzMIy
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso517727eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433668; x=1798038468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
        b=0xKpzMIyZoZzwnIFsGqLC2isHqRpHyZXTCIYjlWXO8ZKU61jSSBNFWRRMW/+Po+3CK
         /g4aJ98l2NtHTSotnQjedVjTGExA39p9ZQJIlP/HyP+lBiN6K5p8zQjQ1ZO/JlCEq8VY
         /A0Z7wQxfVFyBjgMAhfl9WTXcikJP+8+3VUZujzeYgGdbPTKFA/RRrPGzwaUGc2WD4io
         zzEOMiDFhFexpzLb7BwnCGvTcqmzkiyT/PS9qbbGU6Pu+t9bRAybX6tcalUKDa0tWrvP
         rNHjMcBIteFZhoXZIcyKrRgMZktBqsbnQCJP07Jc41uMQV5y3Srw9++ToQzrdEQP8HHG
         RuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433668; x=1798038468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
        b=LzO1J/EbD4x9vJGSvd7ZyjPKtK9Xj57BVJ46xPt6LQmN4RdlL3Jon9MoCN/3L+3Ig1
         3y5BxqL8pRbIpn/SRXW4NwCKUl9WG0z19jVMRSfSJNvL5NunC/LVtCN5U1oQ3o10ZkrY
         iP9iL9RaXnIk1BYTc45g6+7WJLWh4uk3+DuDG9UBhbKt7wOeXRG53DUOUMt93WkG7wbG
         b1JjvKoYgQyBS+v2+ks/Uurvc0NPETuGLpNPoSRZ7K5+AmBJCg52UBml+Y6YYPwR8RnH
         upS23IYGRv55GGqGp9xK2PihfAWTPO1T5EK8oNjDF0oieUFUYoNYokSg2rO1HStmvjvP
         cbJg==
X-Forwarded-Encrypted: i=1; AL+hErHHSfrC7rtK8DSNfCYbNkGzGXKg4LDKay6BpIprv5XpjNVfToWVHnPwd7JqxMC7LzXXRhM1o7TY0lv44bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+hptlDyRJBfA2te5ZTU8A9l8nlVhHFe7vaZA4cGG7OSqyF+X5
	wCQU/hLmNKkYuj/mo+Me7b0AIdCvWDE3KZ9ANYpuk3OCfzLNd5LwAA0g
X-Gm-Gg: AZFdTZfljlIz0g+x07V9R+N3xTeAcqI70LGeKIrvrIS7g502qqkMILnh+ywb264X0MH
	sMUXNRsHf9CMM0HgGfUZG7OxiiPJKalRGaPiJis5Aaxujm+FZKtWAPP33usZiqmZ+VnGnr0DULh
	KCEYeeNnt6Zfcr74yqKdTzw5g+BlQmvEFCZe/G0R47oXkDNHMPhFS4Gng349uSQ9Puzw+5cGT+o
	a9ZkW2rSLr7Bw3meMeEncMa8Tgve9l+VS5gJs9RazgqqkmG80ksgJSH6fKlvK6OznVvtm4yBQGu
	rBF6bWmRCFY0W0Ky0Jg+krIK6odPcNco66MpM+h8lggSXfDO2sW5UEYUPNvyL3PZhG2FatWCO39
	RTMwlEMCKfpoSHVZUhKAjYicpw8KlXKTKKwQje59koAGK/nX6376UeiBxYw20GYLEdifEWVTPDS
	umtgZVUVtihtlgUc7BSzCVbiM5xv6G+6xA4vsmDZrD+m5JeZ+VoeTp2Uy5SfsYnw/sw68YuxNeK
	PvvMITnfPeu3m2MxqcchMZLQRmg+C6EsiJ0WB6lyXWFHhPx+axw3UTMh5o+qKAsUNbSeHTiRxJu
	ePtz8nUG/9lF/RCl/ee2sF7qPkkncCO4GVH77i8C3Vaq2iX2sjZsGnRA4E5AKsYXTxc+i80bQlU
	MLFjoCGk0mHtIhxsHamVKJZn9jNMHncYAaGMx4DOu9PxIGtNHXrFvjZ+nxWE=
X-Received: by 2002:a05:7300:50c:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38a5766874dmr3346842eec.13.1797433667199;
        Wed, 16 Dec 2026 07:07:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:46 -0800 (PST)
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
Subject: [PATCH v6 05/10] filelock: trace delegation grants blocked by the bloom filter
Date: Wed, 16 Dec 2026 15:07:25 +0000
Message-ID: <20261216150730.96063-6-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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
index 3f414a72a51f..0c905a340a93 100644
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
index 8d037a3a8c2d..317f2cb6574d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1204,7 +1204,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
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

