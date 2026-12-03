Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334103;
	b=wfwzubQODqlTiVjwdi9YwvL1RiPO8QoBmS8utblxnSMkxjklINCWeP/0GhaSXi4gpwpC
	 20WdFWO3EpMmHVgV23WLKUX3eNnTPSxy1cdWXfKtKzVPe9KdrlQmDpFHV2mQrk8N6sEfH
	 iUEoLhGrEvPRTCHWl9vyM7sIc5miCi1z3MJBtuhyeR8ss+EBENVYfk8gLfNfAlVLhfQiF
	 iQrxy5mWiGqoV7ydV2hNZgATDWACLdrRoYkNWKnKVPGI3uHWYnydk0D17nG77p1I/9V0Z
	 iZgaQ2Oc22wi9FlPxjY1UB/Dd8RE6bwAdcAOZyyMrCvhlW2+nUiq4j6Wii2+mNzeWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334103;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=;
	b=Qr0L7q9TvNE2lT5L1MfhIsB9A7vVchBp1embiF7I1O8OyDkiLu6OgsNj2IfseWqmm1J4
	 MY1rW6wqaeoRWiDqrfI2+5cQrDDeacwEef7UMlI2wReT3cgyVc13f/qWa4FxHco9r5KBH
	 9bpduL4rZxFbsGXk1c3bhowpYDmD70OpoouHfggml5rwfI0MguUzV7n5DRmmrbSQAMvx/
	 qRc1AdbOsRdWJwIbE6wSIZnGRf5dsBXyLTnILoVXXZNSpkoXBUbLovxUIKXIrrsjPZS7R
	 4ljuoMhVqrq9D0Le86ZMkoYLv8qr7RYzqUyyTlExK4XTVVu7kp1BbZFQWIfik7Iiw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myVeK6PN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D19606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myVeK6PN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1EF1F000C2;
	Thu,  3 Dec 2026 21:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334102;
	bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=;
	h=From:To:Subject:Date;
	b=myVeK6PNauEAEqOs8+GPWxCxqsx9tEW92AB390QsHt6myNWfaqTHs93lSRDNUvlGH
	 3HeWgKr+k6iKfk1kN3c1ck2xvbtEJGchEZnRyfENEywpC+G2Uqlf4lcjJus1KZJQup
	 sDjMqGgmCOqXjEYggJ94c4noNFbzuytP+1Tq1V7UO/MCiKibMtPwqrarpl2ux5VLRq
	 kHwxIZZ3rMGOm1WmOqS9adJsotHGXZ/v6MzizKcQABRdhVuYU6eY4xeF/X3TW4NYme
	 0C7FakeUWHBkwTGnOfPlzH3uXI5Qhj9i4dwmbGwOnzvnF8ZVx6ZqpHO2rbRe7beZqA
	 S7PrPo0Qst5Og==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Thu,  3 Dec 2026 16:41:40 -0500
Message-ID: <20261203214140.906970-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Sending larger patch series through Gmail SMTP has been running into
rate-limiting and delivery problems.

Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
to tatashin@kernel.org.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..e4630fdf73f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14413,7 +14413,7 @@ KDUMP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
@@ -14760,7 +14760,7 @@ KEXEC
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
@@ -14771,7 +14771,7 @@ F:	kernel/kexec*
 
 KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
@@ -15516,7 +15516,7 @@ F:	scripts/livepatch/
 F:	tools/testing/selftests/livepatch/
 
 LIVE UPDATE
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
@@ -21158,7 +21158,7 @@ F:	include/trace/events/page_pool.h
 F:	net/core/page_pool.c
 
 PAGE TABLE CHECK
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Andrew Morton <akpm@linux-foundation.org>
 L:	linux-mm@kvack.org
 S:	Maintained
@@ -21547,7 +21547,7 @@ F:	Documentation/PCI/pci-error-recovery.rst
 
 PCI LIVE UPDATE
 M:	David Matlack <dmatlack@google.com>
-R:	Pasha Tatashin <pasha.tatashin@soleen.com>
+R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
-- 
2.56.1.915.g69d5ec7298-goog

