Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590652;
	b=l5vi0RfYVyljrXB/assK/Ki4gwWTxSaeEooZQcb7znXthPSL+CB5UEY5UT4sgGgfv8bk
	 Y1W/Z+S6xO4b6iDWxzoWhdV3blMdj0iUQDTfUveahdzh9bbr1nRNQpkbJ7lpmxolLP14l
	 wW/bGE4l4NBn2BYVvCkO1C+UTcEaLEK96JxB1tmEeQ+orh1WNmzg0Z4BZf+IFdEcGzl9M
	 aVhVDNuXr2iSA0vJrL03FG1nnSaEsrajE8J20gVroilPNsPWwiEyD1xe5jioIB+XrERoV
	 A6rCQf4OC6aZ+IAwg8gI+DTVyxnb1d0lwO+UrxVjiKzs8+MdF1w2MMHubKPn9MjYQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
	b=1FEde5ov7KlYFrJDPl8cU+pI898VnGXkXH0pc2v85FsQH1uaF+20ufWwpuNWnbC/mOXS
	 CUKKGKfI6RQ7hbByACip7EVmOx6k8BUZIqvBT1CXqeUdi6aVx8gNPbWFpIl7e9GdlyCi4
	 50PnH6ryrvcKWluf5E9vuU0QZkjbf5BQnB40LDsmQkZXmzo5KDW25idKtQXY3WPD63jG+
	 CZGziTxMxFVAI7k7MO/6flUBuwoyTpp0L6Dk7Ir0gTj8y0M73r59cYJfV7jph8WXio5wt
	 Y/61Ud5bSsNVCh/LMIjLf2o3TFRMwnfaubS5l+kjwn2th5tdigJhfDcnjtkDkVS+qdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CF360A2629
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CF360A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472018eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590651; x=1798195451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=uUlol+N475rJjy93WQA+5W/VBgMWOk6b+gkZUjL0HZPmk3x+WDKvboWG72YqqaKy52
         ogpl2SkImGEFD/GudQwfkSf7q4TEDKNzcDp/FbYlJ++P1F8Bsswj2OhVlmDq+1KDUrtf
         wYr53dcM18pFJxmr7l50lZkJttoaKUE3a1gSEbvB12hmriVvoj/pWs+rD72uZFlZAA5i
         kJASI4UGLpMTk76Cdf+WeLz9C60+OIgJS6LvyF0X7CYc3CexvtYQDJLLenSHxOkF/Wh/
         lB8htaXzc2Vw1W+m1YnhyqY3UDmBtsgwy5jqnn50tD2g3UaWP5Vorc14W4QZUaJSNbuN
         j91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590651; x=1798195451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=LpgNe7PPih+7swJGsJQ5jr4RXjLv4umgicYO6fBu8eZf83zBEn+SpIGmNWC6DnfcUq
         cltv+zyfyfZFIMnPCGLZW2MoNG5iBPbr+LweZCVFfzV9rWfqzIOGYyezum/SpU8Hvllo
         Kjz9h+C/2XY27QAhOp1GimB9+nNKQOb79w880a0iCbjwQn2lp8IcTC0/1vljW0TzOF/I
         MRh2qK0ddN5MNuL1q7efw3jmY9crXKXc1ZhHw12k+KQU8dPCZ171kLA87+NhoTPWMvD3
         UHucNNw6kljV4eZvUWuN3DRXZjuvJe00MdX4F9IYfuWLkgDR73Tpan0/lVWYm9Dei0N6
         lc8A==
X-Forwarded-Encrypted: i=1; AL+hErG89w/DsRZ7+uuzEFkEhg0IMOOlWNarDPBE0LTBm5dKpnQWIwLlBoedD9ISCsHUK3yJujLW58DxoSPArf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCA16mg9N+g1KafFia2/kBxsjGfG7xKWXWMG5lDg4NDlEj88aQ
	Y48z8+zrMqd1uaCAwHkyt9QUd8AIrfhTMbta6zFflkJ2CHzihGT0fY9p
X-Gm-Gg: AZFdTZdDMxQs5FxLDRmifp+VkZ39tecEv35IuYECI5Jdvct0STNgliSbQD67A3vo/0D
	jKDEURTStg8CciC5aEJeuKhQ1wc9YaHpVJowjs/r744Z52vkg9gl1kloXMPj8ICNjgrT2CDNdhC
	9hJJBoeLZGBQQlVApHpKbvYXnY0lzZAjwDgsWaKNq9724cx9HjXWAXj4fL2ts9uozPQPiENHZ8P
	bXNNSGvlKEJtOwt9xLCNa/PnnO7p3DfhD2jNoy2zpECmLrUwyvZz8uEw8Sg8B4U115Z6lfVGz9a
	C2QGpybi37CD+JZBVSR0K5lDx6CeKdkf+/CSlGA/W0+lJ/TH/dAepQBxtPv8vS753JltmDR69M6
	/eRm/PzQXO1vJ9RfL+KnswPYwb4g4arTGYgqHxIQQwkgm1G6vfNqWMBKu/fE42Iie9V2FExaWIG
	C0ApmhXoTO3qEHdr3IWxcnQJmxY1S6/svhRDLZdBpxXcx6rru/bZ6ZEB6h2tbN7tFal6FzSUWvy
	H3lW9fbgZN38kFbzJX0hym0XTRiAHYoYqqfpRar+N1xTdLPHrqA50auTrFT7yZewn8rAb3fU/fk
	88gRIjGKisviU+c+i/0DuO8HKfe5lCy2Cf8SN4icEKQ6iIDk9Lq8om18AwcoS/UrvVjr4Ei0Rpn
	csyxEIMKqENpHiGiGW5Ve+53QJhEVDuqbWuxPDIBp0PW1/IH0x2y8CFtuTlI=
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr5779211eec.23.1797590650916;
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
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
Subject: [PATCH v7 06/10] filelock: add inode_set_generation() helper
Date: Fri, 18 Dec 2026 10:43:51 +0000
Message-ID: <20261218104355.47010-7-dennylin0707@gmail.com>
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

On ext2, and on ext4 without metadata_csum, a file owner can change
i_generation with FS_IOC_SETVERSION. The filehandle, and so the key in
the shared bloom filters, contains the generation, so changing it after
a recall lets the owner request a new delegation while a VFS operation
is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant. The helper computes the key before and after the
change and gives the delegations on the inode the new key under
flc_lock, so that removing one later records the new key. It then adds
the new key if the old one is blocked; a removal that recorded the old
key before the update is seen by that lookup. A real generation change
starts the 30 to 60 seconds again for that inode; setting the same value
does not. ext2 and ext4 will use it for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 35 +++++++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 41 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 34e613c249e1..87dcb4673d73 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1631,6 +1631,41 @@ void block_delegations(u32 hash)
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
+/**
+ * inode_set_generation - change the generation of an inode
+ * @inode: inode to change
+ * @generation: new generation
+ *
+ * Filesystems that let userspace set i_generation should use this, so that
+ * an inode blocked from new delegations stays blocked under its new
+ * generation. The caller must hold the inode lock.
+ *
+ * Context: May sleep.
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct file_lease *fl;
+	u32 old_hash, new_hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	old_hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	new_hash = delegation_hash(inode);
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
+			if (fl->c.flc_flags & FL_DELEG)
+				fl->fl_deleg_hash = new_hash;
+		spin_unlock(&ctx->flc_lock);
+	}
+	if (delegation_hash_blocked(old_hash))
+		block_delegations(new_hash);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 2bb0c489ddc3..77a9a032c441 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -238,6 +238,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -454,6 +455,11 @@ static inline void block_delegations(u32 hash)
 {
 }
 
+static inline void inode_set_generation(struct inode *inode, u32 generation)
+{
+	inode->i_generation = generation;
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

