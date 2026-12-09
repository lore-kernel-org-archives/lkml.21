Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777263;
	b=wt9ZdHmdWhslrfrM0Ep5qYiS+/hAvR6zjwId8TgX9iENE2IuVnEvi4UABG9e+6J0HUc4
	 o6LjIU/sL+SCGyMGoJ4KBmfoNu4dWDqY4UdZj3gK1ZQf8zlEAu9xC+e3zhrM7bL4VkOc/
	 FacA7KMP38cghWyGnhoRY8nEyyg5kNawaUpXjVfu4WkKR9GY83PI1yRMdRl+0BWaApT45
	 vuGw8LoaOmVK+9JOT7OrbAM5/rXpccyUtOqAyoDV1ge7zee8KOzIBgii8NeZnEPHc1k6R
	 Dohu05LCXPVlNymWZQdcaz+STaVxfagLw5eeA4JNOlH7ImjBN9ms7ukUHUJuyc4Dgzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NlapR0DbXJVyGV4h1js1M4qSRSBFawRzV+rA9Dd9aEE=;
	b=FtpswEI65mm8RDwRZXnAaYan8hBQ2zLrdXfQjqTe/JpIBfg7zuLpq6joO6N2tClDk/+y
	 iDQZIAukVtUomr6rxf0K4nvAF5l+OT2S/i1amW8XWsv38veEUpSPEjTgobHngF7y5VDLX
	 vrpnrrPewODVWxbvNBE5HeqtABBvb4KzhgJxDMwFBjvUuG7m4FitRyL+M/wSQiiggvYLL
	 7qVGLI/QUg208Asz36sFeTMe0RpiNkYi4qxoZNQpE+57gCiPRd22IiIlOLufw6dbPiHDC
	 RtekkxNj4V8Jc0AbYxARnojKVx0S+KTR2oTr6v9UxXK+7yS3v6Ms1fYQm0sxsbbJ8tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RktNpjr1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064BA606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RktNpjr1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796777262;
	b=rogqx8csMksQh0+f51bUBblI3pgCe658PcPAmDmDQ2ENZA/Py6sUY+rLtpM2LMs0Xsha
	 iM7ft/LsVw/bydsM7ysB+oX0v7wO+sc1GuAJOx+ruyW681tt1tZrU8B6OCZ0gZPZ1uZQz
	 zh4G8r+r0oa9hF0MmI3bACBBHVfXyTq4QHegqNf0ZnEJqaimoVxVq0foAQwsdYl+GQGhw
	 vrpvFLyL6YnRZQjBO5p2y4sbDk67P0sylm0xGuHi6soliu0Iq91vqn1SnIAicM62g79De
	 Gfn7PYCxR5Kun9ZhZTOXJY7jtE5H8FVJpU+fcouXkjTk+ZmEBofvpHKJOZ864Gj2IlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796777262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NlapR0DbXJVyGV4h1js1M4qSRSBFawRzV+rA9Dd9aEE=;
	b=FzT1hapWZebg79XCx3GMKHz+hQAH+m2Cller45TM+aXm+p1lBA5XEbDvMFsuoSXET6Lo
	 0DHOY9TBbsdCNO6vYrR/XSYXgy14M2KqQNbMB52zl/I3cLj7V5bHw3T/eoQomZWZDQohE
	 sN55sva5oaTPXCOvy/VsLa6WVyVlHIi/crTxlBdqoy/xjzrJwT3sQtTAtqILASoRfpuGi
	 0JD9bw6o8DNLlirx8BXKkok7OdoqA4fo0I/YdzIrxYRtoeVIUDd95b0+0IMVRRV0mnpmb
	 Ml6f/ryUbgTxaA2xiXJpKWHhhuM1cjCjuiz2Eyn3jq354h9cWDnuD6zqo7PJfPYTBPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EE311F00A04;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777262;
	bh=NlapR0DbXJVyGV4h1js1M4qSRSBFawRzV+rA9Dd9aEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RktNpjr1UgLoCZxesRfwR2ayAvVtJxGd1DONWSFJEIf7OuEH44bVTB0wk86bBP1d5
	 KFQp/NSZI8gmmOYqVYPtFp+CqFE6VESa7kWeqkCOOmSmzPKE8l6h7rPAc1ILpNv7Yx
	 odoc2IGUouSBcwLY3b4Tbdw7kaqt3tC0lsI0EoSdUPYijG8A/+f1tvBf+Cz8gxmW+j
	 vcjqdHMmtX8aovIMolmry4Fa5+YnV02DGyygD/gtljgQIiaaNqdzSYn2dsZsNNT/2k
	 bszaeUj4mjpJN9xrfG0NGLBBi7neiSRXodUdD8OuAYbSrlvVRuatgOcRqpGAWvxByC
	 h5eY6aEIXzpxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0818C51620;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 17:47:29 -0700
Subject: [PATCH v4 1/5] x86/alternatives: Keep text-poke batch sorted on
 insert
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
Message-Id: <20261208-jump-batch-261128-v4-1-8ed8e73f9dd7@gmail.com>
References: <20261208-jump-batch-261128-v4-0-8ed8e73f9dd7@gmail.com>
In-Reply-To: <20261208-jump-batch-261128-v4-0-8ed8e73f9dd7@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796777259; l=5323;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=Nf0sYpNsPaWfifZzmLRs8FWmx/vforiTWzYO7aq4Ze8=;
 b=M/FnG/NzqsJQEuc//mw9IpCCO8YnK+u5jtBD40gWIc3TDmn5FewiC6CjQWC4L2xBmatSShYv0
 WbhZBjfGcTPAoakcoZe+iEH6ZytVjS1JudfGMSYRYS8/uOLIGbmS9dp
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

x86 has a text_poke_array of 256 (smp_text_poke_loc) poke-items. These
must be in ascending address order because live patching runs in 3
steps: set byte 0 to int3 (atomic), patch the remaining bytes, and
overwrite byte 0 with the new opcode. While int3 is set,
smp_text_poke_int3_handler() prevents torn reads by emulating the
instruction from the poke-item, using __inline_bsearch() on the
instruction pointer to find it efficiently. After each step, IPIs are
issued so all CPUs see the progress.

ftrace adds its poke-items in address order, so it effectively
amortizes the IPIs across the entire set of sites. So currently
smp_text_poke_batch_add() is simple; smp_text_poke_batch_finish()
flushes the batch whenever a new address is lower than the tail entry.

This doesn't work well for dyndbg, because it adds poke-items in
descriptor order. The resulting patch-addr order is compiler & linker
dependent, but for builtin pr_debugs it flushes every ~1.93 items on
average. We can do better.

Because text_poke_array.vec[] is private under text_mutex until
smp_text_poke_batch_finish() publishes text_poke_array_refs,
out-of-order entries can be inserted into sorted position instead of
flushing early.

Rename text_poke_addr_ordered() to text_poke_find_slot(addr, &pos),
giving it two jobs: return true with &pos set when addr can be queued,
and false on a duplicate address to trigger a flush - fixing a latent
bug where addr == tail passed the old check. It keeps the one
comparison tail-append fast path when vec[] is empty or addr exceeds
the last entry, otherwise binary-searches vec[] for &pos, and returns
true.

In smp_text_poke_batch_add(), if the batch is full or
text_poke_find_slot() returns false, flush via
smp_text_poke_batch_finish() and reset pos = 0. Then pass pos to
__smp_text_poke_batch_add(), which memmove()s trailing entries up when
pos < nr_entries before inserting at pos.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 arch/x86/kernel/alternative.c | 57 +++++++++++++++++++++++++++++++------------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
index efbc11f8c336..c837678f379f 100644
--- a/arch/x86/kernel/alternative.c
+++ b/arch/x86/kernel/alternative.c
@@ -2955,13 +2955,17 @@ void smp_text_poke_batch_finish(void)
 	text_poke_array.nr_entries = 0;
 }
 
-static void __smp_text_poke_batch_add(void *addr, const void *opcode, size_t len, const void *emulate)
+static void __smp_text_poke_batch_add(void *addr, const void *opcode, size_t len, const void *emulate, int pos)
 {
 	struct smp_text_poke_loc *tpl;
 	struct insn insn;
 	int ret, i = 0;
 
-	tpl = &text_poke_array.vec[text_poke_array.nr_entries++];
+	tpl = &text_poke_array.vec[pos];
+	if (pos < text_poke_array.nr_entries)
+		memmove(tpl + 1, tpl,
+			(text_poke_array.nr_entries - pos) * sizeof(*tpl));
+	text_poke_array.nr_entries++;
 
 	if (len == 6)
 		i = 1;
@@ -3032,26 +3036,42 @@ static void __smp_text_poke_batch_add(void *addr, const void *opcode, size_t len
 	}
 }
 
-/*
- * We hard rely on the text_poke_array.vec being ordered; ensure this is so by flushing
- * early if needed.
+/**
+ * text_poke_find_slot() -- find sorted insertion index for @addr in vec[]
+ * @addr:	address to patch
+ * @pos:	output insertion index in text_poke_array.vec[]
+ *
+ * smp_text_poke_int3_handler() binary-searches text_poke_array.vec[], so
+ * entries must stay strictly sorted with no duplicates. Append at nr_entries
+ * when @addr exceeds the tail entry; otherwise binary-search vec[].
+ *
+ * Return: true with *@pos set if @addr is not yet queued, or false if @addr
+ * is already in vec[] (caller must finish() the current batch first).
  */
-static bool text_poke_addr_ordered(void *addr)
+static bool text_poke_find_slot(void *addr, int *pos)
 {
+	int nr = text_poke_array.nr_entries;
+	int lo = 0, hi = nr;
+
 	WARN_ON_ONCE(!addr);
 
-	if (!text_poke_array.nr_entries)
+	*pos = nr;
+	if (!nr || addr > text_poke_addr(&text_poke_array.vec[nr - 1]))
 		return true;
 
-	/*
-	 * If the last current entry's address is higher than the
-	 * new entry's address we'd like to add, then ordering
-	 * is violated and we must first flush all pending patching
-	 * requests:
-	 */
-	if (text_poke_addr(text_poke_array.vec + text_poke_array.nr_entries-1) > addr)
+	while (lo < hi) {
+		int mid = (lo + hi) >> 1;
+
+		if (addr > text_poke_addr(&text_poke_array.vec[mid]))
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	if (addr == text_poke_addr(&text_poke_array.vec[lo]))
 		return false;
 
+	*pos = lo;
 	return true;
 }
 
@@ -3070,9 +3090,14 @@ static bool text_poke_addr_ordered(void *addr)
  */
 void __ref smp_text_poke_batch_add(void *addr, const void *opcode, size_t len, const void *emulate)
 {
-	if (text_poke_array.nr_entries == TEXT_POKE_ARRAY_MAX || !text_poke_addr_ordered(addr))
+	int pos = 0;
+
+	if (text_poke_array.nr_entries == TEXT_POKE_ARRAY_MAX ||
+	    !text_poke_find_slot(addr, &pos)) {
 		smp_text_poke_batch_finish();
-	__smp_text_poke_batch_add(addr, opcode, len, emulate);
+		pos = 0;
+	}
+	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
 }
 
 /**

-- 
2.56.1


