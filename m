Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631875;
	b=w4O3YGXh97bCcYlPJAIdQhCoGcRL2ZzHPK5LbxP6DOKCi7h1RHaiI+4sFwqSkhbOsq5B
	 bVfIQUa+nMQXybucIXZBJn9n3mxUiYwyjvmd9k6YvWTSfJmWwao+EHx6pH3GQJExLPSRN
	 F4AyKnHEI8C0zgBpqrj+lPpsZGP8HT66z4iEeGUhuBUYdX47s5M90MWJ6BFvjXh/E3ocD
	 VMGCVGUDubDjHS/fvUX64VlLIE4vm1OMaVmNTyyBi14GAjn0uzCHhnGLVyiGcrEFwBtAZ
	 WIEJA3+eaxr+DjsxORsM1Qo5UKXqLrNuS/BkNIhuX6Y1ZBFrkVd+WFdlumeAszhGf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8zRfy6FB8MULiB9ZxfI5ebg8abJASnxJ348T2jpQ6y4=;
	b=16JCxY+a7T+LJgsBWkYQ9WtrBqG7bFQka/koY0Nsc4TV0Q3+7R4Pc4dkkU+fkRSX3Vyq
	 TWMWZjwLKXybcL0tzfEa2X4BCNkqDJBimJPWTlpmkO922zVYSe21dtvYrDrt1t+nD0alN
	 LLvOSbtReSftr9km9MmV6G5szv7wE4gxmYXlx9PyM/q7iD3DBJZGjah8tBZT201bu8HSb
	 +vT7Il6HFhMIjnm7QHtOeW+e/gb8dzqBwLv3a41FQ64pbspfQh4IfysVq9lwZYEfryMuw
	 6NJ5ECp+VaFdejX/fLZ7v88GLYT0ZsxcsLD06eLgi9iAeKmnVJjA/VAxa4Gw3SiVs8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0lJGyTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1980606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0lJGyTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6FC1F000D9;
	Fri, 18 Dec 2026 22:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631874;
	bh=8zRfy6FB8MULiB9ZxfI5ebg8abJASnxJ348T2jpQ6y4=;
	h=From:To:Cc:Subject:Date;
	b=Z0lJGyTvv9vR4OZYM5dNGl/Owhs3EJKfLf3BQi6hWhQhu+tmGzLtCTE3wwQ2ZSLFf
	 ZcNc6v69tQICFEMbCLjVeJ35/X9ahuMi0B0uRLrEt64nEzBc+O8vZMMWR1Tg20JeRo
	 hbnlyxZanY+u027XgI8ck1gMBKeu6Mrgnz2kSz0ZJLOC+bso3lU3UHpsww/TX/8sBG
	 TAzmCMd7UrCH7NhDWE/EkbluzUFruoANcAUJu1RkdE9/7HljDcc4C1gWpZOMbCVa36
	 3lbZl8WOfw7v2O4DRnuxD7nQ6J8wgu9W5pTi+Cd7uNkXcus00sL+W/viMc0oI37/p9
	 nYaDBhlkUcyIg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>
Subject: [GIT PULL] Core MM fix for 7.4-rc8
Date: Fri, 18 Dec 2026 23:10:58 +0100
Message-ID: <20261218221100.11943-1-david@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Hi Linus,

please pull this core-MM fix for 7.4-rc8.

As discussed off-list, this fix was staged for 7.5 for longer, but then I
learned last-minute from Chris Mason that it fixes something more urgent.

I adjusted the patch description accordingly. My MM PR on Sunday will
carry the same fix with the old description. I hope that's ok, I don't want
to rip it out there and cause a lot of commit ID changes.

(placing the tag on mm/linux.git instead of mm/core.git because that's
 where most MM PRs to you will come from at this point)

Cheers,

David

----------------------------------------------------------------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8

for you to fetch changes up to 09462829c7cb71d458fe3214fbf169e15c031adf:

  mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load (2026-12-18 18:07:04 +0100)

----------------------------------------------------------------
Core memory management fix for 7.4-rc8

Fix a nasty race that could map an already-freed huge zero folio into
user space.

----------------------------------------------------------------
Zhenwen Liang (1):
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load

 include/linux/mm.h | 5 +++++
 mm/huge_memory.c   | 6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)
