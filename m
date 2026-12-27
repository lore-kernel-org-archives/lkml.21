Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383100;
	b=qDDgu0JrPeHScHlXHmGkiqf7HfLMS41jPrCyrmtTiiFGUYcAz/KJmXgfDSlUCnmwXPsK
	 qMRgYFU3SOeCMSIvPZYMckXjqHpi3GKdar6kabmMze3M9Y1pJo91MwgKvboqA8TnO69Ma
	 muGrZz5AWf3fYkH8ftTCi+TMOIP00vxvD53vDFtegiw46EArD6vKArJ8cHvckXopQnaeJ
	 yQ6mrnQFTTBXvKc+hJ3E5ICUlLovg5QrAtRkOB/oCGgDNMe4lUG4jqSr/T3yZFb7IKnfY
	 3kaCBkLuJgfDw+tjav85RQnUyMq5/pJQnfaZvOsW6wjJW97LAKZyo1B+ZOVblNZgw/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383100;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=u4EOhqe9WJkBMDmYD/f2kaaCvtfSLZyH1ErroSOJSiQ=;
	b=cCNRoKEv/P8zBTjKLI0Q1/D9R/lWjLgko+kAnjlw2KOttlGZujSVpHtjd5V7zjvjhQgH
	 d3hu2aPCIKJhx2fET0RGK8P5iKi5CCagKF36SS2mlsl9M4OrlyqLp2NuyoLBEKG/ptLrR
	 +7MsSzP00UjlaQqwRvMr0qznq3sIqDBgKDqbf/TRajTxvIkfMbvG8N7k4GYKXGVbODZYn
	 G9ggx2VKvxG0AFia7K6meC5A+VCa/ouPHMfBGpybNNe+aRU8JIhHIDfTei845Dj7jgezX
	 yjjAZF1GmxCDdhOGjp39Oob9qKN5yTlP228IsoeK0ltmIw/RJXuMh6w4LGrel+TbcVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyCUHqM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE43606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyCUHqM9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383099;
	b=v+9V99sh+iDjIKu773AUcj4hXSFZE7+lkHV9IJW9Y/LOYxGOl7uKj+Agwl1EyxcKDIrT
	 seTeoooXJgp1i4iyQXThtwFJn55QSAzg6hrz0z5ea5QGO8CBbvJYmtDA0V8KMiK71r93K
	 EpALExdUGmqyxmhhEFJTVC3JT6bkuHadJX9GgdKIsxZf1zmifnTKXxf70TnkFkXdgDHy1
	 TdHdR7OgVOdDW4PxzKYJiWKN78p8fkvJbTCcrt6XkzCPQmlfsJkKj9JyvvEhlGtjjHdNY
	 2PoUF9CcEVSg5NTx6lBn4bynNj7u5xc5kIakirdJ2h9vXQH8HUST4lh/Sc7/K8HDCgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383099;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=u4EOhqe9WJkBMDmYD/f2kaaCvtfSLZyH1ErroSOJSiQ=;
	b=WVwGXc96QZsQSmKy/NEEUJH10+xtmuGURVhS8Yv2qSgkuUwvPGTzA8kJMLijoourW+Sb
	 zXfOEqRDzdOhSqul1ikiyHjTGa1X+bJQB/eA2EH2ZY/9FROybuSX3Or6VaVpFsMlNypHr
	 qnPNMMiH0q6WVwVv0iqlkrQt0esp628nVo4eJNpf1ox37PZtZVoCWxDKyEbxk2zRmYPs+
	 FYBtsMCGCwRygLJAvCJVV4KTMgToMvF9sdUGVF/GW1I/3Ha0uteAyrsktZ3nAX5k4RxHw
	 qtdG2yCA2rfSOW1Yq8YbQokJXcqxpr0++DfmfF4+TT48wVdW/fJWlKv5lPFiiYBRFrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15D6C1F000D9;
	Sun, 27 Dec 2026 14:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383099;
	bh=u4EOhqe9WJkBMDmYD/f2kaaCvtfSLZyH1ErroSOJSiQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KyCUHqM98OQ3mSAmSdyTU4tSUyv+b4whAtBOa0wKRCRaMVH/RkKZn5E5yWK0UCx6x
	 +VosNG6gnDmEXg/sxZ2Ej1h/Gb+4OJd8F7Lz3mSVykuMTSXYOLRKOmJYJMJcIYZzMC
	 QmOoFQl4hExS8yMCq7N7Y8+0e/8WGlFLSC92qFySCczkM6Czw5SAX3oKVjQ6OhzeG/
	 t6e5+I9S3jOsrYciB+iY1BHRiUuDObVJbrtOsVM2tesushTFxD+fi/U3yRfFuNrEWL
	 L2mFtbfVOdMjAKECqDYqu/jKXaM07ChdZKuWieWZnYKy5QDVnKQekvDmI5C4AbJcBx
	 BXFFxZEh6oqZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E178580DB;
	Sun, 27 Dec 2026 14:51:38 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Subject: [PATCH 0/2] unwind: Fix work->bit handling and return truncation
 in deferred unwinding
Date: Sun, 27 Dec 2026 17:51:36 +0300
Message-Id: <20261227-fix-unwind-deferred-bit-handling-v1-0-5b39ef9cb7c7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCQAxFr1KyNuBE64hXkS7aJq0RiZJpVSi9u
 1GXD95/f4EirlLgVC3g8tSidwtImwr6S2ujoHIw0JYOiSjjoG+c7aXGyDKIuzB2OmHIfFMbsc6
 UWql3+yNliMzDJTa/i3Pz5zJ3V+mnbxfW9QNzUQHRhAAAAA==
X-Change-ID: 20261227-fix-unwind-deferred-bit-handling-5721ae534827
To: Josh Poimboeuf <jpoimboe@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383098; l=1625;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=jUL3byfb5X+VI6BFY6EkDbu2NNtjSLEU+7Xq761zj3c=;
 b=7mNj45BhdCgGjcqDH5pAbKGKyh2kfZ1EPILOdYvRz1IOq8Su5dtMy9G8fYjrMITLFcOwTAyBa
 iptlxkdzCg9C8iQbZH8SqEbPZEwGf09suDM6EtA830EfC6qjxGdvMk3
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com

This two-patch series fixes two bugs in kernel/unwind/deferred.c
against commit a79543c10b20:

1. Cancelled unwind_work entries (work->bit == -1) are mishandled in
   unwind_deferred_request() (unsigned `bit < 0` check optimized away),
   process_unwind_deferred() (concurrent test_bit(-1, &bits) and
   re-read BIT(work->bit) under SRCU), and unwind_deferred_cancel()
   (unlocked read and missing bit < 0 guard before BIT(bit)).
2. unwind_deferred_request() returns `old & bit` (unsigned long) as
   `int`, which returns INT_MIN for bit 31 and truncates to 0 for
   bits >= 32 on 64-bit architectures instead of returning 0 or 1.

Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Initial detection was performed with a Python static pattern scan
  (unsigned `< 0` comparisons), followed by AI-assisted code review
  and patch drafting (Gemini).
- Verified with x86_64 defconfig + CONFIG_UNWIND_USER=y build
  (`make W=1 kernel/unwind/deferred.o`, 0 warnings),
  `scripts/checkpatch.pl --strict`, and `llvm-objdump -d` before/after
  inspection.
- Not runtime-tested in a booted kernel or with a reproducer.

---
Egor Demkin (2):
      unwind: Fix negative work->bit handling in deferred unwinding
      unwind: Fix return value truncation in unwind_deferred_request()

 kernel/unwind/deferred.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-fix-unwind-deferred-bit-handling-5721ae534827

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


