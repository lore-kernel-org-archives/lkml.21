Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891576;
	b=lxNJJQnmS4GXrY4eJNWeVjZfNA7cUNNY0WF50Lg9axSPNim+vWDVQG7I9o2dwGRoZBxf
	 yjqEGqQT+doCcvT1MhuyMTjy29T5neDwF3ltFk03kmuFJLdF1uC7szah1iKaX7Uec4mnr
	 /X9nxKLq8qTiRQSJYjFPdvFoEEEwvxNCHe48hAi9xrD+zmjHEdhvyS8igHYux8chVITl9
	 F2GMxaB7EuIzGFTdULKiEw/WIuzFu/G0gpqmgvSD0UHctURJ4U/Toq8BfsMiBOVu9wq/1
	 kvQ1tP4Nr6MgUB1dMDwvLy/jq+0LfriLWdnEOQ5CgqY+DnHmXVaM8Au31/nKCvkPP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=t6U8HohbmidJl9yZbtrML1afvWTZ1d9XVcPcmqEvtzE=;
	b=nbil2Hgo+/U0JqP/tiySBSBW+cGNxUgpExUtnIrU+l58EOy0gPs1Ph5pUYR99D+k+OTj
	 HVtCqnquprXkHReLXgCQzeLGZJsg1DPI/VJWsH6/9HEdljXPkRm1TPc3Uoec6Yu8eS9rd
	 qj4MVvNrQmkin0uYR8NbvA9wBSzUnO1iyiW3pXERN6+wDZe0meSbaD1/ez75vqJ+4atRa
	 cUIiwb6wNsbudXiLKQc5KYCD4ulcQNaSeUeWLpz0Typvn2Ylpd1qed73KO9MjJ80shNjq
	 UEZeatTdAwMTTJxESdbIf/gn4iS6pzbaCBvUyDRsAyeVAMenxQusyVaPForejXCLl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkJugtLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D3D606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkJugtLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E470B1F000D9;
	Mon, 21 Dec 2026 22:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891575;
	bh=t6U8HohbmidJl9yZbtrML1afvWTZ1d9XVcPcmqEvtzE=;
	h=Date:From:To:Cc:Subject;
	b=kkJugtLJCQY8vQgdieB5HMq0k2lCCyo/oIxqT9bl6rEuSJzXolHTfjfTHf9k+1uLe
	 C+NbaEvgLADrsgUkrEohWYBj2w6jeWLavNaetllY8WYUYCOzxi0cOZZvruuO/GEfP1
	 fMcSop40JXytQwQJEnvTEm0ivJEgLu/tTmtNaqBHuNQhBLSZLJ3n6MByY4zTZcd46a
	 AgwraQZFAiJpan0MxmcCKW/dY5uw+yrTl9nkB3t+pC3tP0Y077rXOrwlNZQqvc2J49
	 Lo5Ju5jNTg1LAqEkfjRnW+wvr0sZlZRbaqI7Aro3/J3rZYWS9ofc70gc43uPPlOqh9
	 t0C63Jpjr+2CQ==
Date: Mon, 21 Dec 2026 14:19:35 -0800
From: Kees Cook <kees@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>
Subject: [GIT PULL] execve updates for v7.5-rc1
Message-ID: <202612211419.8F56FB1EA@keescook>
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

Hi Linus,

Please pull these couple execve updates for v7.5-rc1.

Thanks!

-Kees

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/execve-v7.5-rc1

for you to fetch changes up to ea226bded98f0b064a78716eedece2fcb64829bb:

  binfmt_elf: don't leave the alignment probe mapped (2026-12-16 20:04:26 -0800)

----------------------------------------------------------------
execve updates for v7.5-rc1

- binfmt_elf: Handle hard-to-reach failures gracefully (Josef Bacik)

----------------------------------------------------------------
Josef Bacik (2):
      binfmt_elf: fail the exec if the image can't be trimmed
      binfmt_elf: don't leave the alignment probe mapped

 fs/binfmt_elf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

-- 
Kees Cook
