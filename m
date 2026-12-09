Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777263;
	b=onDfwtX5XsmDDDR/nggkrY6MmB/ohoXq1YEQ51TwMLomanrGLrtt92tb6TR6HeA6vkkc
	 SRAB4nAV8SoB1+wYT3UW2qlx65VzBQa+qS9Gt0y+X8CmADe4Bio2hW9nbnbcuKiOMRR8V
	 5aN8R4AENJyLCKmmUpKbKiD1empdlwp0F92MkpnK4Q33zCIuyOkxKGi9BI+Yurus0zSDy
	 dyxkiYurnlZRqhJAJKeNt5N9spXf03opKtOFUDhO4XwbxPubU3P89L65YgGi6NejmrHpK
	 3zDX7V1qtL3h/wKLnpEoB9BpXbCSj5foNa7jnx5DY6n34eDLz1OmTOUOpLq04ZAJYmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E7O7+Dw9BUrBa9fH5LEQt7CM2wC/muHRtG6BJJIfC7o=;
	b=d2cfs8e6h3eoEfFkQhZu/sAGsfrI865xfZbDpVIg3rXrKSlO77PwbxEouiu8wLdwoY3g
	 zHn0rpm2FOYbBDR0UPSbJvCgIcuPSla6UoPg7nXDch5QU3WUpLu/oBI1jN4xcLCFw1zf+
	 zkdcfnZPEQO8zSCyUHd4mNn5XiUsrGQvnrUnaHfBZPoFV1AB2ED/jf0b/UHTgsoEUrdsc
	 obpr2skT/rdWZPCxskIuGOrzionIXPsmWdbvgQubUqqSuq3gVFxp7pXhltVgMLdrkVKU6
	 rJTbF/xiiEA8JJXiEcOXeAghLClKG7yhj6iuASiBB6skv5vtZbhiBuHYTwqwMpHHH4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0OYT6BZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD9B606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0OYT6BZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796777262;
	b=TZ6cRtGxQpOvklBuyfGYL58pl9Wz7+L1VGaLhY1FD6T8N7vYyq3iSCvfmeUzJNRfY4Dv
	 z5tHc9gkVmPRfl6RgFHklFpi8p1NsPdBEPhOLL5WxcwkoYBlKWdUkXVP8Clc7hAyWl9Lu
	 roh09DmZvPl3JDKkM6X/w6vJK3qMpimhehlNnUclSw18TXkkA1JBkt5zRWeechq37KJ6y
	 xIpwYi6YHZrQ6zdpGJY03S7xME87WDs6120dgUGTAteR6gjvDrxUVEInu4/jFGyK+90n+
	 YjVk381Vqd3/Bc1AuHo6ejIJL/ZOVobUvfuBjCFHQBqXdeVOqsHV81KiKAM7OY2y3NA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796777262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E7O7+Dw9BUrBa9fH5LEQt7CM2wC/muHRtG6BJJIfC7o=;
	b=xcmX5V9he1WrVRl6HsDn7+EU0NrVzXkEbWo+UK2JaAsj7teBHUH2UlnI1t3Dq6s8ccm7
	 OLVJbZEw1yxkWpm6412poGj8cSOkHy5eqod8bokiC8aq8utjRLGYR03/FtDQV2Jwkl1Da
	 E/LKJpCe2eHtuL9/rfcbJVDkL+Ur7D79WV6S7gt9REGhvnnVstoZxgOMwEuvnSa3JG3H3
	 gS1kTkPhPZikkwBCtrKxN3+TqLML5sDAToogmUwQQOmwOlojXN4O5/BVEGTRQ4WnVDzXV
	 c3r4N8H/G0TVjG5C+HDtQu7UXcJWLBitP5Pqf4sXTcyKvpetXVtenkxeOXg1OpZxvAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC6551F00936;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777262;
	bh=E7O7+Dw9BUrBa9fH5LEQt7CM2wC/muHRtG6BJJIfC7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N0OYT6BZhd8bJKf96aHVTJIECwGIJEW5KNVK31B26Tn3D01/jQlE/CYNYs43a8dGw
	 15TAn07gWc4MDqK+A3Y/9eWQ1SYGFx7upUhtna9utz/qWwT+XRwCZmdM6SbqFcRvOz
	 gL/YNsrRov8g2xu73j1nSrzPMiJj+Ly1CRVoDZ15esPnsM0IyyWygpRRaWdflRhW+f
	 2L6N4xNRa2TXC6jurC9hZhTGFAssohoEIzNiomZoefdr18ov+jQII+GVgv/4v7F4cZ
	 y293IerpEGy6dh4+U6Jnr02IPzbGeXA11EOrO3SJ5Yyx38jVZHzuSTeJusSLHJ+SrC
	 MyGi8TdaDGw3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34E265164A;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 17:47:30 -0700
Subject: [PATCH v4 2/5] x86/jump_label: Sync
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
Message-Id: <20261208-jump-batch-261128-v4-2-8ed8e73f9dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796777259; l=5035;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=NkmtfrphN4A2OG58Mbnc19ga2Of8vLIbkdCfLBbiv3M=;
 b=ukDDusQECj52Y3/3jLx05EDqP+/TLPsuAtGs5jUwUyY50kbeuoXvJO/QYw6S7dm/HEYbJm+vb
 iAPyyFqwD1LCkSrMVb0y0feJxNfrj8E1uFDHYdYoI4u9xOIg2Laadnv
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
 arch/x86/kernel/alternative.c        | 34 ++++++++++++++++++++++++++++------
 arch/x86/kernel/jump_label.c         |  6 ++++--
 3 files changed, 33 insertions(+), 8 deletions(-)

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
index c837678f379f..034a9f1d8568 100644
--- a/arch/x86/kernel/alternative.c
+++ b/arch/x86/kernel/alternative.c
@@ -3075,6 +3075,32 @@ static bool text_poke_find_slot(void *addr, int *pos)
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
+ *
+ * Return: true if queued, or false if the batch is full or @addr is already
+ * queued.
+ */
+bool __ref smp_text_poke_batch_try_add(void *addr, const void *opcode,
+				       size_t len, const void *emulate)
+{
+	int pos;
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
@@ -3090,14 +3116,10 @@ static bool text_poke_find_slot(void *addr, int *pos)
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


