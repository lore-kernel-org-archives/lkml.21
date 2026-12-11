Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008830;
	b=gYISH7alWJwTaGtm99S/d1bC6LkBhX5SB57D2Xm4UOE+bY9f/uvVEngB4OOUnh2N3gDP
	 JndR+rAKyMxdN8F8IzGGMvzZL+YvFuNJ/Yy+8OjLqGWUJIneUhkRIvdfbLXHjbihCXDkm
	 tzWPqcgION5XIJOq0XdGir0iQ34od3Rb2vUmlwq3v6INL5XsEOBWfXN+rnYBuUUQtkVcZ
	 uNTLouTqF+khxdVzMInGlJ3DEdD0W1prT9nyr8KJPlVdAHWIM9DOybB4V1woZ/yE4g3QU
	 Il2uxTlBYzorMn0FWTe4DIoFsLZrqRuKgY9e6dDMD8IVw+gQixRHgXGeIVv5OA96gtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008830;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	b=Z98XZQ/r4V/I0HsreJCIEMCay+nG9r9T8E3mgj7AafrLXNou4DPWNRtH0SPrXf5ozlqA
	 pO4jDPzF9mM5qmHwsG4TE7gEgO7aHG4bkJVecQC1eNVbDQwhhq9DUWzTfOrF+Lcih6E55
	 8s2yMY8p+b/hjIY0P/F5i/w28qdKjGKgM3clsJGkyvnzhMJhVifp68NG24cSgaFhF6k1F
	 D0Xh35Mvdz/vfVIl0bcO30NZGgzdDnW4zS+3mHhUdh89wubw0vWCsEZBbeUad2lE+5uNX
	 +7hE6JIaJij1JF0ALYNmVOtpy2x91n+2dtipiE9kifllH/hVKQf+bwTawc9LwGaDodw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khfkr6vl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D000606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khfkr6vl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008830;
	b=wvzsHYEVaabbRLhOo8baB+1SY53ltKF0xWfToPnQHtrRXmTGMxfVPrSMVhxK9Ow/Yv1m
	 PHLXuFTC+rSgz2UvunyFXqwVV6jWzeOh10bAi8/DOolqYtl9xvnw9aYGvOapBHED09UPT
	 obpjpL014oKcpiXT9LLlonMlRjfmQ1NXxbgXYstdfV7nBL3DNg4rOijWnWBjvdE5Ae+lo
	 edgaxMcy7PuQxQyn7TqVBEq/ffG0ko06ZRsoZxlkZ0dHshB6ThBsowyr8Nr5gAY4Wn35x
	 By+ieBqpEXEADhoxQCiBEPGI2gFAGMsKZ0AevBI7ZoU/9DQ708CANFzmL1R4ln8qMAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008830;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	b=DzXeuGz3moiq7SYVBj2J1QBE/UuoDcgM3Y3lajfHct+oYuty+UGwLEJbtR9P5goB2K6C
	 O2jJCNCKR2Git/GXqt7x+n5+6vJIPzG9WaAg9PrhYMMJ327Pol6d5+n86OQRPqDbG7Z6Y
	 u3mC2qnHpkyZE1Z8t86VHBUKNWp49DFf5ZX0+M+q3/VFRCXtJTBEeqO8z+saHkHVepnF3
	 jlffGDYL8EyY/TcXyIzgSUHUpWulooANuUqbdclBBvhTdwJjUEwz2lLPy4FQ1W+KR9O9b
	 I4lBNWPzVk+hmMTk3NVsn5qlL6erRaau7onLXXXRNKttcoOB1vvgObh4aXyg/cwk/Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C93771F01564;
	Fri, 11 Dec 2026 17:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008830;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=khfkr6vlsiIst/PUJcKVf/n7+SREoekN9RMXIC8szyJQ0G+ihKie1ovIOOvfrXaQo
	 EDN7CdbEODldoij8XJDoJifR3tivP9pflp4fsTyOiszyKAGQf7Lz1ZtcZ8/NOug+bX
	 47leEszV09+dk+ELtb+Ao2QZT2M1FnTYpj+EE+UjfL7haIqtdc2biopQ5EY0H99NVZ
	 Jv9+Xb4EYarrgslweUmRn08L1IDuGk748iuXU7dK3AYxWrVIgdjvpd/ht6FivntnTZ
	 RoIHheu1Pj6XAbs20yGcjK9CIdS7gHFf0q8jHnMp0pFu5PalMAVExTpFtRxuvje7t2
	 qyL8rFJWbptXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 569995291F;
	Fri, 11 Dec 2026 17:07:08 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:06:53 -0700
Subject: [PATCH v5 1/5] x86/alternatives: Keep text-poke batch sorted on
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
Message-Id: <20261211-jump-batch-261128-v5-1-7a54acde2ffa@gmail.com>
References: <20261211-jump-batch-261128-v5-0-7a54acde2ffa@gmail.com>
In-Reply-To: <20261211-jump-batch-261128-v5-0-7a54acde2ffa@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jim Cromie <jim.cromie@gmail.com>
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008827; l=5584;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=cJEbGVbcODj80f5TZTKlfa1fok+enWEDUqyxx5B5vWk=;
 b=b0lXDSWdRTExV6BeIyRD7xFlFqY7UiT1j6y2vE235ukmbZKzaIAQOUS2gMelLt7bzxkCiPZp4
 peeyWDcKJuWCxM4kU9t9hidJabn16Z/Enm0O49/ObqRyg4TbXiTpg3x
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

ftrace calls smp_text_poke_batch_add() to add its poke-items in address
order, so it fills text_poke_array before smp_text_poke_batch_finish()
applies them to kernel text -- amortizing the IPIs across the entire
set of sites.  So currently smp_text_poke_batch_add() is simple: it
calls smp_text_poke_batch_finish() early whenever a new address is
lower than the tail entry (or the array is full).

This breaks down for dyndbg: it walks callsites in descriptor order,
whose patch addresses are only ~48% monotonic (compiler & linker
dependent).  Once jump_label defers arch_jump_label_transform_apply()
across the batched keys, smp_text_poke_batch_add() would still apply
every ~1.93 items on average instead of filling all 256 slots.  We can
do better.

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


