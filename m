Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963035;
	b=P1IAEOyBLRW8cHx0RI2YeoYe6PPkjNtOYD/4zdAXepj1qnJG/J7482aOekGPinsGAoRl
	 xr8Kb3GP9MuVlnEJSUeUx+6Qf2ZAZ0SEt+3j7IuqmHv9maFDPQUPBWd8Cfzih0FwjLBf2
	 F7/j6uE68bDeDWKQfWQ0R8g/0756CaQjCKC+dVRAM4+pRHAJRUkv+op8RjMUKCAfdZeIf
	 hLO37CtoUNc/mK9b5DL0cyLMcbSs/srq7VUmz1wHlzhTBYabV5ME1mFTlQX1w9THr5fZR
	 5Ap0+chCQoXjzhrCUQ5q6eRGXofaKTM1byK907hIm5aRJGSlfEwUoXJAiJpAd0Y1mpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963035;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=;
	b=AycLHpC8BR+odH/S0oEAEEvGnss8FJJXCs2gdGebkClgmqovAk8d3NyXr7618ud6bIAT
	 m3k9T8HGMBgXFr0k7FXYp+bF+hcjvB3rYSGnkEm97QktlW13BqvA6d4yM3u95wWrImlfW
	 tWZGkgyme5Lnyrm8Y7FLZSUL5PuMieVyvnaZfLcwfRvvtQzcp/Km0Y+t4VLBNjSyQ1Yz+
	 Xt/ExIcM1fxYcMth+PQ5gDFRtgBY2jZXYIxkxAWBCnW/o3V3YuEQztiz2fXnxGyq/U7dh
	 19wBd1ZKHxk7wBC7aGGFFw1TD5i/ecp5vqEoeVIo1xn6k4SgeWmAYGrSsMjr4otXhBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knt0tLhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C82606A31D;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knt0tLhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D6A1F0092B;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963034;
	bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=;
	h=From:To:Subject:Date;
	b=Knt0tLhYQcqtQoHVDWjBFIsOH97DqW0nt/ph4mO/TvZtYazIYrnz2TpMf0Rk20pkS
	 SWZf+IkQ+Ie5D0S3qWjeDQO7rklD3IWsy8XBHTa13kbLB8bqop1dwcpcaqr98estyj
	 QCI0oARvwcKppUYT74wb+EUSYTNwFJilABZ8wnfJTklAZghbvhB+RqBwPfrvGQQJ8S
	 G+lE0QxxhBD/QrbJVnNARMRrfAWOknfQgUTGMK8SpQkjLMgIlN7YRuIeXboR1p9HCS
	 Ixof27B0DQHGH88WwGuXNBsqCKkLw/mvK/LW/Fn6YJOfJ5dD0eZ+jRKFvQON6Bwe+5
	 2IIuhqQbvBi0A==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org,
	liveupdate@lists.linux.dev
Subject: [PATCH] MAINTAINERS: update mailing list for live update
Date: Thu, 10 Dec 2026 23:23:51 -0500
Message-ID: <20261211042352.276765-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Live Update has a new mailing list at liveupdate@lists.linux.dev.

Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
UPDATE.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c7..c2a9b165a4cd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14791,7 +14791,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -15537,7 +15537,7 @@ LIVE UPDATE
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -21647,7 +21647,7 @@ M:	David Matlack <dmatlack@google.com>
 R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-pci@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
-- 
2.56.1.987.g2ec0ab4260-goog

