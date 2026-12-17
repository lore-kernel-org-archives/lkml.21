Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526806;
	b=X2nyeJYiaYWi90moo2dJpsibOT4qW9skM5m2/VhjsVdrNP05wvEJnAofjwOQ+AtpTERd
	 hi+YzDT+zSmhq/wdc31/ykMC8zxtEHF/icIBddWrMO4bJTmgPZjS/WYhRc/R17soJ0yNu
	 7wT7kfx/e7Yd8hORnYoxWmb2KIuccIrVQ+pcmCg2HRm1MNhoIs2/j/j0Gy/+ePjp05cLW
	 ZJdTPIbMjV177xS+4VD675e0A92uujzhKjqkOISWTV8PKT9HLYg4ieT7sfzlAhhK/pZh8
	 ptjjO1fYB4KvmnZb/Nj1Eya3jrY8vQ4WypyEReqnCXRDifggnCI6bRPKCEkmQwEL3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
	b=34GdFyDQ9LVRkBqf0YASZaNbDGT7fJ1/xr7r5Kjo7fYl5cmY3UVe1MoK1KVReptNf59b
	 s1G654fgc1nwg5/szKFVLG/uQbHCJE05N6Py1R6GijCp5TN1ObAQUG0TQQYdlYJeMv64n
	 2G2/PuQpexaHWzLGj6trMkWz3tMlbeREVlLF9U6k9saHKPVhKmJ6HFjJFtLBlwrf5G4+B
	 1Qk4OFBYvxuCWnRJ4eK8QYy0plr4jwL/5JLVB9Ex6fyHjYDdfnGaUOK8rCSmIXr126wBW
	 o73KjmDifmzk8LEmV4IDKFePgUizF37s1f3hhYxwL4D/LWhu3UHghb8t3h8A7H555xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MiEHr6yK;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440D4606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440D4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MiEHr6yK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec860521d9so651460f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526803; x=1798131603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
        b=MiEHr6yKOjmZGjb13tFyfGEEqqk6cgbUUO87M9KivuH28oqYYAgqq6DR2FbZYd27Sm
         h/8zXXy1UbsS0ALDyyAL3KTpcNqpBNOJ5uY6kGfOLzYaeVUfGiHGaN/M+I2zVQrw9jGP
         DQqoRdtu/CzR/oGe53Qob24zZxrZcE4Z6qLy3/lDEi2pgf8n5MeptfdGu65Axct7aN8N
         CXiaSwG+hfu9Bb0jynnZ3kEY4O06GJbAC6iu2iwmmbQuLj9Fj7LHPFaq6Zbrr2oORdOp
         XNyIzukRKBeC3MgWlg3VVBc63MKAjKTW43BMmqyXdCGzfYXVfWBs65VwOmjZ2kqtn4JW
         5ZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526803; x=1798131603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
        b=ff2s6uNmsaIJ1GaK9FCy82zK5ZxVm66gt5PWT7FUGRa35hXwQCcD2De179LeBbdt5m
         XBrmGH/nfKPJD9RfjgqSyasj+3nN4agUjQLJSumI1GJz9i6mxcEx0aS4B2ounV0htZeI
         Xs50Qh8XPLJ/TdlRWmwD8H3WV+QjlKVrsaGgSHokypG163VgZ+tGTCXrmRqeIevSz8lT
         DgQhVCFRSn7LFlRtgbiBtRymAK+XMBrVLPzD2YIW1hpk0TFyjdcQNUi6Gw6FrDT5RZip
         ZXnWQi3BjV1ebiY8lEGYBQBq+JcpBI3PiKkiapmt9B/vJlw13Dt24uj+E441ZwMvdh12
         Ktiw==
X-Forwarded-Encrypted: i=1; AL+hErERLIf7EmXUGIn2x8rUPEulgucMHoAMPItJKfSW1BD6oPBlOwXpd2XiukcQyMNkQ4yCa6Nyfha5yk07Z2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy+mqWUN8lcNa0FAqdcSxfdJl14Rc7kJ1kcX3bdqL9ETTDeIUs
	dd/qvOurqAKoB7HCJPuGClozWRgNkOazW6bD7L5s7cwXsaz24h7v510CuSIVasabmqM=
X-Gm-Gg: AZFdTZeJqu4iNMTeC6OXTNk5mdazzs+79pY3bNgawFRZ3+b3kh0Mg8dU4mSjlOyyFuN
	4ALgR6f0LTj1NZkqF2mHmAXSQ5M0SreHF4ylcOzcQ54dgG1h+wJyF1hG3vx0asg42ki9+gZnHQa
	dizXQ9y/tMS2bm++eTvymbSbG3DpOklUb7+OC7qpHMBlKKnATKY0pG5GeQfXoi0tWtf5ZyzZu87
	8mqfopJx6nGgarc1D8myA4RVLhHyit5zakyJE3s2zOylv9kH9B1tkBMwibEVYkpgnoQOd1ymCoi
	+YQ5lBq0O8Gc9WGsuZkvH8bUjmqV+c40TlcwTjlVaxwbWKcB02sBsGWL3YqQO+6RVpNCMANIggB
	6jZDgXb6wdqHLGMqYVvAQVwaOEclsNVE4oJ1IqaDmjHlJvoslSlULlIsbNsjVhgxeEZQ+GSkXKi
	AotLnEJwpfvJPjQrsUsU7idX6HXATgOLYOb/f90YfMvUyPTDy1VopWGy4v2SVXij1rmUj7vB4WF
	3nt0UQeVwGvRgciD3OG84uEDa/BRRoM3RdbOGIR1ykCdOGuez5c+AriG9ZgOr3tIUVc51jkav5C
	SNOdxL9aNT0IcdvJkFH1JFiPUVAc84L7De4N0pXFYnSTiyAnBqPaOBtqEsXbs+V8VM1e0Es6ZVr
	qXOAAHaHQF4V6tuhprRHn5+H+hNx3FGTm/emIBzsxYPE3CTCoQ8k=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr3857174f8f.35.1797526803154;
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Thu, 17 Dec 2026 17:59:12 +0100
Message-ID: <20261217165956.2732454-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

ceph_handle_snap() can deadlock against handle_reply() when a realm
split names an inode that is still I_NEW (last patch).  The other
patches validate snap messages more strictly, fence the client for
every kind of corrupt snap message, and fix the problems on the way
there: closing the sessions from the messenger worker could hang,
tearing them down raced with replies, close replies, reconnects and
async creates and left requests waiting, and it freed snapid maps that
were still in use and the global snap realm.

The series grew from the SPLIT deadlock fix, as the code it touches
had more problems:

- 1-17 fix the lifetime of requests, inodes and sessions: replies and
  cap messages of sessions that were torn down, waits for I_NEW under
  mdsc->mutex, snap_rwsem and s_mutex, recovery overriding fencing
- 18-30 synchronize the cap teardown of sessions with async creates
- 31-36 fix the teardown of the sessions of a fenced client, reconnects
  and the lifetime of snap resources
- 37-43 validate snap messages and fix the SPLIT deadlock

Every patch builds with W=1 and lockdep, but the races have not been
exercised at runtime.

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/
Link to v3: https://lore.kernel.org/ceph-devel/20261216171224.1546604-1-max.kellermann@ionos.com/

v4:
- new patch: assert mdsc->mutex in __verify_registered_session()
- new patch: don't take the root inode away from the mount request
- new patch: don't look up a new r_parent with ceph_get_inode()
- new patch: add ceph_find_inode_nowait()
- new patch: don't wait for the reply directory inode under snap_rwsem
- new patch: don't wait for the inode of a long snapshot name
- drop a reply if its session was torn down: clear the target inode
  under mdsc->mutex before releasing it, and document that nothing may
  wait for I_NEW under mdsc->mutex
- new patch: drop cap messages of sessions that were torn down
- new patch: don't let session recovery override fencing
- new patch: don't export caps when the client is fenced
- new patch: use the target inode of a LOOKUPINO only if it succeeded
- new patch: don't wait for I_NEW inodes when removing session caps
- new patch: ignore stale OPEN replies
- new patch: don't add caps to sessions whose caps were removed
- new patch: move the auth cap of a forwarded async create in a helper
- new patch: don't wait for an async create under mdsc->mutex
- new patch: assert s_mutex in ceph_iterate_session_caps()
- new patch: keep the position of a cap iteration when a cap is moved
- new patch: don't move the cap of an async create to a torn-down
  session
- new patch: take a reference to the session of an async create
- new patch: don't dereference a cleared snap realm in async creates
- new patch: fail async creates whose session was torn down
- new patch: complete async creates that fail before the inode is
  published
- new patch: fail async creates that get -EJUKEBOX after the
  submission
- new patch: don't kick cap flushes of a failed async create
- new patch: don't reopen the connection of an unregistered session
- new patch: don't reconnect sessions when the client is fenced
- new patch: release the global snap realm pin only once
- look up split inodes: skip reserved inode numbers again

v3:
- rebased onto ceph/testing; d43fcb0d6bac there already bounds the
  split lists, and f812377be58c discards an unfilled target inode in
  handle_reply()
- validate the split lists: now only skips them up front and fences
  the client for a SPLIT, too (new subject)
- new patch: don't unregister a closed session twice
- new patch: don't link the unsafe target of an unregistered request
- new patch: wake unmount when the last request is unregistered
- new patch: fail new inodes with iget_failed() if filling them fails
- new patch: fail the new inode if an async create cannot be submitted
- new patch: drop a reply if its session was torn down meanwhile
- new patch: fail the requests of sessions that are torn down
- new patch: don't wait for closing sessions when the client is fenced
- new patch: don't free snapid maps that are still in use
- new patch: fence the client if a snap message is cut short
- new patch: check the trace length of snap messages
- new patch: fence the client if a split realm cannot be created
- new patch: put the split realm if the snap trace is bad
- look up split inodes: wait for inodes that are still I_NEW and retry
  instead of skipping them, looking up again those whose instantiation
  failed; check the realm info before the lookups

v2:
- new patch: move the snap client fencing into a helper
- validate the split lists: fence the client on a bad count
- look up split inodes: look up missing inodes again under snap_rwsem;
  allocate the inode array with __GFP_NOFAIL

Max Kellermann (43):
  ceph: assert mdsc->mutex in __verify_registered_session()
  ceph: don't unregister a closed session twice
  ceph: don't take the root inode away from the mount request
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: don't look up a new r_parent with ceph_get_inode()
  ceph: add ceph_find_inode_nowait()
  ceph: don't wait for the reply directory inode under snap_rwsem
  ceph: don't wait for the inode of a long snapshot name
  ceph: drop a reply if its session was torn down meanwhile
  ceph: drop cap messages of sessions that were torn down
  ceph: don't let session recovery override fencing
  ceph: don't export caps when the client is fenced
  ceph: use the target inode of a LOOKUPINO only if it succeeded
  ceph: don't wait for I_NEW inodes when removing session caps
  ceph: ignore stale OPEN replies
  ceph: don't add caps to sessions whose caps were removed
  ceph: move the auth cap of a forwarded async create in a helper
  ceph: don't wait for an async create under mdsc->mutex
  ceph: assert s_mutex in ceph_iterate_session_caps()
  ceph: keep the position of a cap iteration when a cap is moved
  ceph: don't move the cap of an async create to a torn-down session
  ceph: take a reference to the session of an async create
  ceph: don't dereference a cleared snap realm in async creates
  ceph: fail async creates whose session was torn down
  ceph: complete async creates that fail before the inode is published
  ceph: fail async creates that get -EJUKEBOX after the submission
  ceph: don't kick cap flushes of a failed async create
  ceph: fail the requests of sessions that are torn down
  ceph: don't wait for closing sessions when the client is fenced
  ceph: don't reopen the connection of an unregistered session
  ceph: don't reconnect sessions when the client is fenced
  ceph: release the global snap realm pin only once
  ceph: don't free snapid maps that are still in use
  ceph: move the snap client fencing into a helper
  ceph: fence the client if a SPLIT has bad split lists
  ceph: fence the client if a snap message is cut short
  ceph: check the trace length of snap messages
  ceph: fence the client if a split realm cannot be created
  ceph: put the split realm if the snap trace is bad
  ceph: look up split inodes before taking snap_rwsem

 fs/ceph/caps.c       |  39 +++++-
 fs/ceph/crypto.c     |  39 +++---
 fs/ceph/export.c     |   8 +-
 fs/ceph/file.c       | 105 +++++++++++---
 fs/ceph/inode.c      |  50 ++++++-
 fs/ceph/mds_client.c | 323 ++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  13 ++
 fs/ceph/snap.c       | 225 +++++++++++++++++++-----------
 fs/ceph/super.c      |  17 ++-
 fs/ceph/super.h      |   4 +-
 10 files changed, 618 insertions(+), 205 deletions(-)

-- 
2.53.0

