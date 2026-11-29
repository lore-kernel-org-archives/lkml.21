Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932341;
	b=Q5MQV7syqcUSdpxv4Nmw2gKuFwZJFIBxKcijnAYW9iV2Ra3TbWmoK6fc9tKZ1jvnQ1ex
	 gszTNfCXHsCffg4U9jxe8TF+d0vjhlRXPdkI2yjymJYBzQ+/dWt9a7p1nd2m64FYfvXko
	 7qDUER5IavXgzm8eKuPJljm/ua7Hwypg3q1UPao4ISuLHoOqcMfQ0nm+rVrM0QN12YDpI
	 AMs2yNdIk4kGHO5dRpz8mIAhKaCrB84tdFTaHLExeJKyf9LFxLQfYJtJkLMx4OlUZY3Vy
	 LcieqOpykFbu3TgflGFiSTpVG9Ch+Q72xDwf1XQSj3s2X8V7msyYMRwZC+lRobWaSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932341;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uKNYLR4/m6I0Di2eHac47ZE6nOAZd5E9xa5iAraRc9I=;
	b=Nm9RnHG73/qu5jBYKs3Q+9OVltqC+9FoymogcXMyJDUoZu8DLxsuVOQQ8JwakORnKeKC
	 8CXDGLd83J08jftJ8Fnl0CxzLKRxWyecTSprRjEhB8BSVURvz1IMhH5Z9YNyJsiNOxXGN
	 AqO9hRvOcXnVYvpKCWeFbaf/YuWgonrqG3KmzoYe833UFj6Nn/sKcecJHVXEVaAvFSsCh
	 i+Fh+rM9+6bu32ajXZM/twR4AjnoiOuiaOj5d5d0onDLpJtljw8vBwl6rf35avR8iex3Y
	 5MmDFCVryGj0gcrDENDPSkuUXFdqDZbEiDV2yDVdSiB3a0a4KyGUnu6smKl71uzcdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8v1dVHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41543606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8v1dVHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33741F00898
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795932341;
	bh=uKNYLR4/m6I0Di2eHac47ZE6nOAZd5E9xa5iAraRc9I=;
	h=From:Date:Subject:To:Cc;
	b=V8v1dVHm0ZcKnwQj78C5Sd56zPTMuQNEXPwcMTt+GW0ZK35VjB7rxWvNI2VA+i5F4
	 2AvTu2gnvJlMPfc51XqbFr6asG6xgTCNEN0s7sEOBDggnMgcVxxbCiA58d0lCfXUb0
	 FssnizY2PKP4eOSbbQmDw9iUxPcLl1naMgivnY6icbLftknutM4ejNniBetW69PBz/
	 12Qn55TBjoYxVlmybcKcElcH7tfzqKX/KEzLAmf28acwTHePwnEo/ouDmBWtxrfLKf
	 h6srgeJvOjrou5gGW71bv7oHWBqYr8joE5dM09FzGIvJMrkUdqALg6mFIG5oqG2jsV
	 UdKe4i6X3Prjg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51373ae637so557995066b.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:05:40 -0800 (PST)
X-Gm-Message-State: APuU4Z83Zf1bo2uqWLOLVOXx6YKq++4MOfdZ1xlIBdqcEemhWGaR3zxo
	xEAveUrhh+bIh5doR8U0Jm9l6K4bzpjeJrH6FErbENYVggKsGcaDV2HqaOadWOMB8itAY0SHhzL
	5WCLguc8UwAiyUOKQ+ahs/zXzlHhPdC0=
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id
 a640c23a62f3a-c513a88a462mr1889647066b.22.1795932339640; Sat, 28 Nov 2026
 22:05:39 -0800 (PST)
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
Date: Sun, 29 Nov 2026 15:05:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
X-Gm-Features: Aa3M54q5LneJVpYPprCibEBBK3FCJ4DSYbwx3pBfik-ouv-RntZ4SWJAnvpQMqI
Message-ID: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
Subject: [GIT PULL] ksmbd server fixes for 7.4-rc5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is ksmbd server fixes pull request for v7.4-rc5. I add a description of
this pull request below. Please pull ksmbd with following ones.

Thanks!

The following changes since commit 23c62304dde29abe92013d85910d03a77dada35d:

  Merge tag 'for-linus-7.4a-rc3-tag' of
git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip (2026-11-14
10:59:13 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git
tags/ksmbd-for-7.4-rc5

for you to fetch changes up to f2f961e0983c8f339f842e1a8c351e6963793868:

  ksmbd: fix negative timestamps being saved to disk (2026-11-15 10:08:13 +0900)

----------------------------------------------------------------
- Validate SMB2 LOCK requests before checking the unlock-only rule for
  expired Kerberos sessions. This prevents an out-of-bounds read while
  allowing clients to release existing byte-range locks.

- Align and sign the final response when an SMB2 compound ends early so
  clients can verify the compound response.

- Process the SMB2 CREATE allocation-size context only on writable
  shares, preventing disk space reservations through read-only shares.

- Normalize timestamps before the Unix epoch during NT-to-Unix
  conversion so the nanosecond field is valid when written to disk.

- Recognize the -1 and -2 timestamp sentinels in FileBasicInformation
  to prevent corruption of inode and DOS xattr timestamps.

- Use filesystem birth time as the default creation time in directory
  entries, with inode change time as the fallback.

----------------------------------------------------------------
Ian Bridges (2):
      ksmbd: fix out-of-bounds read in expired-session LOCK check
      ksmbd: ignore the allocation size create context on a read-only share

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

koraynilay (3):
      ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
      ksmbd: fix timestamp corruption on special values
      ksmbd: fix negative timestamps being saved to disk

 fs/smb/server/misc.c    |  3 +-
 fs/smb/server/smb2pdu.c | 94 ++++++++++++++++++++++++-------------------------
 fs/smb/server/vfs.c     |  5 ++-
 3 files changed, 52 insertions(+), 50 deletions(-)
