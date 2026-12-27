Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383100;
	b=HPQD+TasO/bQMRQUuIDX27zEfaQEpR8G7xx0qc3E1LLMAePCycYwaa6FgPB63HcQsNAH
	 eDVlVJ2FnAV++p/4afvpTr7SanOKVaGBI4ALYdkvgt+0Mu5fI6vY+0KXVldxln0Erti42
	 hjIhvzTxFOHhcDy+rsVu99efotCNISCa48yMkYzRnKMLrCZDIrZ0zoCwmHfcyTFJVpgHr
	 IQuZydzpUUp7W2pPzgonc15bNQLNDthoanm7siCZzrT8PrPmfW6N7fNA5jyS89MF+n0WF
	 CxvpfdYCFB2KFnO1/GIrVlYWn8LGXBy6cbKk63R0sHigmjVXputDp4RFaFc5vkXGtcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KiOcsgOKQDsWzt61fHe+QXTJ6t7CeSK9vrukWNiD8ik=;
	b=IAxf68lJVo6MERXIhDxyOiFTU60CdCDTNjH5grKqfRBtVSAYaTrNMIjI17MnffBrCM8M
	 QVtQ9hjxPzsRWCULE3YOpjn6vw9X8mVxt0nfvKSCQCR+M6wdv4ZqiV3TOpVt+1yiX441K
	 3xsOEdN0bCFzzgbmrEKZoxn+zDqpNiA4vvSFbCw7GR1lgCwdfLdST3jXPl41OBUaK2mNh
	 cL2D0gX1vUvC/ONJOmbwkPHuEbV0FNgb1VX+lYT1OodliWRFZOQzqlRw4UOvuO6eLQSpz
	 10MmprXNDn1YipMZ2uI+AeoUQ3baFHVd19lT/xRDQwhia9lDEbRPFi713iXNVAR6qnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFO+SGaM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C51A606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFO+SGaM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383100;
	b=AnveZzJEOrcn5BJ2Y4wO475Dd+lAwVQcf5AgPB5czrFz1X5IDjmkgH0Mdvm4TAU6aYzs
	 GXUd7VDLb8JrvBjN86yn3IKApw0E8UuA0alQBhiTPFPeAMb9tPXyTUIrP1LMsM4+HB0l8
	 vPE7uqLukVUXO8cnqO0+qG+5P1CLSMyJKiX+X73tiDylEXDNUOp0KrBxFO1ojEmgx0Gm+
	 JlFXqzxOz9fIfp6qnWLLVZp3t2ryU977bXtwE4/LN3z68qwoqoi7eIrm3hKdlHZdSSsHF
	 Nuxtox2S88hNkg27YiCLPH9WhS0OIvPW6XfPs8bLEQHO9OJwtgRK0y/K703t14++LsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KiOcsgOKQDsWzt61fHe+QXTJ6t7CeSK9vrukWNiD8ik=;
	b=QIxJGX7X/93KLPHUIYBXjyv6jwogMgMkwpEXA+yOhH5oIxpCYui+9xHwmlF9pI8O6+HJ
	 esHEezEmLAc1D4ySQmQ82tUS3x55PWGgGiMCWMMhYblRmQ+F34VAOwyp6VU7dRI6ELK7Q
	 a34EmG9g1ocWXRL74Fs0i9WnXJz3DWT2zBubvAMPUJk62IaLpm7Lc1qYohwpyuKCK9LKh
	 jB5FCEgS9GO+BNl3b8Usxe3HyoXXYeMLpiEyT5TZyMHJxauVUTvfvziP6MzHaDZjVCP/5
	 V5JqyH9NolBXhs6mVTVaCAQLce1YVUl3KcSKlnT44bGOQD/P/eyg+xz2Qrwp5Gw8bwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C06A1F000DA;
	Sun, 27 Dec 2026 14:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383099;
	bh=KiOcsgOKQDsWzt61fHe+QXTJ6t7CeSK9vrukWNiD8ik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OFO+SGaMLzoaLuLkI4p10BrYUhMyIuspY0/jlnT65aPchTA5dY5njxSrZkiupJ6HK
	 Lcv/ueMN7n6OaJ3Y+vAmJo/lw24bbg+XiKHmdtlc6CodeE4vixw3f563kI+BSfGgYO
	 hTB/gBQ0Kx02qJuLIoeNPCvfHLsRYTFf1EO6ih9xPW2G1OdVmbwujjN1Ax0zeVa+7K
	 GJZEvLlGP/crP/AJXEodGf7B9s9qfP7MxBKp6wozLURjOOnKhP/Yn4lk2vk61eiPq1
	 v2ADTzGVH5YThg03RtpQln55mq+uwXSYc76ZlOeB9M1X6B3bINYvYWcr/zBgGK3uIr
	 t+RzBNGPsXGoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0EA5580E1;
	Sun, 27 Dec 2026 14:51:38 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 17:51:37 +0300
Subject: [PATCH 1/2] unwind: Fix negative work->bit handling in deferred
 unwinding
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
Message-Id: <20261227-fix-unwind-deferred-bit-handling-v1-1-5b39ef9cb7c7@gmail.com>
References: <20261227-fix-unwind-deferred-bit-handling-v1-0-5b39ef9cb7c7@gmail.com>
In-Reply-To: <20261227-fix-unwind-deferred-bit-handling-v1-0-5b39ef9cb7c7@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383098; l=4157;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=Sq4Oxx+gSR3gK8fZBeV7TJYyj+sytXINZCpAPp4VMFA=;
 b=R12ElCksgmN8jm/jUbfiLChYp/WZmb5GK8P6rEssvyiJKOVZWdlaRZxRAJ0zC0l1H2IRgZPUs
 96sO5xZgA0nCHABZv23s1WFxvhsZv8+j7ddP1GkrL6bpslYWgNOi9oW
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com
Content-Transfer-Encoding: 7bit

From: Egor Demkin <proshkapro25@gmail.com>

Commit 357eda2d7450 ("unwind deferred: Use SRCU
unwind_deferred_task_work()") introduced setting work->bit = -1 in
unwind_deferred_cancel() to prevent cancelled works from issuing new
requests or running callbacks. However, negative work->bit values are
mishandled in three places in kernel/unwind/deferred.c:

1. In unwind_deferred_request(), `bit` is declared as `unsigned long`,
   so `bit = READ_ONCE(work->bit)` sign-extends -1 to ULONG_MAX and
   `if (WARN_ON_ONCE(bit < 0))` is always false and optimized away by
   the compiler. Execution falls through to `BIT(bit)` (undefined shift
   behavior; on x86_64 this wraps to BIT(63)), silently setting bit 63
   in info->unwind_mask and scheduling spurious deferred unwind work
   instead of warning and returning -EINVAL.

2. In process_unwind_deferred(), work->bit is passed directly to
   test_bit(work->bit, &bits) and reloaded for BIT(work->bit) while
   unwind_deferred_cancel() sets work->bit = -1 before
   synchronize_srcu(&unwind_srcu). A concurrent reader can observe -1,
   causing an out-of-bounds read in test_bit(-1, &bits) (and undefined
   shift behavior in BIT(-1) if work->bit changes to -1 while
   work->func() runs).

3. In unwind_deferred_cancel(), work->bit is read outside callback_mutex
   without checking for bit < 0 before evaluating BIT(bit) & RESERVED_BITS,
   and written without WRITE_ONCE().

Fix these issues by:
- Reading READ_ONCE(work->bit) into a signed `int` in
  unwind_deferred_request() before checking `bit_nr < 0` and computing
  `BIT(bit_nr)`.
- Reading READ_ONCE(work->bit) once into a signed `int` in
  process_unwind_deferred(), checking `bit >= 0` before calling
  test_bit(), and reusing the local `bit` when updating
  info->cache->unwind_completed.
- Holding callback_mutex before reading work->bit in
  unwind_deferred_cancel(), guarding against `bit < 0` before
  evaluating BIT(bit), and using WRITE_ONCE(work->bit, -1).

Fixes: 357eda2d7450 ("unwind deferred: Use SRCU unwind_deferred_task_work()")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
 kernel/unwind/deferred.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/unwind/deferred.c b/kernel/unwind/deferred.c
index 5bea47314..fe5f03c61 100644
--- a/kernel/unwind/deferred.c
+++ b/kernel/unwind/deferred.c
@@ -176,10 +176,12 @@ static void process_unwind_deferred(struct task_struct *task)
 	guard(srcu)(&unwind_srcu);
 	list_for_each_entry_srcu(work, &callbacks, list,
 				 srcu_read_lock_held(&unwind_srcu)) {
-		if (test_bit(work->bit, &bits)) {
+		int bit = READ_ONCE(work->bit);
+
+		if (bit >= 0 && test_bit(bit, &bits)) {
 			work->func(work, &trace, cookie);
 			if (info->cache)
-				info->cache->unwind_completed |= BIT(work->bit);
+				info->cache->unwind_completed |= BIT(bit);
 		}
 	}
 }
@@ -232,7 +234,7 @@ int unwind_deferred_request(struct unwind_work *work, u64 *cookie)
 	int twa_mode = TWA_RESUME;
 	unsigned long old, bits;
 	unsigned long bit;
-	int ret;
+	int bit_nr, ret;
 
 	*cookie = 0;
 
@@ -252,12 +254,12 @@ int unwind_deferred_request(struct unwind_work *work, u64 *cookie)
 	}
 
 	/* Do not allow cancelled works to request again */
-	bit = READ_ONCE(work->bit);
-	if (WARN_ON_ONCE(bit < 0))
+	bit_nr = READ_ONCE(work->bit);
+	if (WARN_ON_ONCE(bit_nr < 0))
 		return -EINVAL;
 
 	/* Only need the mask now */
-	bit = BIT(bit);
+	bit = BIT(bit_nr);
 
 	guard(irqsave)();
 
@@ -303,17 +305,18 @@ void unwind_deferred_cancel(struct unwind_work *work)
 	if (!work)
 		return;
 
+	guard(mutex)(&callback_mutex);
+
 	bit = work->bit;
 
-	/* No work should be using a reserved bit */
-	if (WARN_ON_ONCE(BIT(bit) & RESERVED_BITS))
+	/* No work should be cancelled twice or using a reserved bit */
+	if (WARN_ON_ONCE(bit < 0 || (BIT(bit) & RESERVED_BITS)))
 		return;
 
-	guard(mutex)(&callback_mutex);
 	list_del_rcu(&work->list);
 
 	/* Do not allow any more requests and prevent callbacks */
-	work->bit = -1;
+	WRITE_ONCE(work->bit, -1);
 
 	__clear_bit(bit, &unwind_mask);
 

-- 
2.56.1


