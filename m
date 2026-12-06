Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579284;
	b=SdZDXTWj1YU9dvwct/VvKRUzbrCxwO5M9QxnzpmC4F0UMrlqI+ONGZtLbM+psLPC1KeQ
	 cTzRTmMK9jTtAtSvJ8b/qvzGFuJ9+G75qekWS/DvGIYvdgYl0iJmLLTzOfu1uPGld6u2m
	 q1hdD3pJYDtSPL4V1oEoLcrDMl1aQMfn4pfigog+h446ig58d0SzJQadXHhtuIm3yUzuj
	 MX4SNWd+F+1L0sJ8Wg/BTFSyKryDlBdhit9eB9GY1JeqS0iHpATGKfSYKyPmH6xpA83uo
	 giMZmfhzVaqy4gLVeUIvvLY69YMSGz6lTK3kM64tQ765t9tkQ4+Elzscn8WXhWsF/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Kew6VLuP0TSIcTIxomKqW6ws3TTrl32SA7U4XIasJNM=;
	b=zHPOCdC74bAiu0l4f/qFflZlV4rMhR5LP2clVJwXx7kZCLCynZLzXhvBGg9nsxh7P2QG
	 O4DsKggCq2uahqEdsHRelF9MojgeiR9xlP/7te6dZeqPj4DJWYFJE+xuLn+moofEGJXBJ
	 axFAMFLI8Ak6jG2Gbys+OtKbJrjWuEsuyHGQA6Y5fGpNvSySlF0WNtMp8g5e224ioN6sm
	 hdlaXaBivjkKN7p3tTSTyPj9XjcqUYuDwrA2NBYuLTthJgUK+aNYANGCtHZE11fG+3P42
	 x9njh5ReWax/HTNugHbLa841wjObPGYr8yG3bJ5EamHEXdjigWpbsXJGuiGq4tEQzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKKFVjxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947F3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKKFVjxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1515D1F0092B;
	Sun,  6 Dec 2026 17:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579284;
	bh=Kew6VLuP0TSIcTIxomKqW6ws3TTrl32SA7U4XIasJNM=;
	h=Date:From:To:Cc:Subject;
	b=QKKFVjxq1EbTn1TSVx/4UrjjIpDOAUjoVePjxECnqVgsgC82NY7hWkUs9XeCnNfh4
	 JYurm0N2DyvrLawtp6GBRfZ506ohaMqmYS8oFKASgDkcQ8KWTdaIlk+wr1g4GOgURv
	 NGYSizmfAYOrK2FzBA18yDyJf/evMu9oMvcAliwtl8xsppFABCtqA+UcdjEDfVLctI
	 OP/iGxYH8UA96HP0pJXhBMl30XOTd0KqVuw/tm8VlRdRREp3wL8DhY4yz+UsEcN/uO
	 fSWA46rERAo0IDb6s82JiTLZ93oloDmhyVOLS9pwGiQOSXkGfPxDCKDpH4wCYzhhuS
	 prDjAE06W3Oag==
Date: Sun, 6 Dec 2026 18:48:00 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [GIT PULL] x86 fix
Message-ID: <axWf0AuF2i7KtprH@gmail.com>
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

Please pull the latest x86/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-12-06

for you to fetch changes up to a7505e93b280feef120376e17e0c7fd2839c2f42:

x86 fix:

 - Handle DR7 accesses in the #VC handler after GHCB
   teardown on SEV guests (Ashish Kalra)

 Thanks,

	Ingo

------------------>
Ashish Kalra (1):
      x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown


 arch/x86/coco/sev/vc-handle.c     | 35 +++++++++++++++++++++++++++++++++++
 arch/x86/include/asm/sev-common.h |  1 +
 2 files changed, 36 insertions(+)
