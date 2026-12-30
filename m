Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601018;
	b=ssnPEZ7pc4cMx5YDNdLRal0Y0ZbVl2u0+kd6m6EO85ACksQ3fRa/cNPl4blAQzfMDleF
	 DHxN3TX0IvFGybWEAQ7RUmDjDphW9fzmYGAksY0TZ9dNrevtWLcH2sy0FXvZaAGhlnHX6
	 A/5QifgSh4HAbL/L23etKeYNnxzEbBduLJcD2mJpe9Ug/z14fuw6TVDaWfycvHLBJjbY1
	 RAdNuXUS9a1+J/jvYR9fZ6EusM26PVenbGn9MwKv4RzV90pT6iUHtotUVF+v0LzedYGvu
	 niF1p6oFTvwjv4ONnfaNHELEQJXVIx3vhcUhEv8mJ4tT3BVmHr32bMy1i7YAlQ+47Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601018;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xjSr8ZMetUfCMOJuWfZcr7XFv3QFxEoKXYSpwHmLqFU=;
	b=VnngV2d2S3JV783L4adMbd6RQqebBucCsLEVRbJep+gfY3PA7sw5BbX0FELqRlIEkaUx
	 vJJBaDWsptTLzHtU2IcAlEiNgLZdD/8V3HzB1V9oa7svEADPjkBIWn9VoB9NBQ1hlU46D
	 yZR36xRhBXvjRN5/zSxDIG932lhw2C1YHGFFCgln4qKMpXNX4einyV9JC93j7PgPq0Zoy
	 zWHwArz+bstbQZYidhJ4k1mOruz2otw9LZbUPIO+4qixGuGGKXu/TbdrAyH1UdDF/0Gan
	 xXIHVcdKaoZSJHJnTn7kRkbBMmOrXMjymMZ1i3v9ivVs5iUQQE7rBxE3SOk30V/ldIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA262606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA262606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so285649eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601017; x=1799205817;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xjSr8ZMetUfCMOJuWfZcr7XFv3QFxEoKXYSpwHmLqFU=;
        b=KwcrWZY5zs3Bp9jG2aR0TcIQTArNmUvIscmUVcrBDkLFfS1GG2EaMUdJMbsCQHvZZt
         /Q3xbjhgKYKW5uuLVcrUvWg4a8DYxg9+dxGanJA64jy/yWDTlu/LffrHh3XSFj5Ti+mK
         XHL3MqPRvSY/laayr3PKZr/fkow1CAny6vJ85KhXOHmk1V+o+LdyUSoAZajMutCAOHgS
         nDFAqdT4bmJyAY3uK7TUdDXI5TB31KMVQxytoz2rbpoozwyqTYZZI2OmzYQHXc/x+7oq
         4BYgzoGyyhkjqomjYkJRAjuMA4t1WuezDKcUJesEOm+uWhymscjI5XLc7ozn0klO9oC7
         2gCA==
X-Gm-Message-State: AB4q+uF2cpgzvf4LyZtfwKx6tbrRaAVXNbmX7Od6xcUu57lA0vTe9RcI
	6X2zZbrvyaKbRV3QlJvNjKPcf2xhTDU+NTlCoEPoWGZQyXkwEc8JHtWv
X-Gm-Gg: AZFdTZe/ghEv3ivboiyxjMqjGBQdurCu1vL0YQWkskO0Iz2X2n+l4iBkZ7MeqWQCeZ6
	S+7fSZcpbUrFng9c44TktzYf4bB4Kd4fMvSfrGVMzY9EA7ncOuMdL6+eA7ZP8F7cnMURgCgcTCt
	oSZ3U/k2Ef8FneBdOZCHVolJabNf1BzXssGxQ1ahM7jJ0PY83zXiQYHn8KHwtkfCbMs/xgRzPM9
	6kzVTDCT0eAKCRs2l+B7+JhlhvZdrwFrizXeCKeM4MKJ0PBfcmIwpHYolJfBZxDxBZVjH/JBq+7
	wMt0SVH6p38F5/mTN7zAdgWzk6Nc/FtSfxvvx1l1D1otWD4BZYKPHC2f0b3gUm/Pl8DNJZlhXAA
	wPlZDiYgxlgm2nTnSJSyJjEbSzFmgXQHeJ+6mYdSLYjiXUrTxBw7VoYAN4lk4B7vIVMkA8YC+PX
	ZP5xML7J7y1QDJr2+OLvL9OsprTB95+RBVOvwzLbCHvKvfbpH5PF7UETK1kBlgIxiPx3GicZV7F
	fOlqklxQ+ui2qyClltNvzW9rIMjmYyZAwlDi5cVvljrkkSS0Cqe8xk3OBqgvdCDqqGstldCUxDD
	8HNiOjg7MTABTQ4nU0zGNsDkGUNc+EG0/wAFhsDrIb88Idby8ec=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr37004428eec.14.1798601016638;
        Tue, 29 Dec 2026 19:23:36 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm49296256eec.13.2026.12.29.19.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:23:36 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: brauner@kernel.org, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, viro@zeniv.linux.org.uk, jack@suse.cz, dhowells@redhat.com
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: [PATCH] namespace: prevent cross-userns propagation from detached mounts
Date: Wed, 30 Dec 2026 11:23:31 +0800
Message-ID: <20261230032331.903640-1-yifeichu24@gmail.com>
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

A detached mount created with open_tree(OPEN_TREE_CLONE) retains the
propagation state of its source. In particular, clone_mnt() joins a shared
clone to its source's peer group unless the clone is explicitly made a
slave or private.

move_mount() allows an anonymous mount namespace root to be attached and
checks mount privileges only for the destination. A task privileged in a
child user namespace can therefore attach a detached shared mount created
in a parent user namespace. The mount remains a peer of the original, so
mounts and unmounts below it can propagate across the user namespace
boundary.

Require CAP_SYS_ADMIN in the user namespace owning the detached tree when
that tree contains shared mounts. Private detached mounts remain
transferable between namespaces, as intended for mount brokers. We also
remember whether an anonymous source tree crosses a user namespace
boundary when attaching it: after removing it from the anonymous namespace,
the parent-based check no longer detects that boundary. Lock the tree so
its mount flags and covered mounts receive the same protection as other
cross-userns copies.

This leaves same-userns moves unchanged and still permits the transfer of
private detached mounts. Callers able to administer the source user
namespace can still move shared trees; an unprivileged receiver can no
longer use one to affect a privileged namespace.

Fixes: 44dfd84a6d54 ("teach move_mount(2) to work with OPEN_TREE_CLONE")
Cc: stable@vger.kernel.org

Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namespace.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2810,6 +2810,7 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	struct mount *top;
 	struct hlist_node *n;
 	int err = 0;
+	bool foreign = false;
 	bool moving = mnt_has_parent(source_mnt);
 
 	/*
@@ -2827,6 +2828,9 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	else
 		user_ns = ns->user_ns;
 
+	if (source_mnt->mnt_ns && is_anon_ns(source_mnt->mnt_ns))
+		foreign = source_mnt->mnt_ns->user_ns != user_ns;
+
 	/*
 	 * Preallocate a mountpoint in case the new mounts need to be
 	 * mounted beneath mounts on the same mountpoint.
@@ -2902,7 +2906,7 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 		struct mount *q;
 		hlist_del_init(&child->mnt_hash);
-		/* Notice when we are propagating across user namespaces */
-		if (child->mnt_parent->mnt_ns->user_ns != user_ns)
+		/* Lock the tree when crossing user namespaces. */
+		if (foreign || child->mnt_parent->mnt_ns->user_ns != user_ns)
 			lock_mnt_tree(child);
 		q = __lookup_mnt(&child->mnt_parent->mnt,
 				 child->mnt_mountpoint);
@@ -3745,6 +3749,17 @@ static inline int tree_contains_unbindable(struct mount *mnt)
 	return 0;
 }
 
+static bool tree_contains_shared(struct mount *mnt)
+{
+	struct mount *p;
+
+	for (p = mnt; p; p = next_mnt(p, mnt)) {
+		if (IS_MNT_SHARED(p))
+			return true;
+	}
+	return false;
+}
+
 static int do_set_group(const struct path *from_path, const struct path *to_path)
 {
 	struct mount *from = real_mount(from_path->mnt);
@@ -3991,6 +4006,13 @@ static int do_move_mount(const struct path *old_path,
 		 */
 		if (!anon_ns_root(old))
 			return -EINVAL;
+		/*
+		 * Shared mounts can propagate changes back into their peer
+		 * namespaces. Require authority over the detached source.
+		 */
+		if (tree_contains_shared(old) &&
+		    !ns_capable(old->mnt_ns->user_ns, CAP_SYS_ADMIN))
+			return -EPERM;
 		/*
 		 * Bail out early if the target is within the same namespace -
 		 * subsequent checks would've rejected that, but they lose
-- 
2.47.1
