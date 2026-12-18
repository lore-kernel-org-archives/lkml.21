Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590645;
	b=KH52dKWOEltpO0j/cJ1WhXMR56oy3AHqvfx2vUqQRiLSUnFEHyLiHiPJsUM0qBsY0U3+
	 hv3vxwM/DwSQt3355GqkL1lBDA4PFP2ABSMADuWhC7c4mRWPW9m1Ec2I8vkcP+8+pAI1/
	 yYEMB9BDY5tzL7q9c2jmZLbW6VsTZKuoQJeWnQJD6C1b3hqqLW8fkbKB/wMNXbmCeGSTd
	 eW7Gt5kM8zom3wgZ7qtf704OQsRP7DwR7tUQHLcYHgLzpKgFRT3xEraSQVgQcmsUcow6C
	 LboJTxEqPjcRdtwElQdqtT0s0S2O3GyJDO5sCwUUqm9bEvedSSiB9XAWG0Rp1WY3CyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
	b=G3Wc/VopZqXw9yEfFUDVf8GJfQm6eFnmpZ0z2j+sJlBaBKyE7QwE/KWZnUuZuOPYB/gK
	 hAfk4X24Ty/pzFdP7uLVST6bf5/zUFLjZNJnwKDgQm+LP9xe0f3zYNQNKNA8r/ZNIcMol
	 8GTXTKMXRoTPHznGmbwjPxoe6FSDfTiKC9DlkDwgD89BSyz4SE7c6c5r9zU+FkuL4Z7Qm
	 lp9PKqUUq8zDs4hCEfNc5oZt7DsrgCpU9C9Qd+cKmtljC7RuQd/d4mCY1OIFRLvXGAvTD
	 2VhUxz3v334UEfHsa50iPEd0F1FOf71PU8SHKoLgbnRVQ3V8bisHM+32zw0yeY/q5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peY532mw;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD32606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD32606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peY532mw
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so378357eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590644; x=1798195444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
        b=peY532mwmVLAeW1AVGhZOTRJ6gcH36uwW6kcvAEFbDHErEzFWOTmR1VegBGd7Ziwmu
         sbrJzhBvlSHECz5J4KyPWVDndvkRdN0JsFmxy9lMrOUksUZjAfggnkMY6P8zCAEgAjYJ
         MH/eqChVtibj2H+sKAPEQZJw8PwuW2lnD+hQAfuJkGCONk0LwOqcAoIqIt45ZgZYx0r4
         CcDzFn+Tdop3CNiv4dWT636SVvCCQZI7VkDvaYtsUfO2RXRP8ibx9X4yr0dJ1BCIQfBh
         jTtvV8whFXHLfX1eK6Wjvco0jOcRI+taRaAPwjmbzmRNlqKmH+1Iwvxwd4pda/ZG6q/5
         mMhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590644; x=1798195444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
        b=jKn1+FijqAqHHBYUF05HLwc6TUrOVVKnBbcKKwFXCtDeJWjTYlIhVxvDIdUs+zZcNW
         Dm1Bsktip828xrOdd46cWC+ehOnbahhDTjhRXWIZcXI0BskFIe7BEm2m7BdPgD514p78
         SO4rplF+Xjvsm60r3IZNRDdBP3VCq15/xoQPqfO2G8Ef0rlsWcbg472K5JZYCD1Kfs3k
         dgmd7lQ6yNca2777BwBQxFovLF4igFfnTEm0PjE2eD1KTiozP7GSZAjBKO2OBxcrVYJb
         tpidAniZPwfQKbLr20NKfh5xXsXixrXS5vvCOQof+Ne4e8194712PUxTxDcZgb2x8zst
         0+0Q==
X-Forwarded-Encrypted: i=1; AL+hErFxdaJEIOkanhPdF1+OiK+xLK/O7nj3YzCw7ELK33Vf7PaxQc9LZU1BDsk71IkxmQ7BtRjnr8xhwi/PJlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmgR7hTCodIqDw+yyBQPdhRByNK/vJnWOb82T8T8cmz+k1aPfP
	keAjW5YIuRan+7m2lqJlqAy3Y8d5mR+JUTA+OE5wREEF6AMZ2SKhnioS
X-Gm-Gg: AZFdTZeLg+NYO+0xKD4JEl5zC5cf9ozVb2KE175uSk7Ojr5m0nMnNq/HYwBLhj5xGET
	jo9CnXpiSxDPZcJyz9QHzFWmTum8FK66r0vngGpF78L6EKwKfzNedLb4NUAo3tOuXtlUt4D9PBO
	yqWwzyaD66fA9wGMoN/JDMpIXai40FpEbMTVU33q5FC+BvSKJtKmsoSwP7p7uWNmZuy3EQF7tl3
	0TTdfRG7CuafPJrlHsn2reXEki+RsiK8q7iF5RH8se0dslMD6+7pGLPUx81IBViMLPb2JJq1RL+
	Qgn7gYtsWXvIC2tW9EgvMUE80qMzudVrc+weorkB9gkvJ6Kwj4nkVjTv8Mg8Vy1HS7VlupLPKpl
	w/ivbxwq048zqnzm+ra3HWmpjCUB3KiFFRwRLeretwWojHz850GrEnNu8ewe0rW49VKyJek9feN
	0Z0zALwgn2wtzEMyNVRMa5mftdfxNdtEUn/FGArxa1xIFR7mqa3VyGwBRFciHp8osu8abs86vJ8
	wqH/OivO3EHgecL27qbFJrzD2RMmfIe9+hePlc/+4MBUUVsOrL8rr/mxTAkNjcXBMi3tWfIK609
	D4o5XFWsNKrPwlHTZsjT+mF3NUKBB/169oIQq3pI1BNKoQzTS0D1PDwH5o0DOHMrVD2AK8U1LrF
	DLYxLTnF/6ZxweUFTsuEMZkJf/LLLvMSZVVjYVbTOKYF/ls1WPfHIZUlbKNg=
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr6415324eec.20.1797590643756;
        Fri, 18 Dec 2026 02:44:03 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:03 -0800 (PST)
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
Subject: [PATCH v7 00/10] filelock: share nfsd's delegation recall filter
Date: Fri, 18 Dec 2026 10:43:45 +0000
Message-ID: <20261218104355.47010-1-dennylin0707@gmail.com>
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it. nfsd already keeps
recently recalled delegations in a bloom filter, but that filter is
private to nfsd.

Move nfsd's filter to fs/locks.c and use it for both nfsd and
F_SETDELEG, with one pair of filters per superblock. When a delegation
being broken is removed, record its key; refuse a new delegation while
its key is in the filter. Refuse changes to an existing delegation once
an unlock is pending. The record and lookup for the local lease path
are serialized by the inode's flc_lock.

Changes in v7:
- nfsd computes its key and takes its reference to the filters the
  first time it tries to grant a delegation on a file, instead of in
  nfsd4_file_hash_insert() for every OPEN (Jeff)
- zero the buffer that the filehandle is encoded into (Jeff)
- describe in this letter how FS_IOC_SETVERSION can fill the filters
  (Jeff)
- Link to v6: https://lore.kernel.org/r/20261216150730.96063-1-dennylin0707@gmail.com

Changes in v6:
- key the filters on a hash of the filehandle that exportfs_encode_fid()
  returns, and of the inode number and i_generation only if it returns
  none, so files in btrfs snapshots no longer share a key (Tianyi, Jeff)
- compute the key only where sleeping is allowed and keep the hash in
  nfs4_file and in a new file_lease field, fl_deleg_hash (Jeff)
- FILE_LOCKING selects EXPORTFS
- keep the filters per superblock, so that filling them on one
  filesystem no longer refuses delegations on the others (Jeff)
- inode_set_generation() also gives the delegations on the inode the new
  key, and carries a blocked key over when the inode has no lock context
- check the filter after leases_enable, so F_SETDELEG still fails with
  -EINVAL when leases are disabled
- say in patch 3 that F_SETDELEG now fails with -EAGAIN for 30 to 60
  seconds after a recall
- delegation_blocked() takes the key along with the inode
- Link to v5: https://lore.kernel.org/r/20261215081231.96219-1-dennylin0707@gmail.com

Changes in v5:
- move nfsd's bloom filter into fs/locks.c and share it with
  F_SETDELEG (Jeff)
- drop the lease manager of its own for F_SETDELEG and check the
  filter in generic_add_lease() for every delegation (Jeff)
- use an inode-based key for both callers and carry a blocked key across
  ext2/ext4 SETVERSION changes
- age the filters by elapsed time
- refuse changes to a delegation pending unlock
- move the refusal trace into the shared lookup so nfsd refusals are
  counted too
- make the shared filters 1024 bits; nfsd's were 256
- no Cc: stable any more, see below
- new subject, was "filelock: don't hand out a delegation that was just
  recalled"
- Link to v4: https://lore.kernel.org/r/20261210234108.29596-1-dennylin0707@gmail.com

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

nfsd's key changes from a hash of its knfsd_fh to a hash of the
filehandle that exportfs_encode_fid() returns for the inode. That one
depends neither on the export nor on the parent directory, so nfsd and
F_SETDELEG get the same key for an inode, and the knfsd filehandles of
one inode share it. Like the knfsd_fh, it tells files in btrfs snapshots
apart. Encoding may sleep, so nfsd computes the key the first time it
tries to grant a delegation on a file, and generic_add_lease() before
taking flc_lock.

The key is only as precise as the filesystem's filehandle. Filesystems
without export operations, such as cifs and exfat, and handles larger
than MAX_HANDLE_SZ get the inode number and i_generation, as in v5. A
filesystem that fails to encode a handle only some of the time, as
overlayfs can when an allocation fails, gives that inode two keys, and
a request under the other key is not refused, as before this series.

The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
on ext4 without metadata_csum, and the filehandle contains it. The
SETVERSION paths go through inode_set_generation(), which gives the
delegations on the inode the new key and records the new key if the old
one is blocked. A real generation change starts the 30 to 60 seconds
again; setting the same value does not. Each change to a new value while
the key is blocked adds one more entry, so the owner of a file can also
fill the filters of its filesystem with repeated FS_IOC_SETVERSION calls
on that one file, more cheaply than with recalls. As with recalls, this
stays within the filters of that filesystem. A limit on how often the
key is carried over would let the owner get past the filter again by
changing the generation once more than the limit allows, so the series
does not add one.

A recall that nfsd starts on its own, without a VFS break, records the
key kept in nfs4_file, which is still the one from before a generation
change, so a request under the new generation can miss it. The previous
knfsd_fh key contained i_generation as well and had the same boundary.
When a delegation is removed after a VFS break, lease_modify() records
the key kept in its file_lease, which follows the generation.

Patch 9 enlarges each filter from 256 to 1024 bits to reduce false
positives with both callers adding entries. Patch 10 gives each
superblock its own filters; they are allocated the first time a
delegation is requested on the superblock or nfsd first tries to grant
one on a file there, and nfsd holds a reference to them for its recall
callback. The filters remain approximate, and the users of one
filesystem can still fill its filters with repeated recalls.

Nothing is marked for stable: the fix needs patch 1, which is larger
than the stable rules allow. A backport would need patches 1 to 4 and
6 to 8.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file and retries F_SETDELEG for a while when
it gets EAGAIN, since an unrelated inode can now hit the filter too.

The series is based on nfsd-testing, because "NFSD: Report
WND4_CONTENTION for a recently recalled file" changes the line that
patches 1 and 5 touch in __alloc_init_deleg(). On mainline, only that
line of context differs.

Hungyu Lin (10):
  filelock: move nfsd's delegation bloom filters into file locking
  filelock: age delegation bloom filters by elapsed time
  filelock: block new delegations after a recalled one is removed
  filelock: reject changes to delegations pending unlock
  filelock: trace delegation grants blocked by the bloom filter
  filelock: add inode_set_generation() helper
  ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
  ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
  filelock: enlarge the shared delegation bloom filters
  filelock: keep the delegation bloom filters per superblock

 fs/Kconfig                      |   1 +
 fs/ext2/ioctl.c                 |   3 +-
 fs/ext4/ioctl.c                 |   3 +-
 fs/locks.c                      | 267 ++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c             | 100 ++++--------
 fs/nfsd/state.h                 |   3 +
 fs/super.c                      |   2 +
 include/linux/filelock.h        |  41 +++++
 include/linux/fs/super_types.h  |   4 +
 include/trace/events/filelock.h |  20 +++
 10 files changed, 370 insertions(+), 74 deletions(-)


base-commit: b333863075709f5f14764c4cbd580a6873f74619
-- 
2.43.0

