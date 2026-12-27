Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383100;
	b=FGJqTKt6mfEeQwv0XCYvXwOfOuZSFkgqUCCDa/59syZivZC375Kh9wdhwMCW/0HfhgNH
	 q8tOQnMYzaw/WPy3t4qUdmpH7FkaWz3dvqzIxQuOiPprD1fzUlsl6/4RwiftsUnUvkrw4
	 eK/cPecE7XSFFkcm0bDwlu2c2oK2iy1aDDplKvWaUt0k/HIhtERjwYX8rQjvzDZYvAhjs
	 nnd65nrIxXSvn06O1oU+rbKuNJnnBcHjawj0yEGSFGmOUg55Zr25d+G3FMcRZ7e+VvLoh
	 4nCNEJJVqyUpcNaCBrFpCBIiSaTwIQF/ksVEBeJXpSrslKwgRzNB+12M6EVkND2PyLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yjFVZ0YoqR57VnJjTfz1AHw3QJ2TFIbBvhDSycKrEIE=;
	b=lWrdYz8tjYYFLH926M2YpKuGzANL5DKkUvcF+KOvRnbkJ1QqIyyTdq2FssigXdZkbAXO
	 bBJ7vBdESHfCwV86suCL63ghc8VAPWOKK+rzAAxkhHZLP/b6/7L4cNvu7AK1fGNjD69Wa
	 zOLpuqF1TfJYlpjbIwNBxL9brwBkRRmemRlB7ER/FkmN2CQxuuV5HZuaf7H8lvYXNHXgO
	 G6+RFSdERIe+ilf4b5wU+W+xR/2QyonctcOC8TY5XMASR/rbrc8J11K1lb4n0c+bCDq8E
	 10Hc85lgRR4Q+KY71lPid9+L+kh5Nh61KlcXhNPhHKVu/CuT+iCcwj4jAtFb+sycXBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeXeU13Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460A0606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeXeU13Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383100;
	b=O03iVdBzF1d6hNcu7E1TCHBY/FRMLVo3k8VSDfayLhcT3xhesyUyGc+qH+qDp84r2xFr
	 y5Lei9+jDapdbe/b/5dsuPbEqYAQeGGqAwCGUu9UNX/VP3isYWY322iwp1vMEqY7WlOWI
	 Qv8kPkpubRkv0Xvd46oIVoc9Q2oNr2rxx8ChLMQNTBUR8s1QHhfjcAnrERU/QmsNgx8Xs
	 auu6+OGeWwebLTZ8Nc7WkoDlSjP77tTpK5trW+zHse4nQVB6sTwfzG+w7iIA+75pW/4UC
	 6N2iF32/kVYsBpFtQIi5udwOuvhyT07neFIVIuXTTpCzVr8JylqWbbBenGcZruckL5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yjFVZ0YoqR57VnJjTfz1AHw3QJ2TFIbBvhDSycKrEIE=;
	b=h0Hmhb00xoyJKl+ACUdBAcbZDkFgy9B4if00am0jdReAlEI0+u6g1i5bHvaTwq8U6EWj
	 9M4bh/ctvsCRJxnDjJGiMGiMj75cZgkZhcCDL+isTbu56j/TNzrsi3dB8xDvbMKssBldh
	 bp+N16Eq4uoKOHiNZSA97ihev280Zt4qAm03haZobKMxH3rWPOBPZOVkhLunD8HuXUWOK
	 N0rOVBzgOx3zr+Bc3j4fqsrerWDrI98TpuqVx31S4i+nJuy1oGAoA/AXAANDqB7zO7KjY
	 drHoDfHBN5DWIPqoKXbjc1PNEm8ushinLq+maIG1zBnFOvi1cZa7zJHyYtr4nHg0VGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FC441F000DB;
	Sun, 27 Dec 2026 14:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383100;
	bh=yjFVZ0YoqR57VnJjTfz1AHw3QJ2TFIbBvhDSycKrEIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HeXeU13YkQYz1DU3IPcb9o8aVcpGYO8X9Nqxgn7HMA7sWQ34TpT+2vYWMpipmDVLa
	 wmPbLpWzo3uIdl7fXjFrRSaqK06qY4YKbE7YPkGdIQllwcprDkRTX4WS2seGz/Dozo
	 oqpbdVEhGmWUftHpsL1BWxj9WMbkFNFfv++TEFzKHlCVSFiMMcxjQ+GdnLI3Q77upy
	 I1tLj6YBAsZe2A809ChJCkQ1aqbIzc7nt52GLQPe3bwTYPQAIfN2IpqyQOasjNbtJn
	 6oaTkdC2iLQQBu28BAZnyDZ1HKbjxTsWrsA8fIUfPk1rAXcWnSPU2X+NgQIYpgqyac
	 9N+8jwOOgk7qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E785580E5;
	Sun, 27 Dec 2026 14:51:39 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 17:51:38 +0300
Subject: [PATCH 2/2] unwind: Fix return value truncation in
 unwind_deferred_request()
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
Message-Id: <20261227-fix-unwind-deferred-bit-handling-v1-2-5b39ef9cb7c7@gmail.com>
References: <20261227-fix-unwind-deferred-bit-handling-v1-0-5b39ef9cb7c7@gmail.com>
In-Reply-To: <20261227-fix-unwind-deferred-bit-handling-v1-0-5b39ef9cb7c7@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383098; l=1667;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=4Fn412uUFJOzs7wBJTs5mWfxLJDspwPode8OTfEUjtY=;
 b=Gb9HgnscVoeIPEljaznBDh9fIoCIfwvQ6oZdDYNm6VsvziD104mXpRzZfjponKp/UCUHuFD6Y
 mDpX6bc2znyD4TzIOnun24iMpVbD61mfRvKK2Q3s+1xyS+cypORWiB4
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com
Content-Transfer-Encoding: 7bit

From: Egor Demkin <proshkapro25@gmail.com>

unwind_deferred_request() is documented to return 0 when a callback was
successfully queued, 1 when it is already pending or executed, and a
negative error code on failure.

However, when the atomic_long_fetch_or() fast path detects that either
UNWIND_PENDING or `bit` was already set, it returns `old & bit`
directly. Both `old` and `bit` are `unsigned long`, while the function
returns `int`:

- For work->bit == 31, `old & bit` is 0x80000000UL, which converts to
  INT_MIN (negative), causing callers such as perf to misinterpret a
  pending request as an error.
- For work->bit >= 32 on 64-bit architectures, `old & bit` truncates to
  0 when converted to `int`, returning 0 instead of 1.
- For work->bit in 2..30, it returns the raw bitmask rather than 1.

Normalize the return value with `!!(old & bit)` so it consistently
returns 0 or 1, matching the early `if (old & bit) return 1;` check and
the documented return contract.

Fixes: be3d526a5b34 ("unwind deferred: Use bitmask to determine which callbacks to call")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
 kernel/unwind/deferred.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/unwind/deferred.c b/kernel/unwind/deferred.c
index fe5f03c61..e70de126b 100644
--- a/kernel/unwind/deferred.c
+++ b/kernel/unwind/deferred.c
@@ -285,7 +285,7 @@ int unwind_deferred_request(struct unwind_work *work, u64 *cookie)
 		 * have also set pending and queued a callback.
 		 */
 		WARN_ON_ONCE(!(old & UNWIND_PENDING));
-		return old & bit;
+		return !!(old & bit);
 	}
 
 	/* The work has been claimed, now schedule it. */

-- 
2.56.1


