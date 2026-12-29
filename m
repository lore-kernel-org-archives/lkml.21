Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555599;
	b=BJWj7k34tHm6VgNCK6DYi98WYMm7M2I4sKNK6GonbKzkZ+l8lcGLdx4zW/yhPqJLaBtT
	 uiCvToKyA3Dv32FDpvOM5LaI9cQk8UJvsFxgmTfDU3aJg2Nwmpfs3EFhFeGMckGlQwW6w
	 RYV0G3F7wwjjyzjEDwFkHIpEanJdiRXYgxJHnX9LO8NRQaLKrj8NOxaJe12+yukKCzqCb
	 Q0z9xJBa434C/zplP1uKXDCf3m+pt8fPdm0zUcDqgTGRmuHZqxDHwNixnaGfuDOba5g4C
	 rzNfYFChPjnfA3+xnWvqcYdTIFBmSGx+S8f8qwQ9GTjMZolWVCCY/lRBjnkgz0/zcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555599;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=EQNGirgKwzUbsd4OOQA2xF2PaKmSkgfnH3uye1Kgn3s=;
	b=ObWGWk1dFdztQj0uEIif9xC29gEIp1ZwEGd8R3yBVmSNWa8LiuYFXo4jwHcPveM71MWw
	 aqojlK6pGUeDaM7iwb3T/wFpwV/gkhP4cOFQs7o8Ik5ENfGt3w7qHbIIFt21xTfB9A1iw
	 HiHIlwYch+9Yo1Rc2gHAA/Ox/kPJ+3sAACBjvDemnLEbef5CAXOWnkNp0+okO0hW3vWY7
	 eFz2Oja18WMaIavLi4EpkZiuQ4P8sQYHcrB8YMWbEFbfG9hZvkO/d1EU7/aw6RpGkC/08
	 mO46FLHEGXX0HIRUTZOj2elgUu/7h5PPTi1fZT8PXlFTeYEOXEI9ZN6EZHScEd3eGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuGlg5Ki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EFD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuGlg5Ki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE1D1F000D9;
	Tue, 29 Dec 2026 14:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555598;
	bh=EQNGirgKwzUbsd4OOQA2xF2PaKmSkgfnH3uye1Kgn3s=;
	h=Date:From:To:Cc:Subject;
	b=HuGlg5Ki3z9fgZzDO5NxURjRuE2KbHILbFwEVZFA+lvwxrSEdTtcLa7tNn86zFLTZ
	 yIkVuI9sAqd8wCXwMfb4GYlKBlpN8fDkuWUxWDHI3JACX1GyyFgl240HTcnn6T4r4z
	 qQhS53Kzlbgi5jofcpBxzrZ/J69FHI8c29SpFv6wyWXs/z2rIsPbFQbE8YWuQCyySR
	 q1Zf+rJKPdlqMysKq8fCp54PzTFRlEV+DIP31PB+PnEqiEIzM2Y2TqDUht6rcwU6xB
	 tJn2K+t5/A89d83/nsGjklyNIsh0K4n3wnDTO8mIUJf91kz4XIUYdXfARyIk9NFx9i
	 rzUvvZV4wU75Q==
Date: Tue, 29 Dec 2026 14:46:32 +0000
From: Daniel Thompson <danielt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jason Wessel <jason.wessel@windriver.com>, linux-kernel@vger.kernel.org,
	Douglas Anderson <dianders@chromium.org>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Xionggui Chen <chenxionggui@lanxincomputing.com>,
	Chris Mason <mason@kernel.org>, Alex Kazinsky <a.kazinsky@ideco.ru>
Subject: [GIT PULL] kgdb changes for v7.5
Message-ID: <azPHyATwZZ0eSnvX@aspen.lan>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/danielt/linux.git/ tags/kgdb-7.5-rc1

for you to fetch changes up to 2a76ad66546fd370d22792de7958064bc92b5991:

  kgdb: Warn against sharing the console UART with nokgdbroundup (2026-12-28 14:09:57 +0000)

----------------------------------------------------------------
kgdb patches for 7.5

Another small but useful set of kgdb improvements this cycle.

- Fix an overflow during CPU enumeration with high core counts
  (109+) by introducing paged replies (Christian Aurich Zanettini
  Martins)
- Add sanity checks when choosing the number of BYTESPERWORD to be
  included in memory dump (Alex Kazinsky)
- Improve protocol conformance by permitting zero-length packets
  which gdb uses to probe feature support. This work also includes
  work to suppress calling of cache maintenance functions for
  zero-length blocks of memory (Fang Xieyan)
- Fix a use-after-free when a task is in the late stages of cleanup
  and no longer has a parent (Chris Mason)
- Improve the comments that better describe the known limitations
  of a debug-the-debugger option called nokgdbroundup (Xionggui
  Chen)

Signed-off-by: Daniel Thompson (RISCstar) <danielt@kernel.org>

----------------------------------------------------------------
Alex Kazinsky (1):
      kdb: Reject non-positive BYTESPERWORD before division

Chris Mason (1):
      kdb: don't read the parent of a reaped task

Christian Aurich Zanettini Martins (1):
      kgdb: Fix buffer overflow in the qfThreadInfo packet handler

Fang Xieyan (2):
      kgdb: Skip cache maintenance for a zero-length memory write
      kgdb: Fix rejection of zero-length 'M' and 'X' packets

Xionggui Chen (1):
      kgdb: Warn against sharing the console UART with nokgdbroundup

 kernel/debug/debug_core.c   |  6 ++++--
 kernel/debug/gdbstub.c      | 49 ++++++++++++++++++++++++---------------------
 kernel/debug/kdb/kdb_main.c |  6 +++++-
 3 files changed, 35 insertions(+), 26 deletions(-)
