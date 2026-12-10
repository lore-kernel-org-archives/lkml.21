Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888782;
	b=REEehNRnnf7pOcF9f+/kyCWUmyAK0mOs0c9Yk4cfo13T+vs3QLfyHpeLBBgdAscRpynW
	 RQf/MulGzy0UJ2O2LNZ3ooDClWC4dGDMnFtptrgiV/w4wEzcZssq0y8q5ArR/m0bFp9qm
	 CIuduebs8TwzsU129W3ZQPKYV/0kHrrqKN2Y9WisB5WTONkMViIjcQiI89RitxM3NKjxs
	 Mr3gebBqE/+hSf1zEOm4MK8XteWekoyVZzW1UqY90Tfv7lqg/OAHMNmExIDpGnHctpzTu
	 pZ3ZxqKFn4g2Fa56m2USjz8fmGaKt3AmpOBZTlSNdDPuuIswjMLuGNqamURpgPkXy1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
	b=SfoG0M9gPSShhYyYeUAN8FVyymVwAHfqmky0h1MnW8xN4+rGieFCPI++u3tlvnXsFNt8
	 Ib1dJSUjxRKkVdKhR2beAzZiaIJIEbtBUhtMtGSxeWjz6l8mY9ZU4v8qhauS8qZliC2RS
	 YRuQsxFqHar5EhzzWLEwahvThxZ2M8rSM8gNxdyz5/7mNqlLdQwsKgpjl57ndR/M6gXPc
	 jhl9jp0pXtxP1mqrBWfBMOafdKO45HnuCk7s5l5WK9Ptwtx+Ubm2VR5BWUrhVijqkduP7
	 zQTGa3pmvZ8ibO53vrvvD2zGdxfB2XHLaWl162rkPgoPzki3Gg7y1RgHVynb/pkVrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PsZs/HYM";
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0257C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0257C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PsZs/HYM
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so1645165f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796888780; x=1797493580; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=PsZs/HYMj4L/NPCZrF3B1ai7QqL5vafxZbr7ERlfnPk3iQZENJDjU374wVApLTzPwd
         WnfeSpwNJKxrud4dngdCSotJTRFzBRc4PjMMT+LgNtt07Dr30xGbjK2k/ooqX1BDkdvI
         KZBHsgd4vtzOrWVoGLf8T47+9umlENXn9EI9vsQixJsrCYNvcdDb16uP70SRkO9wPGHm
         YPJlZXfA8zVduO91DtRxVloeGYqW+zRMnx/Z6N5mWyYOXdNaeKAa/dsA1ok71LY9lVwj
         /SLTcFKY7ZTSQt88OTOgulMfvyV7dl0JPvp/MXrypTKHdImnOz9sIDPaWd4812FnkHGw
         K1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888780; x=1797493580;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=sNQQf899Hz2I1HZ6FHKVZVRqW1S3bsC6S+b67usyKRFgM4LLq6dCWEO02tW5rW8ZgO
         Zu7zwMO6IZWg37sEgu1UxUY68vn8DfKBjXbJFAoPNL0xNMGGxG81rDhoGSSvsul4dzA/
         zd+jjJUMA66iuQbQnFq1u0nFn54c9iNWywiShMvNlL4E9GqRJL/tzqMmmNXqjOd5DPfn
         /6ENN7sK8tY9TKklYWsIoFtTzV8IZ9xUqvuEHbQn3cbBuhEcRkmvHqoIv5gnn3m/UayZ
         Dy6bBfIWZwIeRolU5KGgHouXqkF4bRXvLOdSuXmh5lctNt0FtsAioE45NwfDlcjKig/5
         9xlQ==
X-Forwarded-Encrypted: i=1; AL+hErFnsV5B6sSMgJinGIbybL5rL5sGLucTUpOszP8s0/VzQcNJ+Q2DATHbNvoNYrv3g0mHwX2chd25PdZq2+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZD/LLZ6RZet68pMX8PJTV8Benvb3sv6I+aPL+tGRBABtQVTQ5
	kHXBGGNHCpNqQFpZb+xwcSllqMzkb9CWqF2+I7Tr4pa61bUFK5oCZkxB3Se4wZH72McwoNqnmdC
	Zu4rybWCh5kpospiWQQ==
X-Received: from wroh3.prod.google.com ([2002:adf:f183:0:b0:4a4:9532:3736])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4205:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e04b781e39mr8670573f8f.26.1796888779991;
 Wed, 09 Dec 2026 23:46:19 -0800 (PST)
Date: Thu, 10 Dec 2026 07:46:17 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210074617.442306-1-tarunsahu@google.com>
Subject: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating folios
 out of CMA
From: Tarun Sahu <tarunsahu@google.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Tarun Sahu <tarunsahu@google.com>
Content-Type: text/plain; charset="UTF-8"

memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
and MIGRATE_CMA (including KHO bootmem) before preservation using
GFP_USER | __GFP_NOWARN.

Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
migration target allocation (including order-0 folios produced after
splitting a large folio) can enter __alloc_pages_may_oom() and invoke
the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
left.

Preservation is a recoverable control-plane operation. If non-CMA memory
cannot be freed through direct reclaim and compaction, failing
preservation with -ENOMEM allows userspace to handle the failure
gracefully instead of killing unrelated tasks.

Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
full direct reclaim, compaction, and retries, but skips the OOM killer
and returns -ENOMEM to the caller.

Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
Signed-off-by: Tarun Sahu <tarunsahu@google.com>
---
 mm/memfd_luo.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..91aa938299b8 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 {
 	struct migration_target_control mtc = {
 		.nid = NUMA_NO_NODE,
-		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
-		.gfp_mask = GFP_USER | __GFP_NOWARN,
+		/*
+		 * Not movable, so the target is neither in ZONE_MOVABLE nor
+		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
+		 * instead of invoking the OOM killer.
+		 */
+		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
 		.reason = MR_LONGTERM_PIN,
 	};
 	LIST_HEAD(source);
-- 
2.56.1.915.g69d5ec7298-goog

