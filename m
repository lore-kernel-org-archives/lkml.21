Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569194;
	b=SJ29BobEkLEKN3o/kJA37nGw2z5+tUh4uRlnGDfl2vUg4plf1Nx+hQXBE8HppSI2bYHv
	 vocsEkSAYFF4HEo18sZf3hejj2aQ2DDWE45WFb2fN2QCDQRh+lMLXiqeuOLuNbFQrt104
	 JIuO8+bh9PeqW/U/PY5c3FjnLSlItWiotTUWRrbJyWQdPGgaDtms9xOvlTrqQ2QMqtiwz
	 v1pE0OVSJlFGi306SisIpsVqe7tTPpZyZWmkMHFmRiUbSqqbFx360F0I034jWNJsGosAM
	 +A5vr/HkA0FlLmvSmXXvNokVthmfeZRyPXTtEuOjJ4o203NUDOx6/cXOuncMHhUW3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
	b=5pJTw0ONnSdr3JQEKd7Y2LsV9OOS2QH4RTWid2SRMLJvrun50yo3340xzNQTZoJVkTOX
	 XLYEtHJkNElYR29diX/Lf3VegBGE+8VOzTqnfDJQLVrMljcVrzzA6MMfpDjN64VSszSl7
	 QUBaS1jlw23BQwqSbtSb7aABJ1z6L3Gt9G67EmBu9lElvhZKSvg7QG4GSja9BZ4QDyj7D
	 L81wwg5kdPALudOf+k+yS4Cq24lhQDsINIMee40UL2GDeq++iWRqtEEzmi2bBuVzLiiQ/
	 +n9651iFse4VksXV4tqXIwk5UCyAvElL1nDw9fsujhF73K1DlHvRsQDnZPgHdaybevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7QCBgd6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E350D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E350D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7QCBgd6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2039545f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569192; x=1799173992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
        b=B7QCBgd6NXZOJMlCz4YpbEq3wCxExKLzVkf/UcYhklSQN3HWSjsIqasZI22mzvoSkj
         tw6ogdAM1BeQQADV91e7p2gfKyM8uQSL+UoIiGzR/YZTi9Q2Yb2GO4hxGNNn4oW6d6o+
         qoNobXiDZUlq4tvK+gZZrWgI9MSfM3BOoCOSknUcSXV58UBPt/Gi8/IDBVLKv09yRggt
         OSCR563w/QXRn50sioDoyBgLKJMKrZP9bEwbjk6sB6QueIIJaJwKBPtRt3YsBibqNP1m
         Xw+z++OIBU6gd7czI6pdtlDLQypoo6sBudORg7wwFmR+6r1MFWpiL7s765G8PRvZSG/D
         GDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569192; x=1799173992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
        b=PgqS1Csj74MnjU3/9WtJQOmtLjui2hsN3I3Sr0BrUP76qypPbq+Qwf3UjBvCuO9HTb
         6eWA5/Pa4Adt8WnQl2pkWz361SQycSGBOYxactsTD9DLj3ckk0hJFx35+cqXsv/GdyXY
         LKM4+BsFC3JRB+ODOg2asIoLu3BSKehL14/2XDHn4Pf2tRhBtGM9c3LBTQhT56WOO7KD
         30queo0RMduxlHFnxZqjUrd4Sz116IKFAA+nymswZYi4sBho12D1XC+4Mdqp0vaA/nF/
         /rNiJEevRXvv83P9kgaiK+L+q0hPbbmBCOm3yLva+Tw4sPULw++sTFZf25pV90Yvv8Au
         U+yg==
X-Forwarded-Encrypted: i=1; AL+hErFf15LJnb7w43fk3ACk0Cr39/eQkV5y6j5dhxOXMSMnVXEcc/yQKEYZnhDkaT7u5iCqmeKf5nvV4z8acIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGowaqqJpm9hmRCWAyFG9O4FKW3aZuwbvWaFTSVYzsntHh+97JN
	hm5l6oCqFAGzF7H991NJLK8il+dtJRiEJZc214fK9D7h/yOgb1FgZrgC
X-Gm-Gg: AZFdTZdJJwsgHe0rlTHhTovqjb0IbqkepMMlGggPD+Us2IXQs/+9ZZ59sWvDyrtbwV+
	gTvkISXnF/ViJZg4Nj1z1MQ3mkKL7d+zmCiIfoT7fN1i6mZZfHpdBzGAiIIFNEDV5vFSvFfBFR/
	mNmXIcN9KQuFo+wdnOSxOCEerWT65RhbJ3qEY3UgG8b1hSWE+sJDluXlWuB1FO8pCkVk5GWTOKO
	ZiLy06jZxS8mqY1oJ7GM1GtL92U0WbBHDLQZZ4+Qf+dGs+PdvyBrfByY06Q4O821D4yORWpzJ6O
	dLReTMqnkSAKSX+fnaUni4WfOQW6AV7sJxdyQbwQZE4By2nq54ga2eN144+KsscXKrwDzthKKo8
	aLBkM7Ltr7kXYy/JP3RkXwpeM5h2oTeViDmnNjy2KQ7b3MrZ6SiEfEpFfUgpXc4AlA9jj+YwDfZ
	3sOZZYYiSGSLYnbP+0+LHnxeK30is+z+j0aoeUz3Xkv1QjujwYUZHevy8ZffkJ9qQ2lr6yE2cNV
	+1L5oA3pdALntqzUYo1ddTj/PJfiauAmVLwgnB5nNGuDFxnFxizusCnEoYpZjyaUk2aKOFZR/a0
	pYaWPBiRh6WvfX1yuSbfH++3VI8mEnL+2wDWDMNWlzCraVI=
X-Received: by 2002:a05:6000:386:b0:4f1:3775:15ec with SMTP id ffacd0b85a97d-4f1377518f6mr37567789f8f.50.1798569192116;
        Tue, 29 Dec 2026 10:33:12 -0800 (PST)
Received: from zambezi ([2a02:8308:b10e:9400:faf:460b:2f23:8f6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm68009431f8f.17.2026.12.29.10.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:33:11 -0800 (PST)
From: Ilya Dryomov <idryomov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Ceph updates for 7.5-rc1
Date: Tue, 29 Dec 2026 19:32:48 +0100
Message-ID: <20261229183305.3129770-1-idryomov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Hi Linus,

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://github.com/ceph/ceph-client.git tags/ceph-for-7.5-rc1

for you to fetch changes up to 1dfc5a077331b269f0299a129da5cf0ad3b09793:

  ceph: keep the snapdir component when building a path from a disconnected snapdir (2026-12-23 09:23:28 +0100)

----------------------------------------------------------------
A large pile of fixes all across the board, with most falling into the
harden against malformed input and/or things a valid Ceph monitor, OSD
or MDS server would never do category.  Outside of that, there are good
improvements in the performance department: Max eliminated a historic
lock contention point in the messenger and Xiubo continued his work on
LAZYIO mode and various IO500 scenarios, increasing read bandwidth by
up to 4-5x and write bandwidth by up to 2-3x in some cases.  Alex has
contributed a comprehensive series to address edge cases in the message
revocation area.

----------------------------------------------------------------
Aditya Merchant (1):
      libceph: use alloc_page() for ceph_pagelist pages

Alejandro Pacheco (1):
      libceph: validate CRUSH tree bucket node counts

Alex Ainscow (7):
      libceph: free the encrypted tail of a message revoked on msgr2 secure
      libceph: count each piece of a sparse read extent once on msgr2
      libceph: don't carry a sparse read's chunk into the next message on msgr1
      libceph: skip only the rest of a revoked message on msgr1
      libceph: don't receive a reply that was revoked as it was handed over
      libceph: reset the sparse read state when a reply starts
      libceph: revoke a request's reply before unlinking it

Andrew Morton (1):
      ceph: preserve data writeback errors in fsync()

Daehyeon Ko (1):
      libceph: validate CRUSH bucket references before use

Dairui Zhang (1):
      libceph: bound sparse-read consumption to received data in secure mode

Daolong Zhang (1):
      ceph: fix inode and i_filelock_ref leak on file lock rollback

Dhiraj Mishra (1):
      libceph, ceph: reject oversized mon and MDS data segments

In-Ho Yi (1):
      ceph: drop local lock records on unlock when the inode is shut down

James Burton (1):
      libceph: validate AES padding and challenge length

James Sawyer (1):
      ceph: bound the split lists in a snap message before skipping them

Max Kellermann (6):
      ceph: make field `i_truncate_pagecache_size` optional
      ceph: reorder fields to eliminate padding holes
      ceph: remove i_truncate_mutex, use i_fragtree_mutex for both
      libceph: add lockdep assertions to messenger
      libceph: add separate lock for con->out_{queue,sent} and con->state
      ceph: fix d_lock leak in debugfs mdsc_show()

NeilBrown (2):
      ceph: Use d_alloc_trylock() in ceph_readdir_prepopulate()
      ceph: Don't d_drop() before d_splice_alias()

Praneeth Balasubramanian (1):
      ceph: Hold s_mutex while waking up session caps in check_new_map()

Raphael Zimmer (3):
      libceph: Fix out-of-bounds writes with oversized monitor reply messages
      libceph: Only allocate new front segment for oversized reply messages
      rbd: Fail rbd read request on overlarge result codes

Shirong Zhao (1):
      ceph: validate xattr blob presence in cap messages

Sun Yuechi (1):
      ceph: reconnect on peer reset even if the mdsmap says the MDS is active

Thorsten Blum (1):
      libceph: Annotate crush_rule::steps with __counted_by()

Wentao Liang (1):
      ceph: drop the mds request if the inline read getattr fails

Xiubo Li (27):
      ceph: read ahead along the stride of strided record reads
      ceph: report the requested length in the netfs read metrics
      ceph: drop the unused subvolume metrics debug counters
      ceph: flush the OSD completions before destroying the mds client
      ceph: accumulate subvolume metrics per CPU
      ceph: invalidate a revoked cache even while its cap is stale
      ceph: do not ask for LAZYIO for a lazy reader that holds CACHE
      ceph: write back only the dirty bytes of a lazy I/O write
      ceph: ask for LAZYIO only once the MDS turns CACHE or BUFFER down
      ceph: keep LAZYIO with the read caps of a closed file
      ceph: flush the caps ceph_write_inode() queues from the delayed work
      ceph: write back a cap snap's dirty pages as soon as it is finished
      ceph: count a dirty folio out wherever it stops being dirty
      ceph: drop the dirty folios that a shut down mount cannot write back
      ceph: hand the lookup lock of an in-lookup dentry over to the reply
      ceph: don't read a folio in for a partial lazy I/O write
      ceph: do not hold a LAZYIO revoke for pages that CACHE covers
      ceph: ignore a cap IMPORT peer that names the importing MDS
      ceph: reject MDS dentry names longer than NAME_MAX
      ceph: do not round random read misses out to the stripe unit
      libceph: re-target OSD requests on PG merges
      ceph: only check the caps of a clean file early after its last close
      ceph: remove a closed session's caps before unregistering it
      ceph: hold the session reference until its last use in check_new_map()
      ceph: continue a retried netfs read from where it stopped
      ceph: return the existing snapdir alias from lookup and atomic_open
      ceph: keep the snapdir component when building a path from a disconnected snapdir

Yiming Zhu (2):
      libceph: check ac->ops against NULL in ceph_build_auth()
      libceph: don't finish hunting on auth failure in handle_auth_reply()

Yucan Sun (1):
      libceph: refresh middle buffers for incoming messages

Ziheng Wei (1):
      ceph: fix xattr leak on decode error in __build_xattrs()

Zijie Zhao (1):
      rbd: validate striping parameters read from the image header

Zong Cao (5):
      ceph: reject mismatched parent dir and unlock new reply dir inodes
      ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
      ceph: match extra reply parser to request op and avoid dir_entries BUG_ON
      ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates
      libceph: validate auth protocol before teardown and guard ac->ops

zhangdaolong (4):
      ceph: drop stale dentry when ceph_unlink() gets -ENOENT
      ceph: revalidate dentries under snapdir to drop stale snapshots
      ceph: fix slab-use-after-free of capsnap in ceph_put_wrbuffer_cap_refs()
      libceph: fix 32-bit object_base overflow in ceph_osdc_new_request()

 drivers/block/rbd.c             |  15 +-
 fs/ceph/addr.c                  | 747 ++++++++++++++++++++++++++++++++++++----
 fs/ceph/caps.c                  | 305 ++++++++++++++--
 fs/ceph/debugfs.c               |  10 +
 fs/ceph/dir.c                   |  84 ++++-
 fs/ceph/file.c                  |  48 ++-
 fs/ceph/inode.c                 | 118 +++++--
 fs/ceph/locks.c                 |  21 +-
 fs/ceph/mds_client.c            | 323 ++++++++++++-----
 fs/ceph/mds_client.h            |   1 +
 fs/ceph/snap.c                  |  32 +-
 fs/ceph/subvolume_metrics.c     | 275 ++++++++++-----
 fs/ceph/subvolume_metrics.h     |  26 +-
 fs/ceph/super.c                 |   8 +
 fs/ceph/super.h                 |  61 +++-
 fs/ceph/xattr.c                 |   5 +-
 include/linux/ceph/messenger.h  |  19 +-
 include/linux/ceph/osd_client.h |   1 +
 include/linux/ceph/osdmap.h     |   4 +
 include/linux/crush/crush.h     |   2 +-
 net/ceph/auth.c                 |  25 +-
 net/ceph/auth_x.c               |  10 +
 net/ceph/crush/mapper.c         |  55 ++-
 net/ceph/crypto.c               |   9 +-
 net/ceph/messenger.c            | 128 ++++++-
 net/ceph/messenger_v1.c         | 127 ++++++-
 net/ceph/messenger_v2.c         | 221 +++++++++++-
 net/ceph/mon_client.c           |  81 ++++-
 net/ceph/osd_client.c           |  91 +++--
 net/ceph/osdmap.c               |  33 ++
 net/ceph/pagelist.c             |   5 +-
 31 files changed, 2448 insertions(+), 442 deletions(-)
