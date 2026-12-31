Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693216;
	b=qhmJint4G+8E2tHMkRYxTy+4oy2vceI6MB2HNe2H2VZPznjH9v/SvHDRpdyr3zRKB8Xg
	 g8uRMQf1To6l2xaNitg0jfHkDL8Co3tbAezRo0APGh3kdN8d7Br6mq+3HM8lAiZteVtO7
	 ZZRQXNTHhLVcBvUT/2GPqul99g4BrNjZQl67p8fMd0xJzRZWru2OJ+hRO3S5qGFvyKASw
	 sqXEXvQhbVpJXIT9nK83zgHftrwntWHJwq2DiH+avwjqHbsqVl8DNZhxQg68gIGltWPyJ
	 X2IwSXUFphSQtmlFzfiN8/9zXNe110IytIOhwKzRKuzafYmF2y+Xcr8OiBER9hw0J2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693216;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qx+wVRMl67PlbPe/3TUB7KuHilNqAP2oucmsHqo1aT0=;
	b=oBYeFkgd3MBnzDKfJEuBlC9+Gd/buldGAMMpDbr3l4SJ3yWEPKBmk2NKneoeWKzHg1wF
	 5cprySPecBugjNrCO7CFMaF5VMJacKZzZlcoQcVzhjBkd8F1q4vQjMl6Ez6abat0+45tL
	 dT2W9K+cnmDUdS+7VcTvYBXN8gEq/zC9/JYizKX8fHlt/yQGmXNON8tPE8JWCvAGFXEG1
	 ozF72t3AArlZqzTvX5ACQCkfshQ4QbhVBohds5lnWTqrgrgROlijyh4HJTSlqFxYnyUXc
	 h2RKb+kWIPHWfGa+hFwMG9OmWJZiEjdP5dWTXsBDwyzt3j/dBxvxA20YSfbhO12Pbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6WFr35j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1107606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6WFr35j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F5A1F000E4
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693215;
	bh=qx+wVRMl67PlbPe/3TUB7KuHilNqAP2oucmsHqo1aT0=;
	h=From:Date:Subject:To:Cc;
	b=h6WFr35jk4tOr7CCzLt24HZRFpnuL4xct4A6frZ2n0eZS/7/jaW8XIDI/nxtRzI0w
	 e2Kt0wiiqUkVSGjNMksFjmyRupqlng6ipUrr2EjR8A7WM3vt987GMvHnhWKGSCofmV
	 j8i1NQYjcSLeLS15oXhyrBPK/sRfg/WHI7+ITZ2cfPwg6QXvI0ail0Pu5e3iVW1Xsb
	 sN4WS9XsDVHFkduK5zw6x7gxlNHX6xhjYOfSwbZavoBbAeLeo0PHwIpzlxSl78sZFD
	 a+a2PxeDbWiYq2mqaqhC9H/3oVkqLWGfFyr0ZKlsD6QdwI+AcNwl/oOFVHl13Umyrl
	 MQbWhIOsvMwLw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c599178442fso1135056266b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:00:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5Gq7XEBk/EIfd00FmWH5tUyXQpKPA1z64qSzrIJm5Jf5iZ9z8NT7DCzRybmtm8MqvkfpgbAuuPR7VChU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+DyNsyd2kZQXSaGsdLqTwxEKCZkwJrOy3gU+DgTMi23jJ58Cg
	GdaWtf6qrBrI5kTs9ZmM0cxljnI/stQb6kbr+PM0LfHrfdmb5cnq2/2NBbE6OHmQwpaP7xMmmQR
	Zn1CCnia50i03bTLBrYXcaCHfslxkcC8=
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id
 a640c23a62f3a-c59ea5ff396mr1602814366b.1.1798693214242; Wed, 30 Dec 2026
 21:00:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 14:00:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
X-Gm-Features: Aa3M54rp0Rsf9Q-9OHhR6fSZW2f20_Apj6oYce-7JtBm3pqg9k_urlwhiyfkZxc
Message-ID: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
Subject: [GIT PULL] exfat update for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, "Yuezhang.Mo" <Yuezhang.Mo@sony.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, exfat@lists.linux.dev, 
	Chi Zhiling <chizhiling@163.com>, Chi Zhiling <chizhiling@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is exfat update pull request for v7.5-rc1. I add a description of
this pull request below. Please pull exfat with following ones.

Thanks!

The following changes since commit c912c0c963de8cfd561de2f7711a06eb3a623f6c:

  Merge tag 'for-linus' of
git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma (2026-12-21
17:16:03 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/exfat.git
tags/exfat-for-7.5-rc1

for you to fetch changes up to 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb:

  exfat: skip same-block stream lookups in exfat_readdir() (2026-12-27
08:42:52 +0900)

----------------------------------------------------------------
- Advance the valid data length (VDL) before unlocking initialized
  folios so racing reads cannot cache zeros over newly written data.
  Zero invalid block tails on buffered reads and fall back to buffered
  I/O when direct reads cross an unaligned VDL.

- Serialize file expansion and extending direct writes with mmap
  write faults so gap zeroing cannot overwrite data in flight.
  Update i_size and VDL after direct I/O completes. Allow concurrent
  asynchronous overwrites within the VDL.

- Fix writeback races with truncate and file expansion. Read i_size
  once per mapping and hold s_lock while updating the cluster chain.
  Map the allocated part of ranges that cross the end of the chain
  and report the remaining blocks as holes.

- Let iomap drain dirty folios without issuing I/O after forced
  shutdown so writers do not hang in balance_dirty_pages().

- Enable RWF_DONTCACHE for buffered reads and writes to reduce
  page cache usage during streaming I/O.

- Validate the upcase table length and bounds. Check the cluster
  count against the exFAT limit before adding reserved clusters.

- Skip Vendor Extension entries when freeing clusters to prevent
  malformed entries from freeing unrelated clusters. Free the newly
  allocated cluster if zeroing fails during directory expansion.

- Keep creation times unchanged on rename and fix the parent link
  count when replacing sibling directories.

- Use the full 64-bit directory entry position for inode hashing
  to reduce collisions on volumes with small clusters. Skip redundant
  stream entry lookups in exfat_readdir() when the file and stream
  entries share the same block.

- Avoid truncating the FITRIM minimum length to 32 bits. Prevent
  volume label changes through read-only mounts, including read-only
  bind mounts.

----------------------------------------------------------------
Andrew Stellman (1):
      exfat: reject cluster counts above the exFAT maximum

Chi Zhiling (4):
      exfat: drain dirty pages after forced shutdown
      exfat: increase VDL before unlocking initialized folios
      exfat: zero invalid VDL tails in buffered and direct reads
      exfat: hash the full i_pos in the inode hash

Hengyu Liang (1):
      exfat: do not change the volume label of a read-only mount

Hungyu Lin (3):
      exfat: preserve creation times during rename
      exfat: fix parent link count when replacing a sibling directory
      exfat: preserve the 64-bit FITRIM minimum length

Namjae Jeon (3):
      exfat: validate upcase table bounds and length
      exfat: serialize file expansion with mmap write faults
      exfat: coordinate direct writes with mmap faults

Qijun Xie (1):
      exfat: skip same-block stream lookups in exfat_readdir()

Shawn Shao (1):
      exfat: skip vendor extensions when freeing clusters

Wenjie Qi (1):
      exfat: enable buffered RWF_DONTCACHE

Wesley Atwell (1):
      exfat: free directory cluster when zeroing fails

Youling Tang (3):
      exfat: fix iomap mapping when writeback races with truncate
      exfat: don't map EXFAT_EOF_CLUSTER as a physical cluster
      exfat: hold s_lock for cluster-chain updates in __exfat_cont_expand()

 fs/exfat/dir.c      |  14 +-
 fs/exfat/exfat_fs.h |   2 +-
 fs/exfat/fatent.c   |   6 +-
 fs/exfat/file.c     | 457 +++++++++++++++++++++++++++++++++++++++-------------
 fs/exfat/inode.c    |  42 +++--
 fs/exfat/iomap.c    | 395 ++++++++++++++++++++++++++++++---------------
 fs/exfat/iomap.h    |  10 +-
 fs/exfat/namei.c    |   9 +-
 fs/exfat/nls.c      |  38 ++---
 fs/exfat/super.c    |   9 +-
 10 files changed, 687 insertions(+), 295 deletions(-)
