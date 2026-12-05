Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796447939;
	b=fHxxpzyHZiJy6nOvT6/dfp5iUbmIK7RPerSCf6YZLSZE7LfrVlS5QaXaM63Y27NSzf8V
	 3FCGZQR1D6Mykbh0CTSl/rrETnqDPASmQlSdlPM+7EPtD+wFwuzTaqvGdzbD0karbwjtV
	 Q8rXVhA0Y1Pca4dNRl7h4ZocOT4QdZHZlHzj5f+nHKZ4s9I2BHGacqOe1DroHxVyW4t+Q
	 dsmWBh4RRkKmLPK6Jcv5dkhD6TLRKSBSt7637YEbXQWifSZ7nJ3bSe9U9qNEPlWwdDr1d
	 //NA2KVlSlq5RplL5xq7dZdDplyFNy7PyyZjvJdGNryp3tXfLbKiZbc3JUcZzMnt9Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
	b=yHE+JZOXXkf5WD7JWdF6UPvdURqcG21zgyq1Oh4pDEt+vv2053zqz7j4sb757Ze9mHuz
	 1YumlOrlzYBLplTYd6ff5JsTQK0Av3PlqHzMzkyWk3N15pE1vUvdJyXwVVD3nBmDP+K9A
	 40iykXuI6t1qo+Yty8rvarZ+/AdnzcRFidtp6eDeHrGb9cslT+PdNHgnbxHy8cTF/SsOj
	 Qa1ELhII9LEqQPJvOXko8701QY1Y+wN5nOaQBPOJl8IbAD/J2Pxl8IgCAqwVEDprcZ5aC
	 hn1VpwsdSOqvFoxr7yNIhxU0TuZPNIdKbIDi3NgY0dLhutLLHqJyCZ9fNRm05qf02Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1BiXdfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B5606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1BiXdfd
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d581da0aaso221098166b.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796447938; cv=none;
        d=google.com; s=arc-20260327;
        b=j4jHswV+Gu44LsgQsREukzhAqQrtvkY1ZYf9xDv4kmr1V7z8rLGJ1mvyGAsRU1zFgY
         3sA1Sf0t7r9svPei+Wz1jAS0IT8RDbDhl1wReb6L+6Cc/dKpg+pyKt0P3iRq7Jx6GzRw
         ko+tLhtIiZoMRdf070nRoPCWHPj2vnVgKx0gL1NLZud9zrFASvOe+DlUI0/HwfbWOdxQ
         iDwHOAFyQc+lHJwAgVyxGewglBaXWttRXCkjJGqasZLoibeUKQxiJ60j3upR1BW71rxZ
         1T7oqXF1yrQDDn4XAUcwXrp71qQHQzf9GVug6a69nIvScGEq97YRaBayoJWgQJcWcgZA
         /h4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        fh=QvJKItMa6Orj2vjGjQiiSRD8kzLcME+JlOatPuWf3H0=;
        b=egn8txVByuhj6QkFRjEW9c7TSxmHYrSdnR5YkjfpVCiJ42CJgAx1wl4Co+9gASbdJy
         rhaXFnEG3mwN1m1ltvn7hNNrJdpgO2zBvGaphudE/0C02ZQZ08z+OuVSuigqbIRvDYvI
         /glVni20QzEZhU47era5RT/F2m2a7AWLsnTA4bgq82RWeVR6Xqk+EOBWdKrT8lWaANge
         OY+zaQv4w+JmMbnCyfbtoj9DQl8jrvt3A3jhdQGFN49H5cHVHh6116U8runGL7g/UGoF
         EETKJBwr5xAzmVisMzUSFB+uN2igsSanHgS9zrh35w2kNYnTincGmo32eHtb84oXxbj+
         bXQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447938; x=1797052738; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        b=k1BiXdfdHwTNE98W0PwZfNjyGKzXnF3oBTPGs8mRcJNAZJNpBTVC5nnWD1YYxfv3ZW
         YOyRzoKZ+Ho50aMWaFDLUH7qLcxHE3sfOtPmwX6XrNSolTPo5Mu+cTtYcAFbwnKJbYGp
         RitmTQg/b7IIYN28xtssKpu1qrphfq28H0kjtLLrHzjKZAYKyGbXaFNEwPN2Gcyt3dx3
         ZMn1Wh4uh2zOtwUrmZSd6TeFcM8eHB5ECQbmS11HBPSQqEgjKkHeZ3dM91QzS+JtWebm
         Tlxlu0FBd1uT7So6LQXmusG+bsWYwJugJWgsVaWR7XR7xT+3apZZyGk+92axYkp6t/80
         Fx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447938; x=1797052738;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        b=BysqE9j/o7bG3n42TqSUqs93wA4crDSjj0zXVK9XJGWrGgnTY6RZX6qS1mRzUwV8fp
         /d6kcGrJn7eEDMek8pfJr6EsJeTen37NAgFxk5+aG0pGgrdd+KsVGeca+oE8FTyHsDO1
         OhWiARAO0MByqcVqQkLInXm1NjY8wy9wbxjE9WPijK/Nqkx5zlJuLUHB3cHAU8zHMUtE
         o+lCEBy8i2r/e6AhdKI5Tc3/bH5AOFIhx/Zr9AQ3AFLo6HKl3HB+HDrK6TfybG/fUWuM
         FJpMjF9MHSoz5khQ7eeQ3r3BwvTawrVWoWp5dxtNdrDBIlyQzf/IB1HcE5XxXpFfV+HM
         jmTA==
X-Forwarded-Encrypted: i=1; AL+hErEBUYvGdIMm4gN2LKC2iQnikHk0YNcnQYQyTHBcIBpDawG47VRvyzQpwRUeBe5X9GVKwfqzMulmMtc4crc=@vger.kernel.org
X-Gm-Message-State: APuU4Z++sVrbNrtabuMDYpMywKh7g5qTcf+ZYQNiiUoosoKxxRpJO3bX
	JVPxwKBYNgFR5G3qEtKoUJN45GdSRVGCnLzekwHg854ErVc46p4UGjBQsWbzw9RXdlq6wQshqSM
	q0dO9YlYR4WsSNnLcDVF5UVBQTLk7UYc=
X-Gm-Gg: AZFdTZfRlEbrhh3FoMTLp7aG4QnWpXG9w9OBmNwh4gGBlds6nj3rvER62RZP4iZ9+2p
	w7xwmMqVhBHunJ/bq8hMvQP5jfapampH24G4hTwtgcnsnr9T7f57IhiYGFA4cOxEqzR6ipaE6JT
	M+bjFfTMJJDCUcBSbA19hubg0uWsotwIE7a6UCXICVRIroKNiV4mZF9rlRh8zRlD3UuM1gmB9IC
	9NRdD/VHmlKjXA9K0lxv7WUjT9RxImwy8nUOIBNXJt1LToxOOjsWh3EJzki8n993jp8/qoL2PKe
	b+53BbjgGyIrw/Htv5hFRwlvLqPopSbR3ThcyHkNNzZmtavqwv7K10PoiiRlj6Ynd0O8ZzjJBnH
	zTDON4ppKRKFu0b2ZHhh909MY2K125tYnEbzNImg=
X-Received: by 2002:a17:907:5c2:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c52621cb988mr282716766b.10.1796447937332; Fri, 04 Dec 2026
 21:18:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 5 Dec 2026 13:18:21 +0800
X-Gm-Features: Aa3M54rQZWAnixDUb48tQd3WLu5SLm7Z_ecACAA_BFCOor_ZcUOc6xnL6t6oSVE
Message-ID: <CANypQFYgKv3Gs-sR1bO7W241rknGqx1byaP+sXQNiKMjQ6s=Sw@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in lookup_open
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Eric Sandeen <sandeen@redhat.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue on the XFS subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

It is triggered by mounting a small-block XFS image whose journal is
sized near the minimum log size (requiring CAP_SYS_ADMIN to mount) and
calling setxattr() with a large extended attribute on a directory while
concurrently opening a file inside it.  Below is the kernel report:

INFO: task repro.out:9432 blocked for more than 15 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7586
 rwsem_down_read_slowpath+0x708/0x9c0 kernel/locking/rwsem.c:1114
 down_read+0x97/0x320 kernel/locking/rwsem.c:1576
 inode_lock_shared include/linux/fs.h:1042 [inline]
 lookup_open+0x201/0x1760 fs/namei.c:4466
 path_openat+0x6cd/0x1f80 fs/namei.c:5013
 do_file_open+0x203/0x440 fs/namei.c:5045
 do_sys_openat2+0x107/0x1e0 fs/open.c:1443
 __x64_sys_openat+0x138/0x170 fs/open.c:1460
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>
INFO: task repro.out:9442 blocked for more than 15 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 xlog_grant_head_wait+0x443/0xa10 fs/xfs/xfs_log.c:217
 xlog_grant_head_check+0x289/0x420 fs/xfs/xfs_log.c:-1
 xfs_log_reserve+0x2bc/0x780 fs/xfs/xfs_log.c:387
 xfs_trans_reserve fs/xfs/xfs_trans.c:174 [inline]
 xfs_trans_alloc+0x29c/0x980 fs/xfs/xfs_trans.c:260
 xfs_trans_alloc_inode+0x13c/0x4a0 fs/xfs/xfs_trans.c:1088
 xfs_attr_set+0x808/0x13a0 fs/xfs/libxfs/xfs_attr.c:1183
 xfs_xattr_set+0x14d/0x250 fs/xfs/xfs_xattr.c:186
 __vfs_setxattr+0x43c/0x480 fs/xattr.c:223
 __vfs_setxattr_noperm+0x12d/0x660 fs/xattr.c:257
 vfs_setxattr+0x155/0x370 fs/xattr.c:344
 filename_setxattr+0x286/0x610 fs/xattr.c:690
 path_setxattrat+0x367/0x3b0 fs/xattr.c:734
 __x64_sys_setxattr+0xbc/0xe0 fs/xattr.c:764
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Showing all locks held in the system:
locks held by repro.out/9432: 2, last CPU#0:
 #0: ffff8880005c6478 (sb_writers#11){.+.+}-{0:0}, at:
mnt_want_write+0x41/0x90 fs/namespace.c:531
 #1: ffff88802994d2d0
(&inode->i_sb->s_type->i_mutex_dir_key){++++}-{4:4}, at:
lookup_open+0x201/0x1760 fs/namei.c:4466
locks held by repro.out/9442: 3, last CPU#1:
 #0: ffff8880005c6478 (sb_writers#11){.+.+}-{0:0}, at:
mnt_want_write+0x41/0x90 fs/namespace.c:531
 #1: ffff88802994d2d0
(&inode->i_sb->s_type->i_mutex_dir_key){++++}-{4:4}, at:
vfs_setxattr+0x12e/0x370 fs/xattr.c:343
 #2: ffff8880005c6668 (sb_internal#2){.+.+}-{0:0}, at:
xfs_trans_alloc+0xd7/0x980 fs/xfs/xfs_trans.c:258

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task triggers because lookup_open() is waiting for a shared
lock on the directory's i_rwsem while a concurrent setxattr() on the
same directory holds that i_rwsem exclusively.  The setxattr() task
sleeps forever in xlog_grant_head_wait() to wait for XFS journal space.

That sleep never finishes because its runtime log reservation disagrees
with the mount-time minimum journal size check.  In XFS, small extended
attributes fit in a logged btree leaf block, whereas large values live
in separate remote blocks written synchronously to disk without being
logged (unless experimental log-assisted xattrs are enabled).

At mount time, xfs_log_calc_max_attrsetm_res() estimates the worst-case
attribute log reservation based on the maximum local size and omits
remote value blocks.  Meanwhile, at runtime, xfs_attr_calc_size() counts
those remote blocks toward disk-space reservation, and
xfs_attr_set_resv() reserves log space for every block in that total.

On a small-block filesystem whose journal was sized near the mount-time
minimum, charging per-block journal space against unlogged remote value
blocks pushes the log reservation above the size of the entire journal.

Since the journal cannot provide more space than its total size, log
flushes cannot satisfy the reservation and xlog_grant_head_wait() never
wakes up.  The setxattr() task sleeps uninterruptibly while holding
i_rwsem and filesystem freeze protection, preventing directory access,
freeze, and unmount, and triggering a hung-task report.

To fix this issue, we can subtract the unlogged remote attribute value
blocks in xfs_attr_set_resv() when log-assisted xattrs are not active,
which keeps the disk block reservation unchanged while matching the
mount-time log reservation model:

diff --git a/fs/xfs/libxfs/xfs_attr.c b/fs/xfs/libxfs/xfs_attr.c
index c4bb59633ce8..ef51158a1948 100644
--- a/fs/xfs/libxfs/xfs_attr.c
+++ b/fs/xfs/libxfs/xfs_attr.c
@@ -332,12 +332,19 @@ xfs_attr_set_resv(
  const struct xfs_da_args *args)
 {
  struct xfs_mount *mp = args->dp->i_mount;
+ unsigned int nblks = args->total;
  struct xfs_trans_res ret = {
- .tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
-    M_RES(mp)->tr_attrsetrt.tr_logres * args->total,
  .tr_logcount = XFS_ATTRSET_LOG_COUNT,
  .tr_logflags = XFS_TRANS_PERM_LOG_RES,
  };
+ int local;
+
+ xfs_attr_leaf_newentsize(args, &local);
+ if (!local && !(args->op_flags & XFS_DA_OP_LOGGED))
+ nblks -= xfs_attr3_rmt_blocks(mp, args->valuelen);
+
+ ret.tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
+ M_RES(mp)->tr_attrsetrt.tr_logres * nblks;

  return ret;
 }
diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..a0ef5c557ef2 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -2920,8 +2920,8 @@ xfs_attr_leaf_entsize(xfs_attr_leafblock_t
*leaf, int index)
  */
 int
 xfs_attr_leaf_newentsize(
- struct xfs_da_args *args,
- int *local)
+ const struct xfs_da_args *args,
+ int *local)
 {
  int size;

diff --git a/fs/xfs/libxfs/xfs_attr_leaf.h b/fs/xfs/libxfs/xfs_attr_leaf.h
index 72639efe6ac3..b74fcf3a3041 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.h
+++ b/fs/xfs/libxfs/xfs_attr_leaf.h
@@ -100,7 +100,7 @@ void xfs_attr3_leaf_unbalance(struct xfs_da_state *state,
 xfs_dahash_t xfs_attr_leaf_lasthash(struct xfs_buf *bp, int *count);
 int xfs_attr_leaf_order(struct xfs_buf *leaf1_bp,
    struct xfs_buf *leaf2_bp);
-int xfs_attr_leaf_newentsize(struct xfs_da_args *args, int *local);
+int xfs_attr_leaf_newentsize(const struct xfs_da_args *args, int *local);
 int xfs_attr3_leaf_read(struct xfs_trans *tp, struct xfs_inode *dp,
  xfs_ino_t owner, xfs_dablk_t bno, struct xfs_buf **bpp);
 void xfs_attr3_leaf_hdr_from_disk(struct xfs_da_geometry *geo,

The kernel console output, kernel config, and C
reproducer are available on Google Drive:
https://drive.google.com/drive/folders/1nUNZj2FTnUvwAS8FkvgN8WdznOhC20S4?usp=sharing

Best regards,
Jiaming Zhang
