Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601026;
	b=WFtcpKH07I3qHtkw65pPVe9dNtpb1q06F6Q3k9OAM8rxiI6VvVcIfvf9ANCrJYzOlJH1
	 CfmgsaMOQ94M9dJOuNxfAd1Ex7fkWUXeSZjhfus8e2KA9tg5IDIUStH6B2S0ccZY23c1z
	 Jo6dgPICNv5dJ0I4vUTRkdI4iCtNsCgqDTs3vNGfUIpAAFhfgunTKVAcsuTCDmCQjve/q
	 /MGpBsR6T71pRr2mqPSBaZzITd8z2kn6wQN6OudogL3IDgQjcrwBy4f2UPiM1B75E3fuE
	 Fjgu4I1hh5VcyRuxeDMmCI6N36pAdd37AuJ99YUJFlzpTSeFlLtesSmWEUp0zcrFAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VflG9x5prHmqr5fCdnH6RxlDsmZViKCzheTKS3jKn8E=;
	b=Ibd9dveVqkZPig4KCbWTKEPofI1VHQLtWiKNGoO21Kk4olLd1+eJe6Xt8Rrt3fIhy73Y
	 hRxz6F6nqJCYQNrlNwENHHYApwLcPERpzDHeUZGbhjtvqUsz1RGKJEdoOQwr6q2nRS903
	 yI7ukJPEiz3CNWTdTq2SCOKF9FpoBAi746rYecDMaKDAmpmEgQXuUsEDy5T47db8T2HEC
	 2rA/G9apdalllO3wR9SqdKugqKuRhbWQSntjic4OXBG/p00ZLl1qaNgVst2ewtgDkm29+
	 1do/n1gNt2WMzQ/cmR6pBUbMLdzyGL/FD7uLsvnSUAt1leIlEyFfet1iwatP7AiqSFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8AB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38abd15807eso1534305eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601024; x=1799205824;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VflG9x5prHmqr5fCdnH6RxlDsmZViKCzheTKS3jKn8E=;
        b=YbteLkquDR58Oji7VOojIoP52uAoi0JkFP33Mk09NIQMMx5NeF0AUfdEEIrdnkmFkw
         p248Fi0p/1uhmM9eYOkoY/JE7vddUSD7HWaCyv8LY74+Uh/f2hs9eK50ZLVUuRamxLoI
         K19VO84nIAukdEqNO1Y/7kC0YO+LJgFJeqEH2CNy/QbBfqQfxl+dnR7XxCpC6s3hfrbi
         RV1Z++tKsLRwWGff88MOiMvOpXOI/iQfVfrgz3u2J2GlbTEENIexS7hnzGjogkRxKSDg
         XPiXDBYgvK+y7GPwya2f5g0ycX6IfTfQl99nH79cHdsHcoEEH0DiOTmnmqWRotJ16h/1
         3P4A==
X-Forwarded-Encrypted: i=1; AL+hErEdFlrACYw7xELoRzDd++SBZME4S8VPNjjp8pFzs37g4UlG1nEGZJ3bKjpp5mCtzIaeqhSahX5gZKZohIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvFJ3tyBKR32AnM1I8A547DdfrmySyYQaix59TT34xBfB7pYDh
	cBJ4OLLBx66wb3jtOwJ6wfzxqtDiUx+qGcrLZ7Fbxt+FSSv1dedyjXWj
X-Gm-Gg: AZFdTZf6qBLEZ9tRe537SzoISKcDNopLbkzwKgTf9UpCfiWnYLyOUF0fsLKNXSvH7sC
	9j3919VW+Rz+EEQ+J/Obqnhna4JVgjGoPwE3HwXs87175wdn+l47WYpE5gqqPHieyVUhaSHRwyq
	KVMqlWpOvLPlQHngq4Z3r1Ok5sKUIN8/hJgTo52p+FHVnPzI8ctiN6d+kVeTDIaVSYwq6Rtr65U
	zTAItXUKln76fA83R30GkuteoUyftdH786JlqC/IpGIRhAmG37h+t0JSmSncHvFBehwGt0flfuv
	0A1dyX/vmkvaa9NeU8m1J3L3YF0pwl/jc3kNApzUFckVEPbp6YyNMLJiqHlb/2Zq+1pcUIqfaRL
	MC8WAw6TtxPTC4c6GSNvcZ+1hVz0KMkMcHKIbSl7DJbyOEBYEBUoWPuEgm3WWwprSnkvqM3AAfq
	mIKJ2z1+DFqzzKSow6WnuB3UIe96U9JGXXJ7mWCk+fIjGHWloMQHPnQz3OuBRurM5H4f9dUz8At
	VfaN+jN2bqKcIGOdZ8R094AQerfcxKgE7YfILWmd32SFtxC+0en6FOjtvn0SDmfZaPSkccATerN
	+rLQO4ctrNCT3aIT82cAplmFMqFd6qP3T/4UJmJ09atEBDUU/AA=
X-Received: by 2002:a05:701a:6959:20b0:1b7:7637:2517 with SMTP id a92af1059eb24-1c9b75ff4ecmr24223642c88.8.1798601024132;
        Tue, 29 Dec 2026 19:23:44 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm109160176c88.11.2026.12.29.19.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:23:43 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: brauner@kernel.org, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, viro@zeniv.linux.org.uk, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: check ownership of detached mounts in mount_setattr()
Date: Wed, 30 Dec 2026 11:23:39 +0800
Message-ID: <20261230032339.903640-1-yifeichu24@gmail.com>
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

mount_setattr() authorizes the caller with may_mount(), which checks
CAP_SYS_ADMIN in the user namespace owning the caller's mount namespace.
However, do_mount_setattr() also accepts the root of an anonymous mount
namespace without checking whether the caller has authority over that
mount namespace.

A process can pass a detached mount to a task in another user namespace.
That task can then use mount_setattr() to clear security-relevant mount
flags or change mount propagation, even though it lacks CAP_SYS_ADMIN in
the user namespace owning the detached mount. open_tree_attr() is affected
too, as it uses the same code to change mount attributes.

Require CAP_SYS_ADMIN in the user namespace owning an anonymous mount
namespace before changing its root mount. Do not apply the origin check in
check_anonymous_mnt() here: its origin check is needed when copying mounts
between mount namespaces; it would reject a detached clone after the caller
unshares its mount namespace even when the caller retains authority in the
mount's owning user namespace.

Keep namespace_sem out of the fast path for attribute changes to mounts in
the caller's mount namespace. Detached mounts and propagation changes still
need namespace_sem while checking authorization and updating the mount. The
capability check is therefore done outside mount_lock, and the mount's
attachment is rechecked under mount_lock before applying any changes.

Fixes: 2a1867219c7b ("fs: add mount_setattr()")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namespace.c | 44 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5297,9 +5297,24 @@ static void mount_setattr_commit(struct mount_kattr *kattr, struct mount *mnt)
 	touch_mnt_namespace(mnt->mnt_ns);
 }
 
+static int may_mount_setattr(struct mount *mnt)
+{
+	if (check_mnt(mnt))
+		return 0;
+
+	if (!anon_ns_root(mnt))
+		return -EINVAL;
+
+	if (!ns_capable(mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
 static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 {
 	struct mount *mnt = real_mount(path->mnt);
+	bool namespace_locked = false;
 	int err = 0;
 
 	if (!path_mounted(path))
@@ -5317,13 +5332,14 @@ static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 	if (kattr->propagation) {
 		/*
 		 * Only take namespace_lock() if we're actually changing
 		 * propagation.
 		 */
 		namespace_lock();
-		/* invent_group_ids() walks the tree, only walk a mounted one */
-		if (!anon_ns_root(mnt) && !check_mnt(mnt)) {
+		namespace_locked = true;
+		err = may_mount_setattr(mnt);
+		if (err) {
 			namespace_unlock();
-			return -EINVAL;
+			return err;
 		}
 		if (kattr->propagation == MS_SHARED) {
 			err = invent_group_ids(mnt, kattr->kflags & MOUNT_KATTR_RECURSE);
@@ -5337,6 +5353,22 @@ static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 	err = -EINVAL;
 	lock_mount_hash();
 
-	/* Checked under namespace_sem already if the propagation changes. */
+	/*
+	 * Detached mounts need namespace_sem for authorization and revalidation.
+	 * Drop mount_lock before taking it, since the capability check may sleep.
+	 */
+	if (!namespace_locked && !check_mnt(mnt)) {
+		unlock_mount_hash();
+		namespace_lock();
+		namespace_locked = true;
+		err = may_mount_setattr(mnt);
+		if (err) {
+			namespace_unlock();
+			return err;
+		}
+		lock_mount_hash();
+	}
+
+	/* Recheck after taking mount_lock. */
 	if (!anon_ns_root(mnt) && !check_mnt(mnt))
 		goto out;
@@ -5353,7 +5385,7 @@ out:
 	unlock_mount_hash();
 
-	if (kattr->propagation) {
-		if (err)
+	if (namespace_locked) {
+		if (kattr->propagation && err)
 			cleanup_group_ids(mnt, NULL);
 		namespace_unlock();
 	}
-- 
2.43.0
