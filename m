Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674792;
	b=L35ogI0KB8UdybNYQJGbfLXasW6ep5VeftRHaIniWHIIyn5IGKseacgpwLz8Ein1ZL09
	 FRXOKUW4yCFGzI7mUp2CgAZ3R3I+YoI2H0oGNdcNa2xeZvxCrD1Dx5soR9k8ChKh4kqhg
	 9UuInjKTG3ahF/r4OUnlmAv29lNYfk/DhZisMEBEx0lXoSjoSwdqUbqp5N2JaQw859Nd1
	 ySFBVVv5Ok3PPfEVWfCNGx17ll1f2APv1Wgrmprrm/BvPNrXgIXoWfaZSIH3K6J3OWIHF
	 pt8zO66h2m3SKLNg6LHrX8eLMOo86orWfIJdiyshu5n/0+ca5PoqVvQB6IB9VyaKNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=JuifjkD5xUNOPhXQI49CcnFBXn0DXiEEfgtuihn7ODY=;
	b=SSXeXuiDiQyxPzU2NGqwpg7ggoxErT1WeeaTGxNfq8w+CqTgKKEiOCp2uqT7UVLp11YU
	 If3SaC2MUDwGFVXWuZ++3kjyqQCoMF1YKHvxif9mF0j/GWT3jKdV62pg/rLeyBwKaGdsD
	 VomU//6li/e+tm5U8Iv/xlWv6ORl4wqhDdYJB3ejKW5YYMpzzAr7ghD/7gmJyM1tzIXKS
	 hGnfEtHgdKf85qBl7nkdCnvJZSkChdkdV+yboPis9M+nmZ6sfdfel1FsF80MZQPOnrONo
	 /31Fs+6daeVyP7kPiNkoSindiGV8YbfXU95aV04tdAbNuy8j7HxsSrcNnwXhf2mTBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeu2m2KV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849D4606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeu2m2KV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FF6A1F000D9;
	Sat, 19 Dec 2026 10:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674792;
	bh=JuifjkD5xUNOPhXQI49CcnFBXn0DXiEEfgtuihn7ODY=;
	h=Date:From:To:Cc:Subject;
	b=aeu2m2KVc2m8rhUh5Lyyniu6TvpIRvbhsBEILljnpZNzqjY5Se9krSFp8Kj88aZ5L
	 tPBR8R6vLToRVLnZU1GWPLsVFrjC90PS6teOx3sXBXgIzsfJwpmF3u8QAbqYBcZJyR
	 fQkMiQU7FFRRVIMTvipfMUSdl9HfEcTcF/XtLAfUap5uJswNWjWVqSXjO0tx9c/GCa
	 wv+4hMBMmfJ0Y66dAa2kJLj1I7YIV9+FccGYtyPiVFDPw7dQVtT6WdUnRi3nZb9PYl
	 gmA1VFMYsegk+ka7zMK7GQ68fbJ1ldaBlJNSwqFKUPczW3WWgtAgUm9bb1+1JolBWb
	 xZ6G++/YafXeA==
Date: Sat, 19 Dec 2026 11:06:27 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <a.p.zijlstra@chello.nl>,
	Josh Poimboeuf <jpoimboe@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Joe Lawrence <joe.lawrence@redhat.com>
Subject: [GIT PULL] objtool updates for v7.5
Message-ID: <ayZXIwNiDYT4VKyw@gmail.com>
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

Linus,

Please pull the latest objtool/core Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git objtool-core-2026-12-19

for you to fetch changes up to b99a5337da3c847db216476d645b69acd714c3ba:

Objtool updates:

Fix various UBSan-discovered bugs, by Leizhen Zhang:

 - Fix misaligned load of the alternative feature word
 - Move the LoongArch cfi->regs access after the NULL check
 - Move the cfi->regs access after the NULL check

KLP updates:

 - Allow klp-build passing options to make via '--'
   (Dylan Hatch)

 - Build test fixtures with ftrace (Puranjay Mohan)

 - Reject changed functions without an ftrace call site (Puranjay Mohan)

 - Add test for changed functions without an ftrace call site
   (Puranjay Mohan)

 - Use kzalloc_objs() for object and function arrays in klp-build
   (Hungyu Lin)

 - Fix klp-build memory leak in livepatch module init error path
   (Yafang Shao)

Misc fixes/cleanups:

 - Remove redundant hash_init() of the instruction hash (Armaan Sandhu)

 - Fix signal handler stack size calculation (Alexander Moch)

 Thanks,

	Ingo

------------------>
Alexander Moch (1):
      objtool: Fix signal handler stack size calculation

Armaan Sandhu (1):
      objtool: Remove redundant hash_init() of the instruction hash

Dylan Hatch (1):
      klp-build: Allow passing options to make via '--'

Hungyu Lin (1):
      klp-build: Use kzalloc_objs() for object and function arrays

Leizhen Zhang (3):
      objtool/x86: Move the cfi->regs access after the NULL check
      objtool/LoongArch: Move the cfi->regs access after the NULL check
      objtool: Fix misaligned load of the alternative feature word

Puranjay Mohan (3):
      objtool/klp: Build test fixtures with ftrace
      objtool/klp: Reject changed functions without an ftrace call site
      objtool/klp: Add test for changed functions without an ftrace call site

Yafang Shao (1):
      klp-build: Fix memory leak in livepatch module init error path


 scripts/livepatch/init.c                           | 13 ++--
 scripts/livepatch/klp-build                        | 29 ++++++---
 tools/objtool/Documentation/klp-write-tests.txt    |  9 ++-
 tools/objtool/arch/loongarch/orc.c                 |  6 +-
 tools/objtool/arch/x86/orc.c                       |  4 +-
 tools/objtool/include/objtool/elf.h                |  1 +
 tools/objtool/klp-diff.c                           | 44 +++++++++++++
 tools/objtool/objtool.c                            |  1 -
 tools/objtool/signal.c                             | 12 +++-
 tools/objtool/special.c                            |  4 +-
 .../tests/generic/test-thinlto-ambiguity.sh        |  3 +-
 tools/objtool/tests/generic/test-thinlto-local.sh  |  5 +-
 tools/objtool/tests/lib.sh                         | 42 +++++++++++-
 tools/objtool/tests/x86/fixtures/notrace_target.c  | 71 +++++++++++++++++++++
 tools/objtool/tests/x86/test-checksum-alt.sh       |  4 --
 tools/objtool/tests/x86/test-notrace-target.sh     | 74 ++++++++++++++++++++++
 tools/objtool/tests/x86/test-special-sections.sh   | 12 +++-
 17 files changed, 299 insertions(+), 35 deletions(-)
 create mode 100644 tools/objtool/tests/x86/fixtures/notrace_target.c
 create mode 100755 tools/objtool/tests/x86/test-notrace-target.sh
