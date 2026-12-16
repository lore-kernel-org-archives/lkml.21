Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=hT3jtFCFpaLIqjxg0EkY8xWObqzgywWC4uHazsRhDcOAEpRugMqcWiIqXJhn5PZm6Xri
	 WhmgRDaxE42yKiWrPv4OXaHxeD6EwoBi4ZzASOGfueWT0JNiql3kEPmm0JJKwhAJtmpAG
	 bI/ctLjGSC2fu146OrSkHMUpmBj0Y/pE8Ej5R96VgPJyXpoWDJC+Xq9HkooiZwQhN1ZtV
	 Omi6ZyD/qsdfqMAjERIlQ1i3aFrCgVxjA6k8mjLqQFvrDI4CHtNXN0Zj4fLwbYBpnnPMT
	 1fvoc90Iymkx6ZI0xd4C9Js0JiwX8uvjDmjvpvDSGAIPR58lU03PFndVyP57vhJVWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
	b=AJzD6PwsJm1dr/lKVVqh9t19btRnbpvio2nnRks1fbWNXQGO5hNtsylcZpMvqJaXxHLw
	 S6Kf+cznx+cgK1RN3HSpP6jvp/zxoQfVnpMlM2k21zDBkjCGIwUajrYCFzLWIFqDG+vyl
	 fVcreO07lb7FyQwjZMjcX1o76L2WiTnNg2fJCT0BPh5gDK3W2Mj16UYDN+ozvvX9+utvF
	 061Ie0AVcv4up4sd63msxpIIBiWtwL+xG0Jl8CGXlJutxoSWXknokwbsEzXD8KfrsDXGN
	 E2EGhHnaldiBM0LM97PD2qJ7cwdKLII0TefLJ/flVR3NmU2dVY+HoEpE7F1BiZP/wdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XkAbaXYi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229C1606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XkAbaXYi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21493765e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441154; x=1798045954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
        b=XkAbaXYivhzJk8iErHl/FMeUgMpSl2yRlH26qEys23+zyKDMeIhyJEfXq+MJgYekao
         bDJvv7azipkDrkX5kKyv1qsH4V10DYgDpEt8yv6OgWoxRsTlH0VedSZpLvcGHnD7AM8P
         C+C/o8RliM04rIi1OIFS0ym3KP7DaY5mBrGFsjn1jptN9mmNvAyVXG7ps2jSwC+m39ev
         RQ6DQQ0TQT8iwyKKGqgkIaHu/AwDqBYhQCIJu+j1QfXUBg8uX4n1xcQlj+h6iVUV0u57
         TcDLCcvDnxB3g79TR7Zo6YYBGbYY06l16fMYzOuGV6GzfVr4Azg7lZajgCbN00qK7i6d
         y0mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441154; x=1798045954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
        b=Iw6yhIBVW2RfyTBCJN6N58craX1HbpquVABopG8o7MW91ioPt7WuhzodHsFcCejg7Q
         KRB5YtRQ4oApdhBKqK9vPYSs0/INHbKTbcic2KIdQJUR7DvTIn0K+6hSvulUDBexB3fN
         HWuS6Lu98f7oPwGJBm99HVIdOGjVwtMhPOs0cf+1rNtg5Y5RyqyAGqo6l6Qm8zR73vRg
         6Rl428keoYDaGhfAzn0UxaaQENaBRElenSwpH9WV/MvCTX5eHaB/ClH+hfVy6EzO5Eoy
         WpTgDxXwt6nPf7hrlxW8kOktFWTuiP9espzncnyiMByW2vJldaqHEDXxvHQ07R3nJYDY
         u7cA==
X-Forwarded-Encrypted: i=1; AL+hErHV6B+tL5pG9LRDhHEpJtWQ4d9HgPSS8HQO4qcWJH6dnE3D4rDP6ErsgLSeudCnEDfUpiFs42De6MvmsLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0r9uQPB6/DzvXWQagWbRwC4BGxTtaU092jNb+pASh2U7axoV/
	A50I06ZV891efixtjhaMWt+lhDAu/iZ2uXUB9skPRH+f2dc3Te2aysRQBttQ6Lo/IoDaGmGrwEP
	R1CQEKt4=
X-Gm-Gg: AZFdTZdIKH/k3vRmLYbZ3dR4nggtYwIb659y7rH8waBKvukS4I2D/N7N65nJ4kcXREu
	Q+WfjBsiKgYIEiEXwEnhmVj126mL1FF91+a81togbPM5Lwsr7kkfm2gjw/XiorvHVmoQ9ft5Sud
	8j3Y8aO2XnUyg0mv/Mv1WoOWGKTZ600+ElvKTQLzSsXb6WyNgO2rlXDe6XD8xI1z3fFx0mYkZcn
	qNjbZwiO5P3A8/kyjNH546ZJaCwtFxJCMXlIvb+jTH2V7JyvLaMrIW/F3eFtpITtcEpSBDWWCkL
	IhzUFm3dAOybZp+6/vtwEjfL/1r5wD7Tb71xoEJcvfBtT08AHq1Q7p7Ml11NG0l3F7zLjNey0ER
	QWGDcWV559RY1WdymixJ3wwKKK/j8KKZShfmHBOjCMmjEKfP2FfRUPl4YX/4qrAJSJ+Geif/PZd
	qK5sFfntp74c/b79AVwMfSm7n/8sz0wU4IBvu2VGk9/NY/BB08nvEpoi05UPnpWpV0QZpKLt9Ft
	kN1y6w62ndkhNW6XKr0/OV3Tc8QU6+++0n5pPyst46MrnnbvfS+82pVIx2EW2rIFZ/WWrNK7kSJ
	JGYdoJf9uMuIdDugvfXsx0biqF//fB/qeDaZ+MWA1tHmMKj8z6EaHiqcyF2gSZV2H4hgbauGxsr
	Djn+qdXQdX+EwRc3T457Xej9FYf8BCJeKJ2XP2oMxnZkttqUsPEaGkG6FaMMOPlihKvxzhO8=
X-Received: by 2002:a05:600c:e556:20b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd92d3a055mr47860935e9.28.1797441154534;
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v3 00/16] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Wed, 16 Dec 2026 18:12:08 +0100
Message-ID: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
tearing them down raced with replies and close replies and left
requests waiting, and it freed snapid maps that were still in use.

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/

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

Max Kellermann (16):
  ceph: don't unregister a closed session twice
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: drop a reply if its session was torn down meanwhile
  ceph: fail the requests of sessions that are torn down
  ceph: don't wait for closing sessions when the client is fenced
  ceph: don't free snapid maps that are still in use
  ceph: move the snap client fencing into a helper
  ceph: fence the client if a SPLIT has bad split lists
  ceph: fence the client if a snap message is cut short
  ceph: check the trace length of snap messages
  ceph: fence the client if a split realm cannot be created
  ceph: put the split realm if the snap trace is bad
  ceph: look up split inodes before taking snap_rwsem

 fs/ceph/file.c       |   8 +-
 fs/ceph/inode.c      |   6 +-
 fs/ceph/mds_client.c |  59 +++++++++---
 fs/ceph/snap.c       | 211 +++++++++++++++++++++++++++----------------
 4 files changed, 186 insertions(+), 98 deletions(-)

-- 
2.53.0

