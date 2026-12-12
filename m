Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115654;
	b=N6Wz+vdjwrUkI1KjqFxmMgtA5B3B1QU9czJ569NYchHbG0eR0mMsruemCzJXS9hc/4bv
	 UsqjU0WDRbk1olAFt27/z26mI7uYU5qhEB1zDKJlIorO85sTdSDdSYkEiE+99bj1MADPE
	 iVxlv+r1WpSYfW4ZCnDBrrKb9nGD/aHEw2Iedndct47yOD8vAe+ZmdiP098bGvQgpl3aC
	 c+JEEXT4RTVa8/4k719A9o4f5BKRjakVj26bN8sibwmEesxyXViWgK2fljb+6Y8DAIO8y
	 D/WWzMf4mnZYn3RTZTaDVUUcqKC8hBeppFzcy9awJNlsYnCxMVKPuRq296mtWSw+BZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115654;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	b=ITWptxlqLxUKVdzSrMAdMR3BQ1Q9rWUusA1PpQCNzME++8nEwrwMB4337EY7012ZH1ei
	 L5czzhbOhpIBUQ39/C0P1VNsFZfLc2007Pjsji8Ss6yD31V889VxGlOyYWZrcpaApm/7b
	 tXSmipNlvIddaPnMShZ+X7wCkVYiwdnGhzETZ0HV8k3qFI1faJH446O7VyTwWf/PE1ES5
	 +UbJXaoG9fH6vOjmYWRzrX8KzKP5J4kQCXsk46nTtbEKxQe8WgT4MS2Pmnlc0b/1OTwnv
	 YEruPKA/7GuOZcnojyCk1yPq7y4++FWF27DcEqdva7rWPZoCi8HhgMv6MQJIDCr0N7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fg/gYOMz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F23A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/gYOMz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115654;
	b=mguXkZDw0nYouul44ekWZfivYoYMtwaaepqr5FOKgwz+2Okt4IceLXLShb9MaKXDzFXR
	 zPeVgUuGRNkhCbjpEbEvL9Qoy1y7clT7DZbDTY5dzq0S2ebgJHcO8BBQFKj/OPnt1CU6V
	 WqzhlgKeqRGHOULtVAZbvlmNOS5tdReI0+2nHwI+MhBawFxFEbh5/x+iIixXjy5Zo/ApA
	 UsfQne+yEXPALTgCmW3IndxDsHGdlLOt+X9F8Vm+MsfeTUzr0kwIWpovdILD4RupFpxVC
	 qePYpc2Mv2pr4jbeBjKjx+AKt9yKXAoPM8xPQ5UmsQe3cLKigOfYD5wz+3zAjjBE48w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	b=yP2B6ebAG2Gzzyypq7TfMDySejNhIDNeZVaMXfazT2mPUezLZUcut9JxnaI27phdJmoo
	 0QSxm60YrTysso2JHZNNgwYHAvlb8PTKbUz1gcDamHt5+fMJIj6J9uBpMUK2hhu9oS9Le
	 RMjtOBACmoH7qX3PbqmrsjXfkwnOiORWiipbVGSJu3DVc9Vmy5Pj6kDhn//huUkMK2ztS
	 W5EqA3MZJw3PtR7oeRKGYLiaRuBP1FuqtLRvR9mjP1ZbvrJwnWZbB+1jxqi3i7pHBWW6B
	 2tqH9s+uz0rFoY6BlAanNAszoIziOmL+1nefjpSGZXjVJ+4oqaWPi3Y8MqGZH7a4w/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FE541F01562;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115653;
	bh=RRLKtm0+ixBCGnaZ5qHj7dayARymbwlCm9nFOr+xyf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fg/gYOMzBZgwZJ2QPhwWosP9Ju3kl6sJahc1jTfucrRVYHxqXzbbBPrW3NE6449ED
	 liy4zrO4HopZBx+x1BTJx+pNXw2TGyDMYri9/5ayOlCCMvXYg1/WHKePR81qt/O0oG
	 FilSL28uNdAF8T3kj6hVNfcV3CZrKtesvKydzexICDboDHKh05KONQph0XopysJgei
	 9bkmwYnQaO6CnlxEpGgd5hvSB9UA2mttxkZDQI2fsVT+gF4PMsSXjVtT5kJiVCYeYk
	 iDAg166vLeo4ByzyBhbI1qhYijWA2888qYVc3eINF3Lz0M5fiJnQwKmSt+jQ6ArpYG
	 bBjJgrItZbpQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0244530F7;
	Sat, 12 Dec 2026 22:47:32 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:47:27 -0700
Subject: [PATCH v6 1/5] x86/alternatives: Keep text-poke batch sorted on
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
Message-Id: <20261212-jump-batch-261128-v6-1-3c6a1664e80e@gmail.com>
References: <20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com>
In-Reply-To: <20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797115651; l=5584;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=cJEbGVbcODj80f5TZTKlfa1fok+enWEDUqyxx5B5vWk=;
 b=1ZoINlejkMfYzkG07C2eht1Ti+278RCHdXIpuKArIANlQWmwEc7h28beIc7sT6yURRX4RXb34
 CJWiDi6L6tvDfTTM3bBGtgOJEregtpTJgACzX/tBEKlrhAXkWxjORKK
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


