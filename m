Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843158;
	b=fDhfATGTOShIOGLG8tqw075C+9LKGq19CZLm54nkvKkjr5N46zLYhRffrFsAsbHsfKh3
	 851RcZQ94HF+/HvXkdYdNBzuSohvRpsbwdnuLSH8v9eQNn2s+V8UP2muuZTZ3Rc+Xirph
	 HijNn6c/29dTtC5CQXbIPaZFSXhcV5jjLLBwxqPtzBF90IIx/denX8N5pYqJIaskWysgb
	 CBxpi4CK1y/2GsEHHu6s8xOPubHGTD+X3uL4wRI0KfA1h7niwH9u+PMGlc7oQfPPA/uJk
	 8A5GK2oH/hbcuTUyqjBos4YYIRAWw2Aet6rQScnhkO3hoy30V6XCeb/VABrNraBmdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
	b=0cH345VHxD6JegTXjYQ3aMRgfFDb+sprNpOAKdjekUyF6iwxvD+rp3+fs474HCXCeveI
	 gHlPwPsgzqPpxlDRFQUG3+iVBaC19WAPNtPz6crsBhEgivF7wrBZ79Xo9UdVgK1CeM8Zf
	 wqiqAZkI0/zvpWZo6sHWpUG/hAsxElX3gwdnzpA5N5+IpTyxl7aPOF0r9pRrRgxRhKcAb
	 xlCfWwmMTxkCYetJPgfHmtLnFu2O4faDdOZLCjeTs9pWfcBZELFg3qKDOPFAuCTiNDakh
	 CrqMImJfb69U/yB+UDuw84GeTg48mKhVNBxlN3KVJUeMyE2dE94N4pThZhZp35BAQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zaq+pstR;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152C7606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152C7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zaq+pstR
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59c999af7so9225585ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797843157; x=1798447957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
        b=Zaq+pstRA3zJEzXVeGzOJny/p14pDzpfYz0XwFne0qN07q8Q2ajxaKCox/ptYf1Xye
         Zk1FogueEu5EHGqZpelLgosI5s/nqWqvj7UXzrUWIM+rQ0JRA7ZsUZEZDMPNhDP3Kn0T
         PI1z5vTrmGLHY3sX2+5oKt/hkayBNfYMu27BWhQrYV0nxLW6VqoajCclzpKU/23iZEsA
         VKI6i6FAYJAls0qIcgeun8VaYWTWWyIqjtpUNZTYLwZuGu5eLKKj0Dg3ZhTqSEwfy8nB
         j+9GeNZngszuCqnCzScsVF5hFkIeTQRMD+7E19yPbPowJLHaAk8hI7OYX3+emQW6a0AE
         y1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843157; x=1798447957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5mhx+eNSDmypXkwy7koYv74wcQvLQWs6iwdJAyeBV0=;
        b=GUjMKV77YYrC5bD6+kUJv2g+9Zbd4txlYlGyzVgqGGMSRUgoXWFBsCfnlOCzDiSZPi
         XcGGxTsjH3Nj//0k2YfSf+UH2ZJUSN6w3Q9bEdvnPhmEyL81aLiXTyC9V8lOTG9YXOA/
         0KAsFcwHWPI/9AW/7m9DnczJJEKiHNDLvqYUWUcA9UbaS5xtvAzkDS39HVNKIxYRqhv7
         eeZC2NLLuBQP4mbyYzRtpXkoEcKgJC5PM1DfxEDWslOtIhHmW9a6VoNqqbRe/WFRp0/y
         eI0AGz3vN9dSLHaVINfco49ie/Welmztol73GI42eOko7U9mCg5Udg2ZN2SzFnxDy2yR
         0ZkQ==
X-Forwarded-Encrypted: i=1; AL+hErERP9fzNnrIATNkpm7m+FKt+K+AO2opeZJjRvCmuo0DYi8++ZJyjwE+4QlA3pxkF199GTUaWqlMlySeS6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrRay0PvHaWkAndo18TrQB8gPh/dmRhez2/ZIi3j0tLggVExwO
	CAefkppCxTSIJU+/AgwKp8Btxw0RJqQ48Qwgj7nugodMZqbdL0i3hg2lyUFgMDSAwiE=
X-Gm-Gg: AZFdTZdhoDmkFMACqV+F/KDfO0bcluNYI8QrwfdqN6cYAD9Hlxq7SZJ7KWuL09AHiwn
	I56wivLknwfF9TdD4M+ZnJ0Ug97Oia14vkHIVCShBLJTvy8XmKHPQBbBgJe6enSDbuF4E4YFPQL
	EOrEULcYPolYHugo0MWVpAsq8vDUUPxUc0VfL96yAyTeIdJqGA+6jIAr0ahLwgkAvCV583RcfAl
	YzntSIsIuclRZyu3iVm5xfZImgRrh7xxu/STPg5UgWqRGD26Xxvgs9zNQGWxaFme6XWXqya44BO
	KJJRmglB43inFKC+g5NZZv+yFKTI1JMw+2Pl5Wo+AY5vy2oXMVMUDlxS59An8Myp2Qu3vURnypN
	5BnJp5F44mOLDnZpY5V21BiPTHuJFVgUVWrxc22dE0dkc+swJM2ScvsOqV5zEiTd3Rf/Tdlepb4
	E+s6V7af9d6pTOWBz+Fyo61i+i1/WtXq3yY+N+ZDNUCc0Gzk9ArVUMMtSEBvfRCxbUMiGec584f
	reAOIAzmR+eqTcDRWH4j5vRaq1SJTPT/F2XSeQtqNhP4feZ+sSDTROuHRQCvYfIYbAECsie/aqE
	w6Xhcp/Q0GzdX3YuYDin5zK6H5ZcuWFeQkiASIg2bPUmInbBpitRRGOBza0zdv+NtECKrheZAgH
	X
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr35379805ad.44.1797843157297;
        Mon, 21 Dec 2026 00:52:37 -0800 (PST)
Received: from localhost ([116.132.239.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm36930865ad.46.2026.12.21.00.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:52:36 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/namespace: call clone_mnt() outside namespace_sem in clone_private_mount()
Date: Mon, 21 Dec 2026 16:52:31 +0800
Message-Id: <20261221085231.1234482-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

clone_private_mount() currently holds the global namespace_sem shared
across clone_mnt(old_mnt, path->dentry, CL_PRIVATE), which calls
alloc_vfsmnt() and performs sleepable memcg-accounted and percpu
allocations.  Under memory pressure or memcg reclaim/OOM (e.g. during
overlayfs mounts, the sole in-tree caller), blocking in alloc_vfsmnt()
while holding namespace_sem stalls mount/umount writers and cascades
to subsequent namespace_sem readers across the host.

clone_mnt(..., CL_PRIVATE) does not need namespace_sem once copying
old->mnt_t_flags is skipped for CL_PRIVATE (mnt_clone_internal()
already calls it locklessly, and skipping mnt_t_flags also fixes a
data race there): old_mnt is pinned by the caller's struct path,
mnt_devname is immutable until free_vfsmnt(), mnt_flags and mnt_idmap
are read safely via READ_ONCE(), and setup_mnt() synchronizes via
mount_lock.  Because the resulting CL_PRIVATE mount is detached with no
children or propagation links, releasing namespace_sem right after the
validation checks is safe.

Scope namespace_shared to the validation checks only, call clone_mnt()
outside the lock, and return ERR_CAST(new_mnt) so -ENOMEM is not masked
as -EINVAL.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/namespace.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index e9e8887bf320..564230ab7a21 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -1338,7 +1338,8 @@ static struct mount *clone_mnt(struct mount *old, struct dentry *root,
 
 	mnt->mnt.mnt_flags = READ_ONCE(old->mnt.mnt_flags) &
 			     ~MNT_INTERNAL_FLAGS;
-	mnt->mnt_t_flags = old->mnt_t_flags & T_UNBINDABLE;
+	if (!(flag & CL_PRIVATE))
+		mnt->mnt_t_flags = old->mnt_t_flags & T_UNBINDABLE;
 
 	if (flag & (CL_SLAVE | CL_PRIVATE))
 		mnt->mnt_group_id = 0; /* not a peer of original */
@@ -2462,35 +2463,35 @@ struct vfsmount *clone_private_mount(const struct path *path)
 	struct mount *old_mnt = real_mount(path->mnt);
 	struct mount *new_mnt;
 
-	guard(namespace_shared)();
+	scoped_guard(namespace_shared) {
+		if (IS_MNT_UNBINDABLE(old_mnt))
+			return ERR_PTR(-EINVAL);
 
-	if (IS_MNT_UNBINDABLE(old_mnt))
-		return ERR_PTR(-EINVAL);
+		/*
+		 * Make sure the source mount is acceptable.
+		 * Anything mounted in our mount namespace is allowed.
+		 * Otherwise, it must be the root of an anonymous mount
+		 * namespace, and we need to make sure no namespace
+		 * loops get created.
+		 */
+		if (!check_mnt(old_mnt)) {
+			if (!anon_ns_root(old_mnt))
+				return ERR_PTR(-EINVAL);
 
-	/*
-	 * Make sure the source mount is acceptable.
-	 * Anything mounted in our mount namespace is allowed.
-	 * Otherwise, it must be the root of an anonymous mount
-	 * namespace, and we need to make sure no namespace
-	 * loops get created.
-	 */
-	if (!check_mnt(old_mnt)) {
-		if (!anon_ns_root(old_mnt))
-			return ERR_PTR(-EINVAL);
+			if (!check_for_nsfs_mounts(old_mnt))
+				return ERR_PTR(-EINVAL);
+		}
+
+		if (!ns_capable(old_mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
+			return ERR_PTR(-EPERM);
 
-		if (!check_for_nsfs_mounts(old_mnt))
+		if (has_locked_children(old_mnt, path->dentry))
 			return ERR_PTR(-EINVAL);
 	}
 
-	if (!ns_capable(old_mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
-		return ERR_PTR(-EPERM);
-
-	if (has_locked_children(old_mnt, path->dentry))
-		return ERR_PTR(-EINVAL);
-
 	new_mnt = clone_mnt(old_mnt, path->dentry, CL_PRIVATE);
 	if (IS_ERR(new_mnt))
-		return ERR_PTR(-EINVAL);
+		return ERR_CAST(new_mnt);
 
 	/* Longterm mount to be removed by kern_unmount*() */
 	new_mnt->mnt_ns = MNT_NS_INTERNAL;
-- 
2.39.5

