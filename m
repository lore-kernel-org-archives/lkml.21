Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115655;
	b=kqmDg+HZ4WPz0RiEv+wFaX6pqhOKzWm5KeDcKV9dF94sJjWTF9mr9pGWbO2XW8A4+lFX
	 +l2Lj0BInb+slIE+Lv0XrTmjnLK74y1Lb9sJwBArWgvpYjrTA+UlMl969nkhJ6Mj54URF
	 4FVnBY+UfvbVGJI9P+jhV7PlpGo++lCTB7HX8Z0Qz1qZhY7O/Df3z/1SLs2PFq/y4HACG
	 aeJj5/g5Eqcn8nJo3i/0CLyHdecnS411J7MBD4eo8GUyQGSt8pM91moIB/esE0Riz+eN+
	 6PFWhjd03WlP7EnITKJrrx7y7IMQDQ4aj8C4BOSJ3sGZvt/SE6EqsizFd5gR6TueEaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	b=YzJBA8Nmkab3W6JULPvtD5O8QfyuRcq8GCvR8nsRxJxJXJT1Iq4gXbigUTUfdOvXqTYA
	 uELpuaZIUFEJ+D1RAZYYsopps/4EShk5sURG9iuIX5B86gKXqkfAQJL6jVWZf/S9YSZoJ
	 KiV+z5mQwGkgWKmsV/bZE00eL2sIGzapZkQB7AwcH4SrZPRdzZTl7k/PI4qe9+v/07Aje
	 I/C1TpfiFywHZBpYK0IVUgkOdBOYxBC3Xt4cNS3QqpihNoNJcBUReuVXCw1bzr6EsrCal
	 XcxZqpDoI3xFZ+cBKa2xhO3XAyqqDw+p2Rt1ctCJXYceZfqycPV1mNrdoQTOsAZYa/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JairZjJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37508606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JairZjJL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115654;
	b=OuWwVatRtuOL3xox601n5eaBQaZBG4oeNj4HjDdYit50b3acGGc4ub8j+6S5U3+yD05H
	 jaNwHIcR6FyKb/ziJD1fYiI7wJfdXv98MWNeThOm29xrG6eZvelnZ6VESgXP46Q57y5Sd
	 Nj7cRZMJgwHkV8jeSUm8UO/ymiQ2GCDX/lpbxJqBHmqeipVom5TOBQSCdvkG3Y35L9d2o
	 nLSmG9dNM0DjOMXd8Zasdno+hF65dyZmRiHiSEvP7/4N6os7d5keKDlkavzeUZBvrmzxG
	 eEulnNFSLocuwUIZoisXSiAqPHBfVoSDbuiasYYJ/IwB8E2xbUMEi+h0i2WA0c2D9dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	b=3iCmd6w06IEv+/RaXguwwWlqmrWWrBMGh0xNjPVgWYLstsrBz3x+SCXns7MgvB71XIa0
	 d3ykvlmqO6E2zTjcNs+WEBFuPdxS7rDeUbjJQljmZ2iXG5FzH3ulHHD/k/5X5xEYD0akf
	 oDEixAypFVN2C0V9wuiYa9GK6ressJJW5ygaWGz7kjwSl5LEdpm4abUgEB9xWnJWlgYzF
	 Ej0FjQbRbGqlI+XOe3LWMAOE0Za9T2st10AUsVURF7zcFTuAIGYd+BX6M2n6wyn9qUFnn
	 IzLRO+CrXOzU+B/d3yAVk3SLFwW11/PpkQ8uDnzm+HRklKmjEBZ/SKlMheERX+ucmfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8556C1F00936;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115654;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JairZjJLe4PsVAf5u/nnNsq5Auf43Egikimh0McDSU2qByPLED9MKE/nDQsXsiBGL
	 B+nqdrqqM3xg24MuHCcZVP0kf13HDb8qvzW3DcB3UhsK+bcJ0jROWc9mAS2TKoD4BY
	 nAhXXEadEcYRKPcAVb6YF4YVX3JWXmOPPIZPJIbE2E6qBdCrbLsQ4MEdSOiXgwkxhE
	 Rd5enUEcHEDT9UIuMBiKR0LY4gWbIjgPLfrf9EOqKX3fkezCO4JOtAUqh+Pi6Fvqar
	 esNL7fVNV0Um9fGZozxZgqFIcyisTTqTTVSSABpR1JuxhCIwdqyUYYvxmNPucSlKCY
	 UYWy4S0anlPmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FC73530FE;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:47:28 -0700
Subject: [PATCH v6 2/5] x86/jump_label: Sync
 arch_jump_label_transform_queue() with batch limit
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
Message-Id: <20261212-jump-batch-261128-v6-2-3c6a1664e80e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797115651; l=5116;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=C7M/BQUaf+etVcvpUQQn5o1cPsKnu0wBQS+Mtr4t5ds=;
 b=Cq6nSfRgm0X2xAEEau8r0bsK5WRICleRHW84D/0qCroFQgL/vQMNPFhFptGbx+fim8wzBqUGL
 inWSSibEx2sA9oNk4Yf5FODUcvuYl6w22mXOy/aqzIBCEmfTdTtnzzB
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

__jump_label_update() expects arch_jump_label_transform_queue() to
return false when the arch batch cannot accept another poke, so it can
apply the pending batch and start fresh. On x86,
arch_jump_label_transform_queue() currently calls
smp_text_poke_batch_add(), which silently flushes on full or duplicate
slots and unconditionally returns true.

In the next patch, jump_label adds its own 256-key producer queue
(jump_label_queue) feeding x86's 256-site consumer queue
(text_poke_array). When the consumer hits a boundary first (multi-site
keys or a duplicate address) and flushes silently without returning
false, jump_label_queue never sees the boundary, hits its own 256-key
limit out of phase mid-batch (causing extra flushes and IPIs), and
delays releasing -1 -> 1 on already-patched keys.

1. Split smp_text_poke_batch_try_add() out of smp_text_poke_batch_add(),
   returning false without flushing when text_poke_array is full or addr
   is already queued, and keep smp_text_poke_batch_add() as the
   auto-flushing wrapper for callers such as ftrace_replace_code().

2. Switch x86's arch_jump_label_transform_queue() from
   smp_text_poke_batch_add() to smp_text_poke_batch_try_add() and return
   its result so __jump_label_update() flushes and starts a fresh batch
   on boundary hits.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 arch/x86/include/asm/text-patching.h |  1 +
 arch/x86/kernel/alternative.c        | 37 ++++++++++++++++++++++++++++++------
 arch/x86/kernel/jump_label.c         |  6 ++++--
 3 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/text-patching.h b/arch/x86/include/asm/text-patching.h
index ea09381070e8..de43b5266867 100644
--- a/arch/x86/include/asm/text-patching.h
+++ b/arch/x86/include/asm/text-patching.h
@@ -41,6 +41,7 @@ extern void *text_poke_set(void *addr, int c, size_t len);
 extern int smp_text_poke_int3_handler(struct pt_regs *regs);
 extern void smp_text_poke_single(void *addr, const void *opcode, size_t len, const void *emulate);
 
+bool smp_text_poke_batch_try_add(void *addr, const void *opcode, size_t len, const void *emulate);
 extern void smp_text_poke_batch_add(void *addr, const void *opcode, size_t len, const void *emulate);
 extern void smp_text_poke_batch_finish(void);
 
diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
index c837678f379f..37bda9cadb69 100644
--- a/arch/x86/kernel/alternative.c
+++ b/arch/x86/kernel/alternative.c
@@ -3075,6 +3075,35 @@ static bool text_poke_find_slot(void *addr, int *pos)
 	return true;
 }
 
+/**
+ * smp_text_poke_batch_try_add() -- queue a batched live-kernel text poke
+ * @addr:	address to patch
+ * @opcode:	opcode of new instruction
+ * @len:	length to copy
+ * @emulate:	instruction to be emulated
+ *
+ * Queue a patching request in sorted position for execution on the next
+ * smp_text_poke_batch_finish() call without finish()ing an existing batch.
+ * The caller must hold @text_mutex.
+ *
+ * Return: true if queued, or false if the batch is full or @addr is already
+ * queued.
+ */
+bool __ref smp_text_poke_batch_try_add(void *addr, const void *opcode,
+				       size_t len, const void *emulate)
+{
+	int pos;
+
+	lockdep_assert_held(&text_mutex);
+
+	if (text_poke_array.nr_entries == TEXT_POKE_ARRAY_MAX ||
+	    !text_poke_find_slot(addr, &pos))
+		return false;
+
+	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
+	return true;
+}
+
 /**
  * smp_text_poke_batch_add() -- update instruction on live kernel on SMP, batched
  * @addr:	address to patch
@@ -3090,14 +3119,10 @@ static bool text_poke_find_slot(void *addr, int *pos)
  */
 void __ref smp_text_poke_batch_add(void *addr, const void *opcode, size_t len, const void *emulate)
 {
-	int pos = 0;
-
-	if (text_poke_array.nr_entries == TEXT_POKE_ARRAY_MAX ||
-	    !text_poke_find_slot(addr, &pos)) {
+	if (!smp_text_poke_batch_try_add(addr, opcode, len, emulate)) {
 		smp_text_poke_batch_finish();
-		pos = 0;
+		__smp_text_poke_batch_add(addr, opcode, len, emulate, 0);
 	}
-	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
 }
 
 /**
diff --git a/arch/x86/kernel/jump_label.c b/arch/x86/kernel/jump_label.c
index a7949a54a0ff..4a7daea5ce6e 100644
--- a/arch/x86/kernel/jump_label.c
+++ b/arch/x86/kernel/jump_label.c
@@ -124,6 +124,7 @@ bool arch_jump_label_transform_queue(struct jump_entry *entry,
 				     enum jump_label_type type)
 {
 	struct jump_label_patch jlp;
+	bool queued;
 
 	if (system_state == SYSTEM_BOOTING) {
 		/*
@@ -135,9 +136,10 @@ bool arch_jump_label_transform_queue(struct jump_entry *entry,
 
 	mutex_lock(&text_mutex);
 	jlp = __jump_label_patch(entry, type);
-	smp_text_poke_batch_add((void *)jump_entry_code(entry), jlp.code, jlp.size, NULL);
+	queued = smp_text_poke_batch_try_add((void *)jump_entry_code(entry),
+					     jlp.code, jlp.size, NULL);
 	mutex_unlock(&text_mutex);
-	return true;
+	return queued;
 }
 
 void arch_jump_label_transform_apply(void)

-- 
2.56.1


