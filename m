Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=KWKIGkGYMZwRK3Fj+KE3AB2mS0MYkzsB3+YMs0oMkResZpnoOvuezBttOcDtOUmpfa01
	 bE5pfaEvncpcscptnUbTgT+73Z7TT7hUm4pGcYErqlRZ4xwz5WZbHhcN6ujhykmKbUhLl
	 gGLeBsJhSTH2dm7NTrWh/Xi8LTubAryN6daxYW7fFy1qYEBQegeclidNKbL6EQhj0+PMq
	 uAlobiWBl44yylTnC9nPQuL5HuOOIWX9r1A9+R9OiHE7bdaiv3A1Cz3ZecKAoSUgT5+Ny
	 P4AezPL1vjIyLDMf6kGCvj/ghHq0TXG4iBIEbT1pPYx0Gy1IRHCW4T4CmailPxisDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
	b=0iLdxSYB+gDenL4e6fGb9dQ/RAKOWMUaXv8QkOeSwj3q5iWe+P/S87XCTKz2lE08GsqW
	 OZwRvZ1F7ku6BKatkQ+j/Puv2wE0cacEhfYb2PjquKtgZANOq2FS50X5+duLf5xdeQqVL
	 CXf9aCyH4P38pgVcvqp14Vwy4Pu/T77zzBevKoIvTNmTM0vbpgcwvILw8c+lCrR6rXqLP
	 7zMbe5KJUYsLZzfRn6npKfPjUKHu11ir3ZPQ0snxKAOZilmMqtGDFJb1Qydco4yqLaiOP
	 tLaW/zrPXE0B7toIwkwenelPoUIT2p4Xn6wfS+k0i7xU62LfLbg+k8FtQAxLHUSrbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5BF60A262D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5BF60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2063939eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433668; x=1798038468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=B4Y9krtDBm2PVY95V/STjAEvUA2zmHDp+i+fAF+VPEFzWaX81gpPNS0mPoCmuJkXx7
         XQwwUiGxbASU5DSe4AuQw23kRrEj4x0sf3YL9xuLCh4CNcRucG1G5QRoon8wVzB3AH9X
         WG/lhsq1k85RSTRy4mmcZ1tIzb29/Pt+kguu6V+12mMeEXqut6ZIwPnEaAQ2hfFX1ori
         rFTBmQ0kdjajMnzErM/YVDboaUxQA3J8X2Oe7z5zB2AxFVlzLVa+mBhsNFTLqYtSg2oB
         1/Rsv1SmTApNaPfAcIfhZ6cNGEP8ZycIsE/Hf3eAtQlku4XO9FjqPtpSc3ugiIb7ciI+
         sPSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433668; x=1798038468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=Cg4qa+NJf9CGMxn9Dp5FKoNpbKW+TYbA2vDTL6zL2GZ9EpcDdmXjvuYpauKGQeNoZW
         qG6mwkEuSZa/XriANAMcjasHFqBh5VJ4eD8kb7zR4q/I/1YrCtJjWAdRdGwQXdUo4CIt
         YFn15z6pAKy0osuvqfRAEFtxib+9NiBSy9rScsN0pv8Oigqi/Y7BJVQMAKBf35ajLFOd
         tJMxCqvckmDayv4EHh0ClzZi5nbs84RGm9BRrzp8ANoo/kDe4VigW8KPsHvPxqMuvZbO
         +oyA+HP+3R/eSZtzv8Gc1EI/X5mqkN5DZfeU+tDFuC0sEEBL6ZcYSLdocrdPHoDSEDG/
         GSew==
X-Forwarded-Encrypted: i=1; AL+hErGSc9Y1JNl5SEZEBCiEZ7AHzKTp/gHFUiJJrF5Ubbs0YGyIYVCo0x+Sq6ijrrUic8IqQMKfjJEulcCLYf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5y1+ihp32PMjbWvUtKxsM7a1UMM8DGwqeODG3WLbZeQ7WtAp9
	O17cJX+G98tv09w6sSIWV9zHrkQ4YPfulddtnoVaEIv6szfcQvi7Grmt
X-Gm-Gg: AZFdTZey6v3u6RUSooURb6O/eY6q1bujJ715HqXi4OyXb9zARWS2veo6f8L/WNaws2G
	sLZlHQIw0FFPC23aernLkhp5ZgfoUVBePmx7bo9o5VqS1PD2l5OrKOBNk0YQGFYUewu1vJCkAXi
	U+EbmJ4zcJ78fQbVAiXll/kCsi61cvuJtHH2YVzifbIcIvSOMoLh3FsZaYPAYwdmAWg+gWC6UJj
	PMqVeLXqJwOfDUtiKef5OBG6oWncc/TuAmp+eXCnFIm63tChK/IJ6XweosgQ0R8ubtoYIzf4tMK
	AHYWbCLMcETOR0F2nJHIz4QGKYn2uAn9pV1P9+1/3i9f7mTxaVIZhfbFfyNMDYs+i3/uYb4Ah7o
	dgOdbXF8NnDYuZMNtobX7u/wAagTtQH7jkVHhiYoYrPjAHteakWPWnzJ2fhzvvtajTNaaZG95JS
	ry7nSxpyP8PAvfBCVCgM5UWQSeRZ7OZjjurF6RkCHW5WVS1e3Itn7KOtebGCg27aqbf1fxzXZyq
	XjjCn+xF1K9z9NGTMKYPZqseT8OQZLwRcvseDh9gFKpYnaDD/Q7mCjhZZyUoDJp8/f4OHHYBrwF
	q/HvFfYkiyFpnIk4Yq8c2rMEdWJlfQq6TRPYpiEOb3KRIDewYA8sFFFxfeKf410ekC98pRm0rUC
	J8Hl+qrz4loHYLOz/UZZNYQI1BoLdf8ZAu4H23BF5yZz6DTEf9/iIfAkxA+U=
X-Received: by 2002:a05:7301:5f09:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a5766a375mr3318703eec.13.1797433668414;
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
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
Subject: [PATCH v6 06/10] filelock: add inode_set_generation() helper
Date: Wed, 16 Dec 2026 15:07:26 +0000
Message-ID: <20261216150730.96063-7-dennylin0707@gmail.com>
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
index 0c905a340a93..1e7795a430d4 100644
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

