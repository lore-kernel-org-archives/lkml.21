Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918434;
	b=0mxzjBUtT318TPTjBLp0CPJtaQtEq4yGQzMqI0p/nHg/eqoB/Mji0X1TgwPKWy3Y2pzO
	 bdkrNoBE1OZqljO84vZT7uMm4sM93BBwNcIhPaO26ZmbCltv71N6AZf9BVfbt+LzwrbZX
	 ATXOwDc8dZsWTVTHgIWcFGwmhBT2kB85dN3aVCTkZucnvpwuRK8S/uYZI2SWYxt29D4Sv
	 fzHmfEfRtOx9+R8iCakQcE1w4RS9KeX+rk6V6K/5lEHrX2GrUzo/4QCAivi6SVdlr5NQ2
	 AggIxAYp190DEGwP4/+s+gb/wxXJHMKgfDQ2b3S47CRFzdHRQJt013qLvc6S3u1hf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ezTkOI+/5vSozLRY+aBPiWitz/Vok4ObpHY37wRUI8E=;
	b=Mcq/0bcnxQr8ITighfp9Z7ZB6feDVr025EX/55ZEmTJUYpDV7WUsMVn+uqCsAUm7loI2
	 MuCfDNs9UrrJGj0dSvPyRcTuyd84j4VQcwFkQki4upGrj/KVUH9BV6owXvsbRMzxW4snk
	 O9HlkMzApp7PgbMOF31tiWQyFJDortj2aV71OmXSTrM8ywO8TFVb47ZKgqA+PIh5ZVH8f
	 Eb6b4YxxakTWS1sJOfuGdchIqyIJ619PkFqwI+k2uxdhRI1T+lyuG6hqgGIJHiMUaeTJO
	 KIEYxwoNmdSTD2finCYkoHreq9m4vtROGyCh61qKQyL3TcEl+c2SFb6AVzy9BQ64Krg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS4ij0TR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538B8606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS4ij0TR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289181F00936;
	Thu, 10 Dec 2026 16:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918434;
	bh=ezTkOI+/5vSozLRY+aBPiWitz/Vok4ObpHY37wRUI8E=;
	h=From:To:Cc:Subject:Date;
	b=BS4ij0TRn2kQt7cR32QGRrU1XB/KvQVftrDUjZBX+GxrzPC5sudIw6hSCTn0tGgny
	 1OETVd0+qpGgui+R6y+qBOEGwZrIJJOBwAtWBti/xKGKMwHtpy8imIJGcP485IOVWF
	 smwEcqbZO8N8X7wOB+V2za0n9+6iL7tMKmzHUetlkiT8lOEAyKTuE7CfRdL8awSB1J
	 aLK5TM5ulxREe2vFuPH8NBsv+GwLTnb3h9BbzmBxTgPDGxxO99Bi+zXyzgz57QiQj6
	 EU+g+4jg+p7TTyztRgVMmkAFOA21QHinpIvvbLPgtGDLt3FZWEY2hgyo+xHicPAB8j
	 5o3p01k+J0ENA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [GIT PULL] Core MM fixes for 7.4-rc7
Date: Thu, 10 Dec 2026 17:00:20 +0100
Message-ID: <20261210160022.498085-1-david@kernel.org>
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

please pull these core-MM fixes for 7.4-rc7.

... it's really only a single fix for a nasty TLB flushing issue that can
theoretically be triggered by unprivileged users, so I want that fixed
asap. All the other fixes that piled up can wait for the next merge window.

Cheers,

David

----------------------------------------------------------------

The following changes since commit 450bf6e1e7ece7ea8c0253886a01c663ea7bcc1b:

  Merge patch series "mm: fix deadlock on the folio lock when migrating and splitting folios" (2026-11-24 08:58:32 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7

for you to fetch changes up to 40e0fcedf9c39c3a4a0100323c101506b4206394:

  mm/rmap: avoid reusing batched TLB flush generations (2026-11-26 14:16:32 +0100)

----------------------------------------------------------------
Core memory management fixes for 7.4-rc7

Fix a nasty counter overflow in our batched TLB flushing logic used when
unmapping folios (esp. during reclaim and migration). The overflow can,
in theory, be triggered by unprivileged users, leaving stale writable TLB
entries behind.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

----------------------------------------------------------------
David Hildenbrand (Arm) (1):
      mm/rmap: avoid reusing batched TLB flush generations

 include/linux/mm_inline.h |  6 +++-
 include/linux/mm_types.h  |  3 +-
 kernel/fork.c             |  2 +-
 mm/rmap.c                 | 70 +++++++++++++++++++++--------------------------
 4 files changed, 39 insertions(+), 42 deletions(-)
