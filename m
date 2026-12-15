Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322373;
	b=oV3tQKengrZpR4YrrcvMsr/SNVkpZ49y8ooTz0RMxrCSM5lJ2l+Ri6LnE5eXybkWkoP7
	 FxwXvtGpGYAa50vxO3zjiU7bPRarkd9qw6WxACFR/vpI92NyKqqzHkzDamzJlQ3BrQNhZ
	 8iI2vR8Ise0K5rXfewLcC0pC1h4shzH0Bd55FmPsOQvnO1+2mgPLjzU/qK+AakOOvb4aX
	 0ErKcsj/VbnT9QPNqUkF8eYomT8WSce+JVFpjYcbz7KohgCIM63rXhWBgvAZVBTj43i0U
	 yG/msWhTSRfASmjHaOs7uTwxIWDjDOdn+oFC9X/wwI98HR/EQ7VrHhr8zZgJ0+Ty9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
	b=P5YBJNcjahpID4g23IvtSRANSzS2/LldFrjFBXfZLK+LSoeLcit7KogsyD5YFLuqrlM1
	 TOg7Mzw0Wiorg4Jb9hAm7+SDD+Y4qwiczO3T9K1pCYBX90OlTTmN4BPMiD6088Ff3gSQW
	 ZLT3WysADTDgzEna+pdIBOmHsjbbzF0X0cefnezsKqpXFht1wK4qpKlj0RKewn07qReKY
	 ZzOE/gLehAacd/QSBCi90PLx9kdRuze5r9QBfCaQ5KzYczOG6A1RP9sb3qA6NF7FgGTH8
	 EkOKZv6sHK2uYmCO1rLhp2vhllC2uelpQio/Xp+l90OWq2eTvgEpSevI2ZvZBQSqjxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4311260A263E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4311260A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389adbf7965so16854eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322372; x=1797927172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=aNQcXduDUDcxW1YM0FuGc0RdrAYsBRW+Xn7C+y870oXybJ5RIA6JFvZrisol8g+O5x
         X1qQw4axdg/uoR/qaNxU7povOygNEIWnZSykpPcA863FXZ4V4JA99oDZwk7Qgbl9X/a9
         fHsinPG06pgnxmy1yOC7T8aYxjFH9R46O2V4b5eFC4c0e7SSRO65EpEXXtmJjsezxAJd
         iZziXlrwpTCHyVKjUpICtsiXU3ZiUPC6RBWXIqpsz86JveSh31mDfXI00miSvxIs9qY3
         cA9nHSt2dtFHPhm91uzE22iDkBRESbpZy+BAHuAy/VB9/nuEL+F9hFjkRnCRvVZjtTqb
         DmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322372; x=1797927172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=pggSOanXNSYpzHKafKJLMYRHtqXL+DZ+9TGIRYbOG209Io2IuYXHEcFm3/a0tvxq7Y
         4ayAA49fqI+LIaY0xE2za30K81Fh/MLUD5v7CMFspJQ2UunFnoVsjiA3l5vo2bdMPmQA
         sSErmkbLJ+6E3q0/Qi8vU/vsX3rr7Lm5k00FXWkbXhP9PmGtUJQT+LdDF3nJxVlxyEx4
         1FnpxOa/JZo6avR4ZhASUgIHc0u7N3lBkgC3Pcq9mspHvYgONVKtKI7VtmJ/6VWOinw2
         doA0IwgZw9WBRPynUjHNk7EKdv0yRfMfEDBN9iygbfHzQWT6Al0+cVQEDQJwz1vRTgrb
         a5Ng==
X-Forwarded-Encrypted: i=1; AL+hErFr0lnrq8Xhg7PNNbItJwU8ACR1qtwUfz/TmwDuSzMz/cVyozy6hqgMQ41tgBgkZxhidKsG+JMFxKBxsMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvPODiso77dFH2p0C3QdNeaSO6o3qecYJWUL0K49A0PQ79n3vz
	0toJejAlQxb4BdOeHWnSriYJj2ClPKLbnCv4b4pGvyA+3abHugkCM2dQ
X-Gm-Gg: AZFdTZeniqxEP8PAmKI8iIfr+zwrjiAhQrzObZw1sbKizM0hNHHtdQI+TZ5D1y1WPZX
	f4+ySSsUsQY9y+Ue5IVWCsf3vrN9yy+oEXUjXx65omoYPjJrilNbYhPMpzJ7WCEtblWS9VUXApX
	9HGv4kxJyMZOSFi3XfPFwXR3muo41nW1hQCSvdGLeMi6t0ZqPoNG27BG4ITMhvV4xzlSdzFa+zS
	PBGipbMXsl+fDfbKAtJd1GaKjOPBwozxmLlFEelg6IIoyE81QsGeBjVo1OFXU/LVL5irKOmL9Jz
	pwqkA2vY2NuEn6giYKPRMOHvWGZhBIw/e5RQEfCO7gXaa82YYQSxuNKYMhzChD4uMcRxZqwqu8c
	q4atxkYe9m46n5LvUpjqrDQ8kgBLGMowF+IavvWtMuZ79FiTzsEOi9z24g7DuQ97s/DOJFKeiJq
	mkJpPsqjWwy8Ts/nmbUoyDjEvJ7/6wRghJ1JSKXqmkBOw96fmwf0NZM9ayQu5Y6phObDtuEzMt9
	nqyK4ykEoicPkM7Bst5iFEWucNOsqpyXsxFvcWOyZpdiLVDqjJ+AmQTFFq2eYZpvdNfnPpE1Xtv
	oxlbTkMwkKLzX19r9n2yw8tJ0A442tYTJ5/dErwh2mXg1i0ZC32QIcLHRbSiUc5ACSJIQK6+IPY
	8OaS5UyMlJ6Hi/eQLns85+5Dnzwk3q0QXsaHTNLpEy664tOEFpnITolG4tTA=
X-Received: by 2002:a05:7300:8b14:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a4653591dmr832575eec.15.1797322372393;
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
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
Subject: [PATCH v5 6/9] filelock: add inode_set_generation() helper
Date: Tue, 15 Dec 2026 08:12:28 +0000
Message-ID: <20261215081231.96219-7-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
i_generation with FS_IOC_SETVERSION. Since the shared bloom filter
includes the generation in its key, changing it after a recall lets the
owner request a new delegation while a VFS operation is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant; the helper holds flc_lock to serialize the change with
removal of a breaking lease. If the old key is blocked, add the new key
as well. A real generation change starts the 30 to 60 seconds again for
that inode; setting the same value does not. ext2 and ext4 will use it
for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 30 ++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 36 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 8faeeb3f0695..6675aae2c105 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1614,6 +1614,36 @@ void block_delegations(u32 hash)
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
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	u32 hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	if (!ctx) {
+		inode->i_generation = generation;
+		return;
+	}
+	spin_lock(&ctx->flc_lock);
+	hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	if (delegation_hash_blocked(hash))
+		block_delegations(delegation_hash(inode));
+	spin_unlock(&ctx->flc_lock);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4e180337541d..2bf507abc03f 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -237,6 +237,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -453,6 +454,11 @@ static inline void block_delegations(u32 hash)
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

