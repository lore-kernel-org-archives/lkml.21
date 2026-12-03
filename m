Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325772;
	b=E0CMhLXDVldQYZduCt8ffxe2MGd4+W2yB48cwQOP1m1X/RrpgfsFO+y2FgPFAxEEoCq6
	 mhyq4xhfuzyT+afo1lH0Rg4P3SWBJ/le+jd14hSUfF1sTebUZ+Z+eTAU6ufpWW07ST8ri
	 ghS2z0lafMM25AjFc+eLmlVLy61xkOBL8aMZkRWWksbS6Byk7Lf7P84eToWhvLe5gyPeZ
	 xOPzRjacGEjIgph9yhHZab/VkwTyMPdP4vj8OWlNbSyva0rYJ8hOm5Ox+DrF12zhOyUfg
	 tTkuIWUJh35Jr2lAzl9nroxQ+azPjvLRunrEgkz1t+2nvmIuFZkLTyJueti63zCH/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=UyO89WKC1Qd7pc0brh8+qzLbcSHiQHj1wy0L4TM3CEw=;
	b=cX7s+V4KRfxt11JB0isIq5q0zhzBo0kYkDHHBgAvu38lfSzjO9dhscJKe7pTO77DUADL
	 OhUtXO1KL0bHKWzbZHyLJdm+aBA813B+xtooRHmT95Ggna6raASwJbFp8yODpoz7HsTtE
	 X8seepYdDSy5jR3MpOzZMt1+m2Nuwl4m0H9KOrN4t9Jc3nn4MxSZAQ2qRAW0Mosf9M1ou
	 kXUiP6sCcpuc97PQQZU7hczSHbWbCOVk+vo3uXecJrMCI8Ef4/cumKbIF2veT9aDbw/6U
	 gmDuN4ejnnVUv+w8x5wOGj9Pbx8jMRG1rNMT5vu+1IfB6/wNvSpFGU3AQ7vVeBRhguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yjE36+cu;
	arc=none smtp.remote-ip=83.166.143.170
Received: from smtp-8faa.mail.infomaniak.ch (smtp-8faa.mail.infomaniak.ch [83.166.143.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05972606A690
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05972606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yjE36+cu
Received: from smtp-3-0001.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246c])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgPf62D5bz9SQ;
	Thu,  3 Dec 2026 20:22:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796325758;
	bh=UyO89WKC1Qd7pc0brh8+qzLbcSHiQHj1wy0L4TM3CEw=;
	h=From:To:Cc:Subject:Date:From;
	b=yjE36+cuI6W8u9UOSusY7TqArvqPQQ5coOe2yjoAK+EC3rxxuEEVZsGEMBeTeUFHX
	 ciG/IfG3TWfn4I45EsMbj+Hn65RH5Du9PWV5ADfz62BMwBIWzD20h/+omOJKIxs7R4
	 3gPgMdv9I9x70/Wl2vB9rlQnBrUhc20QVfAJsknY=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jgPf52PL9z658;
	Thu,  3 Dec 2026 20:22:37 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [GIT PULL] Landlock fixes for v7.4-rc6
Date: Thu,  3 Dec 2026 20:22:23 +0100
Message-ID: <20261203192223.1259240-1-mic@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Hi,

This fixes a Landlock issue where TSYNC could hold exec_update_lock
indefinitely while waiting for sibling threads.  A per-process flag now
serializes TSYNC calls instead.

Please pull these changes for v7.4-rc6 .  This commit merges cleanly
with your master branch.  Kernel changes have been tested in the latest
linux-next releases.

Test coverage for security/landlock is 91.9% of 2911 lines according to
LLVM 23, and it was 91.8% of 2894 lines before this PR.

Regards,
 Mickaël

--
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git tags/landlock-7.4-rc6

for you to fetch changes up to e39d4badb631f2b1fe6dafd4e988cd2da81a6b9b:

  landlock: Do not hold exec_update_lock across the TSYNC wait (2026-11-30 15:39:10 +0100)

----------------------------------------------------------------
Landlock fixes for v7.4-rc6

----------------------------------------------------------------
Mickaël Salaün (1):
      landlock: Do not hold exec_update_lock across the TSYNC wait

 include/linux/sched/signal.h |   1 +
 security/landlock/tsync.c    | 140 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 128 insertions(+), 13 deletions(-)
