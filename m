Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007130;
	b=Sr1nigS7GHo398EOz7rYMjHYebbfIWe181rXJupLZ/FvQC+80X1GnhR+e9G/qd+z/SwZ
	 /Yt9wzs1Ea1Dm+AADy7RocWClmVWQxQJkb8GIGSI3rWLtV7cLWU3I0G4Njy3MbGIPOO9S
	 t3XU/WreV9A4zNPhrBa2+4/TrxlJ3CyrutS2M0y+z7sEH2CH9KlMVaMs6dwtGNPTrbUeL
	 hFMexEKZMgQr5JPPJuRFDUa61ohyT1slBe2YnZHFKHjQLHlFCbAVf1LG9jtjJVKf9Uj8A
	 MVti+LbfaqwohAQnxWudVS4UYD9RZFegWLrKc4znWkRAKLD9Lji1Mn8lwj9/vnZBseg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
	b=0oWrt3U63fjCi4oXGEeGoKrRv4tetZJ+9sGFla1MU7PmUPteJVXGZzK02lz/H56qihhf
	 b47h3mQaSeUpieA7uXzd8vBPucy7h5fvI4DTyMrKpmlIdSP8udFbNRlwZ89QUjjb8nFzv
	 kasWxdvUkoM9eAgBfY3SB2aAqc+zIFOX8qh+Hd4gD1RYgOhHYSBGIo1xvEMEv9aglAZyK
	 XC6JspI98rwWiyQprPTOdHMSxm+cJMduBB9i6ektJ7Z/GGqU7IzbtS822Oxi+bLxM3kS5
	 HV3sva/MSWb0Ev+vYrbE5yhoBVH0FHzTPX4tkkw3F+VaF17Ij+o8R2pG8TSNonJZIZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=f1lTzNq9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02360606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02360606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=f1lTzNq9
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55ade1de0b4so12047101cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007129; cv=none;
        d=google.com; s=arc-20260327;
        b=UfqUGCosCtQ8/F8cm+iHYII8sWDf4M/liw9FVd+FAjawVtQMqwv5Js9tD1Gl1M5d7I
         p1hPNxTZUAGnepZwM8humxTuguGcv6S/5FoEXxYkezucXWTkABb9BbNJzHZHXuMLKYnT
         XSSoLch9TTcLdOrL9Z3mPZmy2XWYNir7HFJFAhnY0pC/2h1lwJEACzxxDbe3p7v7p613
         n4T2wP2ynqIYOcSr2mVxK6vX/c3Zhitu5kKNk51cnDacQ3jkSzXUnNwmQdD/2p+Cqp0R
         dVL6865S8/d8QrbE988E15cPugYjm6M9Chi1khEtKJcHx5P2w2P8A8wH9mtxkCWLSv2a
         kB1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        fh=y3OmmeTtORTS3AD/Sm909aKyEpSB3tBD0T6gcV+vSR0=;
        b=Q75qSG3UoU9JIW0D8W9bdw3rsjprz1UhC5rnVlz8vDHhwqP+rhanF4x2/cj4fWQklg
         kppTCSWkyrTKopDoVeFz+PPhvySYYUqkzUpAx+s1n8j5sQfvpbsFXMrDGzhCUhgqeXWM
         k5tfked19X5A/ZH2LtlNvhpfzHm8EYS66DD/Scoi99TYQSTc0mlpPStcB3uWhmjgWyWH
         jJI4CAmpSWtUFge31jMuzdOo42+ky4qgHW68VbBrE0ZlYQYevIleZHbhkAdTpDkOQ+i8
         4a76CPp8IHNjk6tp15RyS4SlR8K5S2+YBIqYpyQhiSClpVs3LeYred5cdWie8eKbbKj1
         mP7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797007129; x=1797611929; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        b=f1lTzNq9LmRoan8MTIOoXV3MPRcFWOmhPHtDb1e/qvpaOWQKun0ZReSFKDojXi1vOY
         Rgdy9YBFvW305HEH5fxiKJD6zaW88NhiB9x0KDVYIUzxvGi1TVENUAmU7seTKck6kJ6w
         goIJ+X6gUK8a6R6liNKhm1s78Agd4sEIPWhEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007129; x=1797611929;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        b=oWlLovfpxo0EfE+GaLjer7rMUXzMaocGhjWGHIMaZ9bYL2rwlnzOMVKJofLFHACpTa
         NjF2fyp+HWYQyZZhOkK2IRtgH/fjLqemQQuDvBUUh60pIhoLlGoP0rIv9mLzPCX3V6kQ
         IgoExkI7GrgOM96Dr/UtZlE/cpBTrj0pI622ecMrIDVoIU7b1+3GO70P8R6Lm+g1zZ+A
         wqKJPRejwEullS4MusS3jOpHRv5rxuPEE69xIgKgpVuCC81qWGz5wPSgdoM70cXGUQW7
         dpaJMD+4Y+ZmRgstKYKxyBzcTZzDSbSOvZUVDPQUuG+IicVjy8KMTHOtJ2k3luch9IlV
         2oYA==
X-Forwarded-Encrypted: i=1; AL+hErEBFi58GdT/qVI2D69Yl5Frl9nUf8rIhWv0fW+Pny+0eaMdzD4rEEiYF8WR2fOAxGnZgnaWMx/Yr2ZdjHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hPJD1JR+xdlv5nqhnNA9+4Tm/Otc6Ph77uYmIxtZ6zzDmFhWT
	k4UFPD+0DS3CNqJE7CfTKXqugriZBlhfbk7ypfo4Yuq/0UpQGzqdwcL8wpVFsfutcs6nYdRF2zG
	a1MwgvcQoZ1aJhFhGW8969g20vI4Hg3p4OFek7MXpKwJXcKx1GiFn
X-Gm-Gg: AZFdTZc3hgiG58y8EEG2LhYUfG3cFmGmb5bVlvKvUx+txAXFD3znQJgFvsLOWnpdnzF
	hvluwNjN9fsH7OjmNN0Oi/gVbKdnBAATSW183Jf2IP6EBF/b/MCTy0M7JwoeGra3k7ipXgdnLR4
	tLB5RtOjgBwu+uRSCrEWRhzEl5ogUO9AC/AmPlQQGkbwCFNKg6MM6TYQTTRTljTjG24bn09bMe9
	vr+fa9+SdUA/oQwx7B+9epq0aPMSNBJfMZMmJZpZnC8oZ3oSgcieBvwqno8ULyImawJe5OmRto+
	iDbwoYI2chHTqeW5I7qD7vO4+SVG5nMYyJSEH6uCwkcfhllnD2Ek+13uUGwG4KnizqITRAhQXaG
	HAJ4l844mQwzmS2lOFwRxdbuLOErzZ7tPBppjBvpENHQBJgso6jls/RZNGSXlLsPNbRb03L8=
X-Received: by 2002:a05:622a:191e:b0:55b:f621:e7cb with SMTP id
 d75a77b69052e-55e991b4966mr57288041cf.21.1797007128719; Fri, 11 Dec 2026
 08:38:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 11 Dec 2026 17:38:37 +0100
X-Gm-Features: Aa3M54rE02m9AQ5vpDz0ErEjsJSheX4-TjVPoI5KkCCfCKLcDPsbuevP5IqYOeo
Message-ID: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
Subject: [GIT PULL] fuse fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-fixes-7.4-rc7

- Fix fuse and virtiofs bugs reported by Sashiko

- Misc bug fixes

Thanks,
Miklos

---
Amir Goldstein (1):
      fuse: refuse kernel-internal files as passthrough backing files

Christian Brauner (2):
      fuse: make readdir requests big enough for the largest dirent
      selftests/fuse: test listing directories with long names

Li Wang (2):
      virtiofs: fix potential unmount or device removal hang due to
stuck FORGETs
      Documentation: note that fuse request timeouts do not apply to virtiofs

Miklos Szeredi (19):
      fuse: fix fuse_create_open() error path
      fuse: allow O_DIRECT opens of dax inodes
      fuse: don't invalidate page cache of dax inodes on create
      fuse: don't truncate under a shared inode lock in fuse_direct_IO()
      fuse: fix readdir cache size overflow on 32-bit
      fuse: reject FUSE_NOTIFY_STORE on a DAX inode
      virtiofs: fix DAX range leak on unmount
      virtiofs: don't abort DAX removemapping on allocation failure
      virtiofs: retry request submission from the worker on -ENOMEM
      fuse: don't take a lookup count on the root inode
      virtiofs: fix forget leak on submount unmount
      fuse: add FUSE_IS_EXTMAP_DAX() helper
      fuse: don't clear the rhashtable key of a removed backing
      fuse: reject zero backing ID in FUSE_NOTIFY_BACKING_MAP
      fuse: check for zero 64 bit backing ID on open
      fuse: don't allow changing the size of a DAX inode
      fuse: don't allow server side copy into a DAX inode
      fuse: don't allow FOPEN_DIRECT_IO on a DAX inode
      Documentation: fuse: document extent map passthrough

Qihang (1):
      virtiofs: fix lost wakeup on a full virtqueue

bob (1):
      fuse: fix stale @dax kernel-doc for struct fuse_conn::vdax

---
 Documentation/admin-guide/sysctl/fs.rst            |   7 +
 Documentation/filesystems/fuse/fuse-extent-map.rst | 125 +++++++++++++
 Documentation/filesystems/fuse/index.rst           |   1 +
 fs/fuse/backing.c                                  |   4 +-
 fs/fuse/dax.c                                      |  49 +++--
 fs/fuse/dir.c                                      |  37 +++-
 fs/fuse/ext_map.c                                  |   3 +
 fs/fuse/file.c                                     |  51 +++++-
 fs/fuse/fuse_i.h                                   |  14 +-
 fs/fuse/inode.c                                    |  89 ++++++++--
 fs/fuse/iomode.c                                   |  14 ++
 fs/fuse/notify.c                                   |   8 +
 fs/fuse/readdir.c                                  |  34 ++--
 fs/fuse/virtio_fs.c                                |  54 ++++--
 include/uapi/linux/fuse.h                          |   2 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   2 +
 .../filesystems/fuse/fuse_readdir_long_name_test.c | 197 +++++++++++++++++++++
 18 files changed, 614 insertions(+), 78 deletions(-)
 create mode 100644 Documentation/filesystems/fuse/fuse-extent-map.rst
 create mode 100644
tools/testing/selftests/filesystems/fuse/fuse_readdir_long_name_test.c
