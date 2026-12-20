Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760263;
	b=OieUldnNUEvGfJpsHG+lAEt/MJ2RthIjsaldt4AL7qvqLJ06sqWRnRKYkJZyBRQz27Rz
	 IFMOhbi65ZCuFJ6LOOlGaAm89SXNNQmIW9tIW485tkw7qu0nOWDtDF4924guD5FAxdZ2N
	 ZhBQleNezJZT8acTiiuBOUN1ZwsieRG+0roh5z0mwxaSbR4ncCn1hQG8B9wLBL3TuseK8
	 APQkW14qPm7l7+1vHBm46whWgNRXNhaBaaAmpVxUcnc0DvowOzMgsyOeAZNeqSDcK2mSt
	 sYrfVW/3oCSVJnFCxx/D4YSI0Lf579WIApM60kE4H6RlgLy1r8pdFKcrbETnxff5g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=2aBGLInAHQZOnqW/weYi/OPZomg302Nno3ZNCCph5NA=;
	b=JwmUgE1Uif0jaVRehpRkqyZFyx/dC8MjkJKuMA+qO4EtuQec0aAI4fWSC4RI5Yb50sUZ
	 oDl3ucQjdPj5d6O5s0aeFmMZ8m8Qd4/5qrS9shP9nkJvEMFE4fiD6E/x4Q6fgi/eY4+Tf
	 5BGzlxoicpvHZ+IjAwsAO6f+Sj04US4sSCET70ZvKu1Vwu/NLqXpHDjpStYmveSWEkOc1
	 dfHeyZEkoEsE9eJSZ8w8hoFUEMJiduz5HtJaSAhZXOVnigZkjout0AlBjaC57aWyqS/AR
	 H2JwS/kEHvRIvUSBV8H9jEoXuL1aNddFyQ6LI+EYfrCPffQyJGjfw6yMfjC/3noRmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkHSvXXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF8C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkHSvXXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1D61F000D9;
	Sun, 20 Dec 2026 09:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760262;
	bh=2aBGLInAHQZOnqW/weYi/OPZomg302Nno3ZNCCph5NA=;
	h=Date:From:To:Cc:Subject;
	b=fkHSvXXwnD42T5B1at6CsLnvkswhT40WO+O5/QdWYPYmH4PmV02Wx0PvtKAqk2qvt
	 4m4P1B/X/En6MkX3abfwHsc5YxcnUjT9pGfobZ8PmyUdzHxRuqHvm+7h0D0GorKuXK
	 lCDINMLHvLySJAcU5okhT0dWOBplC1st5sTiU/65x060/lwwSGfBN2up07xdD2M7F2
	 OrgryBsJZ+COX+uzczlpPtKoHDI7SAozM2FLHbkp5uEj2vbsXGachEnDZHuj7TmYRT
	 QEXeSD8bIgrmuVve++B9TMx5xlrYr4K/v91y+pWJgA5hPVImy6tE0+UOgoSTwMmHXV
	 IwXazVoO5aHRg==
Date: Sun, 20 Dec 2026 10:50:55 +0100
From: Gao Xiang <xiang@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>,
	Wenjie Qi <qiwenjie@xiaomi.com>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Subject: [GIT PULL] erofs updates for 7.5-rc1
Message-ID: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
Mail-Followup-To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>,
	Wenjie Qi <qiwenjie@xiaomi.com>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>,
	Christian Brauner <brauner@kernel.org>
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

Hi Linus,

Could consider these commits for 7.5-rc1?

It includes RWF_DONTCACHE support for compressed inodes, buffered I/O
with drop-behind fallback for compressed O_DIRECT reads, and support
for passing extra device fds via fsconfig().

Also some fixes and cleanups.

All commits have been in -next with a conflict with tags/vfs-7.5-rc1.lookup
mentioned in:
 https://lore.kernel.org/all/20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner

Thanks,
Gao Xiang

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1

for you to fetch changes up to 4df0770d65011cc5d96925561c8db5089f4d5b10:

  erofs: avoid size truncation in erofs_readdir() (2026-12-18 03:00:49 +0100)

----------------------------------------------------------------
Changes since last update:

 - Reduce page cache footprint for one-pass reads with RWF_DONTCACHE

 - Allow O_DIRECT to read compressed inodes via buffered I/O with
   drop-behind

 - Allow passing fds for extra devices via fsconfig()

 - Lift the 16-bvec limit on I/O requests for file-backed mounts
   using a bio_set

 - Random fixes, and cleanups

----------------------------------------------------------------
Chengyu Zhu (1):
      erofs: accept file descriptors for extra devices

Daejun Park (1):
      erofs: allocate file-backed mount requests from a bio_set

Gao Xiang (7):
      erofs: remove dead device tag fallback
      erofs: open extra devices when parsing mount options
      erofs: fall back to RWF_DONTCACHE for compressed O_DIRECT reads
      erofs: update module description and authorship
      docs: erofs: fix text style and formatting
      erofs: validate internal inode types
      erofs: avoid size truncation in erofs_readdir()

Wenjie Qi (1):
      erofs: enable buffered RWF_DONTCACHE reads

 Documentation/filesystems/erofs.rst | 299 ++++++++++++++++++------------------
 fs/erofs/data.c                     |  28 +++-
 fs/erofs/dir.c                      |   2 +-
 fs/erofs/fileio.c                   |  43 ++++--
 fs/erofs/internal.h                 |  10 +-
 fs/erofs/ishare.c                   |   1 +
 fs/erofs/super.c                    | 117 ++++++++------
 fs/erofs/zdata.c                    |  10 +-
 8 files changed, 287 insertions(+), 223 deletions(-)
