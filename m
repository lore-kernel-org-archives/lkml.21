Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628103;
	b=oBPRvLIdUkxf7dFTX/3ASmc/zEcDRClXDep2I1GO8GYMAY7TSvhNtFVIjC1urALr0G+O
	 640pzv7niqhW8kNh1f9d8xXNuk19F+9GSacfWH99IFv+QBtcLf6TSy9Kc6vPITBehgSjX
	 WvKRq3k6Oo2bwj/sJcM6Py3D0Iz2qUaEGdoyVSVsOl5haSkndPY8ydxXCbMxEo0Q4hozE
	 qTqR9mD3zCjq77D1s+g9TujdsaGKeTPsPmsigU3Ub9e8u8scLJA/gSDCgODACxIw4XwgL
	 OagtWX6ti+uXQa5F3zUrNnErziN8CICkpcMbck1S+2M+WZkILXHi4dC1rBXRCIWS87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628103;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Debian-User;
	bh=G7bN9Uogn7X2rXQ/A3QyM3hqGZQY4zMj/Lc8LM+w+I8=;
	b=2ws5O6EXvBO7HzK8cg7DnDVgAj0K6hVudciDXqPAwrSxkbwuc03x2whuOj5SQ+L5ZYmS
	 sDogkGm+nF9cV/eLDLNwOjM74Euc2aTQwbM2Tlaikwn0NOZ829M9wDmpYCx4svf8VWyFM
	 Q6LJRwJUEHUMyua3jrcVJ921uAsUZt+9Yhx3RGQqyCO5tvMH0LFifBQ7WJDd05KupJYuv
	 EmwoZqWDC3/wNcP9fEyKrGYyUK0M+TIdQkH9wFOOAftKTnLh9i5Jw+zAYB0lU8w80RvF4
	 MMJu9oH8OCDo5LOBioi0C3OewUga6pTzS6OA1DTzVp4yWnF6+amNcOh+ks4reFuUwfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=JvlLVSzf;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4690F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4690F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=JvlLVSzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=G7bN9Uogn7X2rXQ/A3QyM3hqGZQY4zMj/Lc8LM+w+I8=; b=JvlLVSzfFioTTPqmA7TVxIBZho
	sMmVDemIKUK1GhwgwWVaKQ1+ba5JV3PJh0Jy+Y9V+L0/Pu+5OrXtLxxzF0nXRSiVwdyuoPHD48PZb
	ZJFfKdyNrCJ7gkMK44k+y6PIubHQNzbBkx0K0pGbbUZBB63H51RE0R9LK51Jx7oBn40QcMjyBIXNa
	fKFadjZ79CtDGvCJS/un5N5Pe+iPfGpsCiuue2QG7NKGTxYn/l7vslPGVHmLXSeSfkQ9QoDZRm/c+
	SGlcWOrbkEPJISID6ps8y8N+zoL3S55Bt4nmERXVb53ntu3gBajaXqGvr0xxE0rbFnytPqk9SQPCP
	5EDvTzWQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xefBb-000maJ-1C;
	Fri, 18 Dec 2026 21:08:19 +0000
Date: Fri, 18 Dec 2026 13:08:15 -0800
From: Breno Leitao <leitao@debian.org>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, a.hindborg@kernel.org, 
	kernel-team@meta.com
Subject: [GIT PULL] configfs: Updates for 7.5
Message-ID: <ayWgpdesE9v8PXp7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Debian-User: leitao

Linus,

Please consider pulling these configfs updates for 7.5-rc1.

These are silly configfs fixes, two of them for syzbot reports, and two
Rust binding changes that I merged from Andreas Hindborg's signed tag. No new
development or anything scary.

FWIW: the only change outside configfs is Andreas's MAINTAINERS update,
which points the CONFIGFS [RUST] entry at his new configfs tree.

Thanks,
--breno

----------------------------------------------------------------
The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/leitao/linux.git tags/configfs-7.5-rc1

for you to fetch changes up to 186d41de77a76112a1036ee1a11d4206a23da911:

  Merge tag 'rust-configfs-for-v7.5-rc1' of https://git.kernel.org/pub/scm/linux/kernel/git/a.hindborg/configfs into updates-v7.5 (2026-12-18 12:23:40 -0800)

Tag SHA: 33a2ee2b7175515c85d002781ce649000b826c78
HEAD SHA: 186d41de77a76112a1036ee1a11d4206a23da911

----------------------------------------------------------------
configfs: Updates for v7.5

- Fix a use-after-free when symlink(2) into a default group races with
  rmdir of the item that embeds the group. Found by syzbot.
  Abdelmalek Mohamed Said.

- Take the group's own inode lock in configfs_unregister_group(), as
  rmdir and configfs_unregister_subsystem() already do. Without it,
  symlink(2) into a group that is being unregistered can dereference a
  NULL item, or run ->allow_link() on a freed group. The race goes
  back to v4.4, when dynamic groups were added.

- Two fixes for configfs_depend_item_unlocked() from Slawomir Stepien:
  return -ENOENT for a target that is not linked into the tree instead
  of dereferencing its NULL ci_group, and give the configfs root inode
  its own lockdep class, so lockdep stops reporting false circular
  dependencies that syzbot hit through f_tcm.

- Zero the write buffer when it is allocated. A read after a write on
  the same file descriptor reused the page, so ->show() got a page
  holding stale heap data.

- Rust bindings, merged from Andreas Hindborg's signed tag: set the
  module owner of attributes created with configfs_attrs!, so an open
  attribute file pins the module (marked for stable), and point the
  CONFIGFS [RUST] entry in MAINTAINERS at Andreas's new configfs tree.

----------------------------------------------------------------
Andreas Hindborg (1):
      MAINTAINERS: configfs-rust: move configfs-rust tree

Breno Leitao (3):
      configfs: zero the write buffer on allocation
      configfs: lock the group inode in configfs_unregister_group()
      Merge tag 'rust-configfs-for-v7.5-rc1' of https://git.kernel.org/pub/scm/linux/kernel/git/a.hindborg/configfs into updates-v7.5

Drif Abdelmalek Mohamed Said (1):
      configfs: fix slab-UAF Write in config_item_put

Shengqiang Zeng (1):
      rust: configfs: set the module owner of attributes

Slawomir Stepien (2):
      configfs: handle unlinked target in configfs_depend_item_unlocked()
      configfs: give the root inode its own lockdep class

 MAINTAINERS             |  2 +-
 fs/configfs/dir.c       | 11 ++++++++++-
 fs/configfs/file.c      |  2 +-
 fs/configfs/mount.c     |  9 +++++++++
 fs/configfs/symlink.c   | 16 ++++++++++++++++
 rust/kernel/configfs.rs | 11 +++++++----
 6 files changed, 44 insertions(+), 7 deletions(-)
