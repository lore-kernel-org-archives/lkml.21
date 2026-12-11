Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008831;
	b=1HCHPIUBlp+lbV7Wi0UiB0i0uieTTV4qifZ9WbWeqU/ONpU+xi+Q6It9hMHEG+9ILVLS
	 VIJajCWlDeMulRIKWpmNVTEf5n07W6Iy7vJ5OfecAY9O4628d164yBNk7e2tSC/NWTLLl
	 c6t6IvhGS6A64bW7/HDcee940f0v0RzAemQKm/iRBPtt0ZSKFnFVp/k3xJZ1+pfj7r9B2
	 MgQTylr08nXuy4conjj7cPBp1TSHxyTaQm/rCO+lon49xmrL2nIwiV3oBUByYnTHJdMj2
	 Qbsfyg9ppYWhk/V7t3SZLSB+PN6LodwGwgigm87QIskpWr9+pmEffW2yaCtyEJaDtbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008831;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	b=szziltdBeFqr7xhG8uneS0E5oC25xsx6JGTlrtcpxWmwWJCoTANvqQgc24edgovKAoLD
	 Iau2vTZSfdWYe2hXHAMuuP3LBtlRfDKNOstPMxslid6Axp9V0v9czjiJ7RZVjZM/SWMoE
	 1QsPAj3NuDXdOHrpa7OoRRKCqA7O2tJtzbuVO8DKEgXqZNbTy3QPMk5ZUQUvBLp0xWaDl
	 LHspNqMFwPjIiQH5UbIDjY+Az2wuz4+BIML4ODBJqi84gcbq24MgDwLCZcVy9o4/MbtB9
	 sZweBh77qoHAR/YAVuFgtssrtlwVGRSpd9+mFKaa22ecbrDOiOS6CDpfYvAighiOctg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPfcHQ+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA98606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPfcHQ+X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008831;
	b=13uvUTvh2pCxCEJH+Z34MSg7xdAlr+iqGM2tb83leowkW7Cjyfm6w7yIE54t7Ief2lUx
	 4GN1cUiDOhlMz4pA4LM+ZbOGct0SE9cmF0pTPk+gc2ApJO0gBn76t3A6F9HfmXOVEkgWA
	 i6/V4HbAd4PyujwwU81V9mDFBhH4S10ER4OhpUCRrdofBKTMAX5Fweal8QNpwmCj0zG/I
	 jJsrynz6EHV3/W6y7UxBH36m2DGegDNQvY5EwVgAJkgekz4EQGaDLFNeZzWc88lUHjHcK
	 QTliR2lvDViKlnV6uGre8ziy9pvdHD4a+IEdMdG618bEXArqaF0pfxXuXPK5r6GdQzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008831;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	b=D6dChg+5WiP59n0M65tq9VDJw2O+NqUdYcsspM5eUapxM5naEQXBfOyj2Se5NjLKsuoC
	 9m/P3vDI0hHZr2wypE7Hzudla42NTuwip2zozvKzpgLEjmnp9mRRBW0O1B+U5nYKbcQ4g
	 idt5Rk57CtfTFRf227hE//v9yrcN/JhegNvRApw/DIGfOCa3NBFxJoEMEtO5H6/cvyoVT
	 QON0A99iM1NELCW+4cNsrf4bn1N36bSmsrjPZeqgzXLrL17CAMtzNnqsnveD4RzGmPOlT
	 78DdbnAcEvsx6IEDPXWInkqhAmCcV1PWuEFNMwgzUH7M30wuUJOofjGByZvTuRCGHZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 067B01F01565;
	Fri, 11 Dec 2026 17:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008831;
	bh=dfEXxU/rf478yw5hz4NUqdhVcm2Vzp/QgKhoNtqwmQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JPfcHQ+XXKmjgchEbOCtlk6erYMnANTCAo/VQxitDV29S9Z1qqVioGzcejFb+AtFz
	 Odp6ziKZktz93+XHbB99JQXwlxCulzlpGpvcYSOC596QzIjvZnGRmT20mUDY8W+TMn
	 0LXC5NBfWZ0YHV4DUgNxaSED4bPSj8WeGRncxBr6dO/GzadsD73Zl9F4jyGfCsZqml
	 LKogfyMcJ95y57Prqf4pGFIte0MGLiXCnYAbQlw8/9VOrCgOGS9Y+Ztn546i5RjrVU
	 KvKFNjVsJ2TUevPj3ErwrHVnA/G5UFFimB7JJnjhsZzmxfZ5cz8BnLMgm2t3kiTxip
	 ppGCfP4VTGXaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87A8952923;
	Fri, 11 Dec 2026 17:07:08 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:06:54 -0700
Subject: [PATCH v5 2/5] x86/jump_label: Sync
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
Message-Id: <20261211-jump-batch-261128-v5-2-7a54acde2ffa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008827; l=5116;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=C7M/BQUaf+etVcvpUQQn5o1cPsKnu0wBQS+Mtr4t5ds=;
 b=x9ROk5V/s6OID2SqyseS7PEON0B2Zar6DcDB3+xLGfVhBo2nZsoRcmfNwlLRFHD7gStdMfxph
 fOoE2pMKBwPAh/A8j64ug776dYaRhmx/glKGRGZH6Ezdux5+OUMIUXv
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


