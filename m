Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596735;
	b=uJEExmeAoEgeqP158MD4uKwOnHhu2kmgt1zTukQOHRf3u77tLq/RVbb3n5aLm56+74H0
	 P0IvLq/ssYZ5EVTWXw4Sq4hbG0flYXDi6ptSjiT1dTgTFC0jysjFPZXv4UakNzgq7zUDI
	 u6iZSX2qSwbcElL78zkCSl5Xjt7RoHurRpxLRbOi9CicB15xXAJEraR38b+ic5sQvS2QY
	 EksehR3XstZRgD24IaNvkUdxxJWKkjRgYZVQqwKaYFrSKeA5pUhOAVqXg8SU57N2gnGSk
	 ire8muePb5mW2kfANi6U811eSqtSuxJwHfcKnVWfDogNoIG/CtwGLU0JVQmFXqx2IfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
	b=uA+NuUCqEAJPNidg3XemIO7sVyxZU6vSr0Cm1GDL/ss7huFzFDTozMrG6zF5j07yAjEl
	 5MJmEGS53Jy0vxGnSCDHoVtAnt220IaN+Wuc2W/R5xvT5mrO4TuG1peezejVBt0+bjHuu
	 HaIrNqoRcAm3wblUZqsiO2slTrb03hg0jIxc1ulICaBtraj9p69agVppuweg57he9o9Q7
	 l6PANVEc1J2cPWrTqIaXNZVInDLqReFh80+B/L7cbbxF0VPt/1puyXso7hs2qCKKKhnn+
	 pABIGMQx77ondk7n9xWohCxl8MjUG33+QpNS7WJlgb6atmP4hBnCL0qhvozgfr7etNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GAdYY66l;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D43606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D43606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GAdYY66l
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so16400215e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596733; x=1798201533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
        b=GAdYY66lcGow+72ls3G9m5NDNAer+skD9rUIolua6J6oHoSk0zTENicOnKjR2q8Wf1
         Nw2u/lIoqcfmtGhvK1Xw6i2G+yllShHRBAWq06qTnfU7kWClxwiJiv8WhCu2u2OjQOAB
         Vd9rzwNnqmc19sRs/agcCQLzNNHAKCqf46ulRCmWQmoZ/FgLNPoLAknEm6N4L6UKSHtC
         j1t7qqPMxrsHJ7CS5NPkeEilFC6LROOB71EBtwdPlx8Z5I1ZAIWxKXQb2zhyUVA9lRd0
         4Zcz9Ym80pLsQaGRQKI+5nEZouvKi0ChPoIyknRcMvEQheczgndcuhEDPJKQcizsG0Mk
         rxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596733; x=1798201533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
        b=EGCFdz//6u7NoMS7sxi29Cj+QHFHVc1qBl+HvEynb64Jg92lR8Alvj5VPvyXQExZGx
         QFrcy4EoCPGLegLvagI3I+WlXtZ1opDTSs3AKyjcgHqSQd2ZePMZWMCh/FZ8uIMwdoRA
         SZm8eKPrwxwMs/j+gUNc7jqckuWmqFe7/x062lFQ4ovPVZcqFLzK3gCY0fNbBfk/s0DB
         nO4xglJL22MrS4XCj1YU5EM3SFFXjRkwLBI6Rzk6cW64kHoP+lGLsxuSqGSSi06hNfZY
         vIIdsKKu7PIkP6XTNwcV4ldHZnV4HBbRB2CFUT0mH7NOGWqFt4rGzvdMhnwVEWoA8PtQ
         H3tw==
X-Forwarded-Encrypted: i=1; AL+hErFrMCWtbZWVTqm6zblV8XR72ACGsLIGucfl9QYwBCI5wSrwxUhbypR5yPV9Mfs4akIeAwZJhEyX/j8BrUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVUXTma+6Hcjx1yo3uJPZZEpB7LitwbJ+4HhoqWZHjMPFeQTLd
	EOrn2w0oL1AqJ027PUCazZmEX7jLHToCw7bULaWswBxlC0nkpAAJhBpmep1drc9Fefk=
X-Gm-Gg: AZFdTZdtYuQJhEZ94LLwoaQM8mb6jRHZ0uvcFXqXTReHs0qcmfCu2O+1I3z9BshTMPQ
	wxmvWquGR5sOZGEMUPMGSQz7r33SGQ1ehn4whJmea2/cxV8SyMQOU/4zgwx5LWQep13YSv27/2J
	R/NVcjye1HxTYeo8UXCE1Y0wkUEIY7GNM/e5n8zhpBh7TOC2zNZzkd66AGMzZYHO35MbnsZ0nOj
	YLt296oL9ANpLscYsVPgkyJ+ni09pY220GVVso6ctGDSDeVjNKWDcBsbcN215JnN/biPBIZFuV7
	RWoAmQ5fEA1Kb5fIrPrrSe0zA4Ii/iTH5qwrGTkzsGTQACfInt3pf9t+yRSicb4NsM+kYMywKNA
	WkMshzWk9THvmjprR4gejl4SU+htfOG7Y1bduu5QTYdc19R22rNWaM8MJYKHcafnt6F6BFb26eQ
	S8MXeN0DWSh9rYdN8HlJ1Whw0NLhEbadMvsqU+A+6oeOV5NhyWhR4YbANhbN5SGIEAHL4mRxj9E
	p0RqhWJ8UkRMTBF3k3YY2TZz+UopD5Vz6sIoqwKxUuHcw2G0HvXorbYChsZasAgGd/xxQMNNe1e
	Mwvb5U+AOl5YovlTJlON3I8RUVIomiVyd3wv6oqeqQF3JnGndiIYJxO/EriChH6WY+D1Tw6i/i8
	xg8H+ECAgrZ1FNsvwf4dmEI3rIpmIanKfOAxwW9kwP/NJCnDFkKg=
X-Received: by 2002:a05:600c:3ba3:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bda1d9f21bmr71751685e9.6.1797596733496;
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 00/51] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Fri, 18 Dec 2026 13:24:34 +0100
Message-ID: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

- 1-23 fix the lifetime of requests, inodes and sessions: replies and
  cap messages of sessions that were torn down, waits for I_NEW under
  mdsc->mutex, snap_rwsem and s_mutex, recovery overriding fencing
- 24-38 synchronize the cap teardown of sessions with async creates,
  and fail async creates and unlinks that are lost
- 39-44 fix the teardown of the sessions of a fenced client, reconnects
  and the lifetime of snap resources
- 45-51 validate snap messages and fix the SPLIT deadlock

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/
Link to v3: https://lore.kernel.org/ceph-devel/20261216171224.1546604-1-max.kellermann@ionos.com/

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

Max Kellermann (51):
  ceph: assert mdsc->mutex in __verify_registered_session()
  ceph: don't unregister a closed session twice
  ceph: don't take the root inode away from the mount request
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: drop the pins of a request only if it took them
  ceph: don't take over an existing inode for an async create
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: don't look up a new r_parent with ceph_get_inode()
  ceph: add ceph_find_inode_nowait()
  ceph: don't wait for the reply directory inode under snap_rwsem
  ceph: don't wait for the inode of a long snapshot name
  ceph: don't wait for I_NEW inodes in readdir prepopulation
  ceph: release the new inode if ceph_get_inode() rejects the number
  ceph: count only hashed inodes in total_inodes
  ceph: don't replay aborted requests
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
  ceph: fail async unlinks that get -EJUKEBOX after the submission
  ceph: reject delegated inode ranges that wrap around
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

 fs/ceph/caps.c       |  28 +++-
 fs/ceph/crypto.c     |  39 ++---
 fs/ceph/dir.c        |   9 +-
 fs/ceph/export.c     |   8 +-
 fs/ceph/file.c       | 114 +++++++++++---
 fs/ceph/inode.c      | 120 +++++++++++++--
 fs/ceph/mds_client.c | 358 ++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  14 ++
 fs/ceph/snap.c       | 225 +++++++++++++++++----------
 fs/ceph/super.c      |  17 +-
 fs/ceph/super.h      |  17 +-
 11 files changed, 731 insertions(+), 218 deletions(-)

-- 
2.53.0

