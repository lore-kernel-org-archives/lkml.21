Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352601;
	b=RnysfdCdr6Xb3Zfnpn7QvOlS5E8bVRKIqvBEKjBbTwxbpNrb/+WTzKTa2w6ymBgMtnCt
	 TeyBDfY8xA6c+CQjxgocZMvlwRPGXn0b967jCx67LLPALiS7MEauUjyl1ctEibUqFNu+T
	 UDZfMZVQlRkWbm/SZP9aWF8lL4GHBOtGvfk8Wmv07Pwi4SUXlZrsw9LPNfNvB8ZfWvjz2
	 vmUZdmGfWemfpmEw62GgqbbNu4nzqtkwWNhiKmVh293ymsBL9PxJfTI4nS/qhHTd6Io94
	 U802mQ+zrXs/ZctdIU7HLlwQMYnt6HOQ1NC9ai1P8PICGHNar3/6Q/84cCyoyTF0Ghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
	b=FLhNGwhHkF0e41GJ91vin/bgTD1T3b28Xisqqzpa1CuwV6q4VWXwcc2SCQXEOI5k2pwq
	 WlyW9lNnCTgp2f24zMjzXE69rDCuY2lhAjlzVk8RJIbQbXXr2aUfTgO3CG9GJfywb0Yyd
	 VOWDPndsSYMhWl1NTTmpVXKYSUJ5K3Xd7WD8upUg9rE7ekKWTFqwBFz5smZ7tA59oVmw7
	 loPsEQaJVJBz6HP2HDC0KYeq8nH7FsPlIwuc/Fbug7zJFgtgalzWCOeWqpA/kjDPiIqFj
	 oqEm+uZikABP4FeejslONhBBQpI4ZvxAIw8hVEwcgp7x4e3tpsKK6o7LXQdbQOMXPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMqop7tY;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4E7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMqop7tY
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so141871eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352599; x=1796957399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
        b=TMqop7tYY4BsuRociprmxbmrM3LWH8CsCw7Z0w7wopPcLAxO5NHPoI9zZCKPobxo0L
         MOrfHOwLEsU6Zc0utZJMSWZkqoezem0l5n3kOmtMBLBakRfquid+sqRY+DxfmM6NKkGt
         PjjwxgzIdhe6KDZ2PGhlqY73ShsF8oKAor2yp2FZYglvvngyKMNuY8maKeXsz96T2KFt
         r7csEYMdjT6XovRbNvKnxgeGyxmAOga9bdNxDcCzPrFcpaN4ySH5u8TawISk+bqwKq7x
         Swfyanb8NqsHiufOVxqtjEuXZyjHuOkVe41rprtDMWjKQGX+6Y3HpJMeUdUypX8coSDQ
         j75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352599; x=1796957399;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
        b=kexZhDuHpvLSSNCRz8wn/pC/mZJtkVYSZJcyosaPmyZi2J3QbH8KQEHQsl8hKoiwvv
         p84gMY6i3wBiM3GLGklUSw5dayL88tdfzPvNao4ufmspo9ALTul2/Gy+T6YhBmzH/ahf
         sn2b6S1542U/FN2IUCuLPEDzLfMC3vafY5m3DHcmgMaa3B6Mmk8g9AcHM6CDa01lnlUk
         uBO+q/zj9UWAeD4yJ2WI73TKHRwoNUqS1xDF3uYUFdMQIEgC5iKYGf6pm9GSQOUOblfF
         UO62i2kLPxBZxqbEn8KYr3NP1w8G8iQxtMm2P1HNyIyhyKKnPYS8Q4BnoY+CaGaWk1+E
         f4gQ==
X-Forwarded-Encrypted: i=1; AL+hErGxb0825MUQzWLU/AoHuxRT6Adyemq6hMKdKGGON5gI6dxmRg+mAyK0k5Z5vYO0kpAaaLEiHyrAaLAMGRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bX7yKqLFPN/qJ0AUMXu6TeFbaSYNpTTxghi214QAosZEvVYOP
	UUmwcGOnDOpcJnewbXKtgaiIe5wY+su5b8FdlVbsjm4sQ701boUUQ42t
X-Gm-Gg: AZFdTZckLCcoyQs3kdlVCX+S47RD4EpLugkLSgEWpVRFfi5fztahH8MJHCv/ZYjjM7u
	JCdF7P3y92HdHP2ABdLrwEzZBUD3Zqjao18kwacX1GeF3T3DRjBg9SielD2SxgqrYnBhNKt/COw
	HYwBDmQF6qPVbvJF7qnrVMFb+oLglJ/EX8BsySxdUr3/gswtHEd4rBWH4D8xpt5kmqespNlQJgq
	2/qDS4Ta3XghFtc5wOMm2QGuiRiRoFcgkWSiPwOaxLztQf0vC6p3VTXxQHZlsTv5FOvwH0BJttY
	meXsX72l1P3TFPncWuB4hWv0uiNoB1TEq3Al7ialOIh382YcfHtdhQWC3fDyWPOnJvDG7WdhWa4
	ZM4g0ZZuF2ldKxACGnybk7E4zkfSU1ut+h9f1RO5h/ZAyV4/SA/Z2d4wInkXpDhEGJva0cCnxqO
	O8xs7PQSe5o9yHUdA0LWSTRbirPLXQ1/WyWKZkQsCn35uWPnhKORmGupZZRpfoLIZLVRnkZE+Y8
	P3Ps4x+QLD8aWoEZe0a7Xa4/H/aJZunOGZdL2zfzzenAkz2/DompDyVFaWlHd+nE9ne4K3tqowr
	nFBechy4wHO2ltuJv+q8ZNfyEHsmvPh5/mpa3X1SSuSFRpXmIMrmOsOKCcKwAVOcw45cDBJ0QJU
	bMnyw6vP1az45MJ4Hqv/qL64f/bJ/CYL+o+fJC3ro
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr712378c88.9.1796352599105;
        Thu, 03 Dec 2026 18:49:59 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm2692876c88.9.2026.12.03.18.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:49:58 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	dai.ngo@oracle.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v2] filelock: don't hand out a delegation that is being recalled
Date: Fri,  4 Dec 2026 02:49:48 +0000
Message-ID: <20261204024948.26010-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

An operation that finds a conflicting delegation gets -EWOULDBLOCK from
try_break_deleg(), drops its locks, waits in break_deleg_wait() and then
retries. Nothing stops a new delegation from being set on the inode in
the meantime.

With F_SETDELEG the owner of a file can do that from userspace: remove
the delegation when it is recalled and request it again right away. The
waiter in __break_lease() then finds a delegation that was never asked
to be returned. It has no break time, so it never times out and its
holder is not signalled again, and the waiter keeps waiting for it.

As a result unlink(), rename(), chmod() and chown() of the file hang
until they are interrupted, no matter who calls them and what
lease-break-time is set to. A delegation on a directory does the same
to a create in that directory.

When __break_lease() wakes up and still finds a conflicting lease, go
back and break the ones that were set while it was waiting, the same
way as the ones it found on entry.

That alone is not enough, because the holder can keep returning the
delegation and requesting it again. So when a breaker that has already
waited once finds a new delegation, either on waking up or when its
caller retries after break_deleg_wait(), stop handing out userland
delegations on that inode for twice the lease break time. That leaves
the breaker enough time to get the last one back and to go through.

As long as no delegation is set while one is being recalled, nothing
changes: a delegation can be requested again as soon as the conflicting
operation went through. nfsd already keeps track of recalled delegations
by itself and is left alone.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- v1 lifted the block as soon as any non-blocking delegation break found
  nothing left to break. The holder could cause that itself, for example
  with futimens() on the file, and take the delegation again. The block
  is no longer lifted early. Instead it is only set once a breaker has
  to wait a second time.
- Break the leases that are set while __break_lease() is waiting.

v1: https://lore.kernel.org/all/20261116061502.44674-1-dennylin0707@gmail.com/

 fs/locks.c                      | 21 ++++++++++++++++++---
 include/linux/filelock.h        |  9 ++++++++-
 include/trace/events/filelock.h |  3 ++-
 3 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..2c7af1b7b9c6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -190,6 +190,7 @@ locks_get_lock_context(struct inode *inode, int type)
 	INIT_LIST_HEAD(&ctx->flc_flock);
 	INIT_LIST_HEAD(&ctx->flc_posix);
 	INIT_LIST_HEAD(&ctx->flc_lease);
+	ctx->flc_deleg_blocked_until = 0;
 
 	/*
 	 * Assign the pointer if it's not already assigned. If it is, then
@@ -1681,6 +1682,7 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	unsigned int type;
 	LIST_HEAD(dispose);
 	bool want_write = !(flags & LEASE_BREAK_OPEN_RDONLY);
+	bool retry = flags & LEASE_BREAK_RETRY;
 	int error = 0;
 
 	trace_break_lease(inode, flags);
@@ -1708,6 +1710,7 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	if (!first_visible_lease(inode, new_fl, flags))
 		goto out;
 
+restart:
 	break_time = 0;
 	if (lease_break_time > 0) {
 		break_time = jiffies + lease_break_time * HZ;
@@ -1731,6 +1734,9 @@ int __break_lease(struct inode *inode, unsigned int flags)
 			fl->c.flc_flags |= FL_DOWNGRADE_PENDING;
 			fl->fl_downgrade_time = break_time;
 		}
+		if (retry && type == FL_DELEG && lease_break_time > 0)
+			ctx->flc_deleg_blocked_until = get_jiffies_64() +
+				2 * (u64)lease_break_time * HZ;
 		if (fl->fl_lmops->lm_break(fl))
 			locks_delete_lock_ctx(&fl->c, &dispose);
 	}
@@ -1745,7 +1751,6 @@ int __break_lease(struct inode *inode, unsigned int flags)
 		goto out;
 	}
 
-restart:
 	break_time = fl->fl_break_time;
 	if (break_time != 0) {
 		if (time_after(jiffies, break_time)) {
@@ -1776,9 +1781,10 @@ int __break_lease(struct inode *inode, unsigned int flags)
 		 */
 		if (error == 0)
 			time_out_leases(inode, &dispose);
-		fl = first_visible_lease(inode, new_fl, flags);
-		if (fl)
+		if (first_visible_lease(inode, new_fl, flags)) {
+			retry = true;
 			goto restart;
+		}
 		error = 0;
 	}
 out:
@@ -1968,6 +1974,15 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	/*
+	 * Don't hand out a new delegation while __break_lease() is having
+	 * trouble getting the previous ones returned.
+	 */
+	error = -EAGAIN;
+	if (is_deleg && lease->fl_lmops == &lease_manager_ops &&
+	    time_before64(get_jiffies_64(), ctx->flc_deleg_blocked_until))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319067..6b5ec34c9b6e 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -37,6 +37,7 @@
 #define LEASE_BREAK_DIR_CREATE		BIT(5)  // dir deleg create event
 #define LEASE_BREAK_DIR_DELETE		BIT(6)  // dir deleg delete event
 #define LEASE_BREAK_DIR_RENAME		BIT(7)  // dir deleg rename event
+#define LEASE_BREAK_RETRY		BIT(8)	// retry after waiting for a break
 
 struct file_lock;
 struct file_lease;
@@ -158,6 +159,7 @@ struct file_lock_context {
 	struct list_head	flc_flock;
 	struct list_head	flc_posix;
 	struct list_head	flc_lease;
+	u64			flc_deleg_blocked_until;
 };
 
 #ifdef CONFIG_FILE_LOCKING
@@ -515,6 +517,7 @@ static inline int break_deleg(struct inode *inode, unsigned int flags)
 
 struct delegated_inode {
 	struct inode *di_inode;
+	bool di_waited;
 };
 
 static inline bool is_delegated(struct delegated_inode *di)
@@ -541,7 +544,10 @@ static inline int try_break_deleg(struct inode *inode, unsigned int flags,
 {
 	int ret;
 
-	ret = break_deleg(inode, flags | LEASE_BREAK_NONBLOCK);
+	flags |= LEASE_BREAK_NONBLOCK;
+	if (di && di->di_waited)
+		flags |= LEASE_BREAK_RETRY;
+	ret = break_deleg(inode, flags);
 	if (ret == -EWOULDBLOCK && di) {
 		di->di_inode = inode;
 		ihold(inode);
@@ -561,6 +567,7 @@ static inline int break_deleg_wait(struct delegated_inode *di)
 	iput(inode);
 	deactivate_super(sb);
 	di->di_inode = NULL;
+	di->di_waited = true;
 	return ret;
 }
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..02b0f0687afc 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -129,7 +129,8 @@ DEFINE_EVENT(filelock_lock, flock_lock_inode,
 		{ LEASE_BREAK_OPEN_RDONLY,	"OPEN_RDONLY" },	\
 		{ LEASE_BREAK_DIR_CREATE,	"DIR_CREATE" },		\
 		{ LEASE_BREAK_DIR_DELETE,	"DIR_DELETE" },		\
-		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" })
+		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" },		\
+		{ LEASE_BREAK_RETRY,		"RETRY" })
 
 TRACE_EVENT(break_lease,
 	TP_PROTO(struct inode *inode, unsigned int flags),

base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

