Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839549;
	b=OHErj0oJyZZ/L3wcgzM6uqumi4MEjCa5/HDfVq2a0ROvftgWrlewz+Mp0IIBzFDsd2ed
	 CQY+8WAlXWrkLeeaRK+ayELi2BpvFSvmczPFPcjDMPFzZoBOYEj9gAocJuym/uhArlGSz
	 l3XhrSpjFkjqDki1mD3LqWVCtNttL3tZ47g/k2vGliY7+yek2kmXFq4p18vOPKZ4b1v3k
	 76BF1Y26RJ/HoOYU9C7utahYlllnZ1stdemTcocOjYrNJv5/G1eXTFUS5LkhAhhXMY6aO
	 OfIXU0ZS1cML0lijOFsAXLlWW9H/42K1cnxlROV3R3KBuYpM09RdMdS9oriGG00mXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qHL1YkDemfy889eVfNZd02pC+iNuKGmyIr9/0wLOMIk=;
	b=2IDeB9x704jykvsevN3ZDNErFJo2I+cSbIV91Pypa3pNRH28BqemuT3KB4iFwacZ5MkD
	 gf7zYXvf1MpzAdkokmP0o2nMkZW3N8kL37pSLkfI35UHOzrqUZoQVIx9YFsQ+HgL+M6GK
	 AwANfPKmc+Wl6Hj+ih9d95wsfJww/6AYHVqPmcnkLTJNVdh565argQJM2oelEDrhYMq7q
	 h+fgWdvnSjDnf59Jkejjw0bmA6xi19lQ0TTF2iV1V1yHt7Wgs24cV5NQ7Gk2DO3+qdwMP
	 YyFPFgXuB62QtiG8nG3apeY2J1Kt4XrPfcTKIWwMD1yLU8Ury+iufi9D2pP7JIlez4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RDHwEJWO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9EE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RDHwEJWO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2259020f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839546; x=1798444346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHL1YkDemfy889eVfNZd02pC+iNuKGmyIr9/0wLOMIk=;
        b=RDHwEJWOVtc0KbT8Rd9QY5CkfdEqJkwxG10UXNF/dSIxGAP8llf+tZL+kIF4F0UTVW
         6WIJlIyilDIKKNj5QjEKcaTlgPv6N6MtZrzFnc4YSJIF9uP36vRdTDcSBUoMyQgNrvxE
         q20ZnNOlTJaAB+s9hHvdHTl2tjJqv/md0JkHFO+LIbCXX/QBEeTFvvRm7M950IsySMvI
         V3MN0C2zmzW0czzghEkLyxqLbz3GgVj6WSMFsMDCxfnKMuD6rkIEzYe5v8x++P7JiA3b
         H9kSPj9JK8P7WAcFVxXao5t9tFPQD6LQyH1tYOatOx4vBzEHngIBASD+XxOEHVV3av2Z
         fxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839546; x=1798444346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHL1YkDemfy889eVfNZd02pC+iNuKGmyIr9/0wLOMIk=;
        b=Cx91mucnz8nwWUlWtNY2AbM3tZ02PHcFSzRbjDThqBGVwU9nfhgNXuQqymlbGCZOcB
         MLfKjwe7i1rSB8rumJgmg3b49CZaxgGfAcUKiCjRtks5i/cDuVRjU33fzcJaiMZrZJSu
         cYJTTeohdj1Ezy8t0z4P8Vh/1RjCDDaZtXp1YCiDxMdLJozQ93pjm4jbRD5G6PnwZBSm
         VXuuhX4GF+ZwIRzZ6/ZSFaU0+LWl21Z8tz6OsrRHWS8mVinD/YuDz1+UXCY0oyav7vwS
         Pp4H80Ld2lcYKOmBVabvmAYozVpzHZzSck24Q5cUY3/Y9oWQfZgqBHdkrJ7TJrrcBpOo
         o5/A==
X-Forwarded-Encrypted: i=1; AL+hErFvHVZDGF8aD15kGDgJHPJVKgs3P90LeU9nxjs2xlBItijcrqKT4zxFOBR+HbKUq47r4zURJuirAMvNSpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUviv4o9tV3JCKIdBqGFyZrbWZ3AfHDbn3Zf/3dV0CU9s52tZj
	50ooJlmMnZ+pex92tjAfeoy+fTOLZVlizmF0stU9yoWYhVzLX6L5nngpaJIWkBt/31U=
X-Gm-Gg: AZFdTZe0RATh/27AMvyl8bpetX0m9w6Hu2XRJUxOLCLCxcTJoa2/Cp0Kj6UXts92zMc
	6CGnxMqyKHwB8jgRtMMOPz3S4dO08WBvEzuOTkRe89Py5lqi0T6FA5nY1GygUviCa15Juy265fK
	4qOIawPeYUj2qkBysIfAjr+XF4NkrY9evNegb36K4Sn+X+Mgm147W2AnIQaJVhzDgfZS56WHJ2w
	6VLyZvZz+dzNNgfQeZWDExmeGGERDN/CcjM1usIRyjj9Yd/VTccd7T2Atc6FTMaZccT+UuXoM9Z
	QiPFUBpkxpSipJCmhJ1hKEnZGlEL+B5uqaqirliaZgPe86+ZYoVG8umsVPgZEuXKBegaKX4dxOE
	egWWkB0N097oTouqxjxheExTkdRB1yRdTtpEBHeLdErugNXumCZjvtHhuPGWSzGcEou+iqMsdEN
	rm/G22/zAlDG4oCCUCEmpqu9+xdi92ixhlxWb2rkz7+nGM1Rg/8o2o1RDZaQlXec9V8VGlzH/f2
	YnOEU+xGLFR6wcC3l6A5Qqz6rK6EXbtDR4n+VBuprYgZ1DnOxsE8kHYInM+jwjTTCMte+fShmm2
	dkAD/ukoEa4Ubi/kRgUibBSia2hEMr7g3NpgtPpic8ncUmkHrjUoLvarvuQ+5u4Jx6JZT/+BTAh
	J6dQ+RnCojqHLNdPcPRDBjcGW0r+i619STUjty3Fz/T8L+nNYSnYcZoKmjQKhHqRX6MwnbBw=
X-Received: by 2002:adf:e002:0:10b0:4ef:debc:4046 with SMTP id ffacd0b85a97d-4efdebc41admr1666803f8f.15.1797839545902;
        Sun, 20 Dec 2026 23:52:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:25 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 00/64] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Mon, 21 Dec 2026 08:51:05 +0100
Message-ID: <20261221075220.308494-1-max.kellermann@ionos.com>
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

- 1-26 fix the lifetime of requests, inodes and sessions: replies and
  cap messages of sessions that were torn down, waits for I_NEW under
  mdsc->mutex, snap_rwsem and s_mutex, recovery overriding fencing
- 27-48 synchronize the cap teardown of sessions with async creates
  and cap exports, and fail async creates and unlinks that are lost
- 49-57 fix the teardown of the sessions of a fenced client, reconnects
  and the lifetime of snap resources
- 58-64 validate snap messages and fix the SPLIT deadlock

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/
Link to v3: https://lore.kernel.org/ceph-devel/20261216171224.1546604-1-max.kellermann@ionos.com/
Link to v4: https://lore.kernel.org/ceph-devel/20261217165956.2732454-1-max.kellermann@ionos.com/
Link to v5: https://lore.kernel.org/ceph-devel/20261218122526.3429257-1-max.kellermann@ionos.com/

v6:
- don't wait for the inode of a long snapshot name: reject reserved
  inode numbers
- new patch: continue a readdir with the name the MDS sent
- new patch: continue a snapshot name lookup with the name the MDS sent
- new patch: put the layout pool namespace if an async create gets no
  inode
- new patch: wake flush waiters when purging the cap flushes of an
  inode
- new patch: account cap flushing by the flushing caps, not the list
- don't add caps to sessions whose caps were removed: retry an EXPORT
  whose target session was replaced, and handle one to a rejected
  session like an EXPORT without a target
- new patch: queue no cap release if allocating its cap fails
- new patch: split ceph_inode_shutdown()
- new patch: add no caps to a shut-down inode
- new patch: mark a session opening only after allocating its OPEN
  message
- new patch: shut an inode down if its dirty auth cap can't be exported
- new patch: mark a session hung only if it is still open
- drop "ceph: don't move the cap of an async create to a torn-down
  session": with the previous patch, the session state checks under
  mdsc->mutex rule out its race
- don't wait for an async create under mdsc->mutex: fail a forwarded
  request instead of sending it if linking the inode failed
- complete async creates that fail before the inode is published: fail
  the open if the callback has shut the inode down, also after the
  resend of a forwarded request
- don't wait for closing sessions when the client is fenced: wake a
  waiter when the client gets fenced
- new patch: don't open sessions after a forced unmount
- don't take over an existing inode for an async create: print a
  rate-limited message instead of WARN_ON_ONCE(), and fall back to a
  synchronous create
- fail the requests of sessions that are torn down: drop a reply if
  the session is gone when the request is looked up
- new patch: reset r_attempts only for the requests of the cleaned up
  session
- new patch: drop replies of requests that wait for a resend
- move "count only hashed inodes in total_inodes" and "don't kick cap
  flushes of a failed async create" before the patches that rely on
  them
- don't wait for the reply directory inode under snap_rwsem: drop the
  handling of an I_NEW reply directory, which can't happen any more
- don't reconnect sessions when the client is fenced: don't let
  check_new_map() warn about a skipped reconnect
- fence the client if a SPLIT has bad split lists: keep the type of i,
  drop the list pointer initializers, and rename the label to fence
- look up split inodes before taking snap_rwsem: don't warn again about
  reserved inode numbers
- don't take the root inode away from the mount request: drop Cc: stable
- add or correct Fixes: tags of four patches, and shorten and correct
  commit messages

v5:
- new patch: drop the pins of a request only if it took them
- new patch: don't take over an existing inode for an async create
- new patch: don't wait for I_NEW inodes in readdir prepopulation
- new patch: release the new inode if ceph_get_inode() rejects the
  number
- new patch: count only hashed inodes in total_inodes
- new patch: don't replay aborted requests
- new patch: fail async unlinks that get -EJUKEBOX after the
  submission
- new patch: reject delegated inode ranges that wrap around
- don't export caps when the client is fenced: move the helper to
  super.h
- don't reconnect sessions when the client is fenced: also after a
  forced unmount, and in mds_peer_reset()
- don't wait for an async create under mdsc->mutex: reject replies
  before the deferred resend, and cancel the resend when the request
  is unregistered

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

Max Kellermann (64):
  ceph: assert mdsc->mutex in __verify_registered_session()
  ceph: don't unregister a closed session twice
  ceph: don't take the root inode away from the mount request
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: drop the pins of a request only if it took them
  ceph: put the layout pool namespace if an async create gets no inode
  ceph: don't take over an existing inode for an async create
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: don't look up a new r_parent with ceph_get_inode()
  ceph: add ceph_find_inode_nowait()
  ceph: don't wait for the reply directory inode under snap_rwsem
  ceph: don't wait for the inode of a long snapshot name
  ceph: continue a readdir with the name the MDS sent
  ceph: continue a snapshot name lookup with the name the MDS sent
  ceph: don't wait for I_NEW inodes in readdir prepopulation
  ceph: count only hashed inodes in total_inodes
  ceph: release the new inode if ceph_get_inode() rejects the number
  ceph: don't replay aborted requests
  ceph: drop a reply if its session was torn down meanwhile
  ceph: drop cap messages of sessions that were torn down
  ceph: don't let session recovery override fencing
  ceph: don't export caps when the client is fenced
  ceph: use the target inode of a LOOKUPINO only if it succeeded
  ceph: don't wait for I_NEW inodes when removing session caps
  ceph: ignore stale OPEN replies
  ceph: wake flush waiters when purging the cap flushes of an inode
  ceph: account cap flushing by the flushing caps, not the list
  ceph: don't add caps to sessions whose caps were removed
  ceph: queue no cap release if allocating its cap fails
  ceph: split ceph_inode_shutdown()
  ceph: add no caps to a shut-down inode
  ceph: mark a session opening only after allocating its OPEN message
  ceph: shut an inode down if its dirty auth cap can't be exported
  ceph: mark a session hung only if it is still open
  ceph: move the auth cap of a forwarded async create in a helper
  ceph: don't wait for an async create under mdsc->mutex
  ceph: assert s_mutex in ceph_iterate_session_caps()
  ceph: keep the position of a cap iteration when a cap is moved
  ceph: take a reference to the session of an async create
  ceph: don't dereference a cleared snap realm in async creates
  ceph: fail async creates whose session was torn down
  ceph: don't kick cap flushes of a failed async create
  ceph: complete async creates that fail before the inode is published
  ceph: fail async creates that get -EJUKEBOX after the submission
  ceph: fail async unlinks that get -EJUKEBOX after the submission
  ceph: reject delegated inode ranges that wrap around
  ceph: fail the requests of sessions that are torn down
  ceph: reset r_attempts only for the requests of the cleaned up session
  ceph: drop replies of requests that wait for a resend
  ceph: don't wait for closing sessions when the client is fenced
  ceph: don't reopen the connection of an unregistered session
  ceph: don't reconnect sessions when the client is fenced
  ceph: don't open sessions after a forced unmount
  ceph: release the global snap realm pin only once
  ceph: don't free snapid maps that are still in use
  ceph: move the snap client fencing into a helper
  ceph: fence the client if a SPLIT has bad split lists
  ceph: fence the client if a snap message is cut short
  ceph: check the trace length of snap messages
  ceph: fence the client if a split realm cannot be created
  ceph: put the split realm if the snap trace is bad
  ceph: look up split inodes before taking snap_rwsem

 fs/ceph/caps.c       | 158 +++++++++++++++--
 fs/ceph/crypto.c     |  41 +++--
 fs/ceph/dir.c        |  36 ++--
 fs/ceph/export.c     |  13 +-
 fs/ceph/file.c       | 127 +++++++++++---
 fs/ceph/inode.c      | 165 ++++++++++++++---
 fs/ceph/mds_client.c | 410 ++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  20 +++
 fs/ceph/snap.c       | 230 +++++++++++++++---------
 fs/ceph/super.c      |  17 +-
 fs/ceph/super.h      |  21 ++-
 11 files changed, 971 insertions(+), 267 deletions(-)

-- 
2.53.0

