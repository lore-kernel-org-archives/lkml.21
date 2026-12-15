Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326013;
	b=G95XtNQQRv65J3sNwq9CyuMoqOkFkxndQ6gJ5DDMtJCa+EhOBEFn4LPtggmVhS0u2AOY
	 vud4Zl6ZOoB3vJvmJT5CGCFWlf3o+wk7YAbQIwnxTwSBSc4jFNiJThIywqaY132sqRNFX
	 qD9aK2e3cUpxzgkxiPPs5W6QSWQZTYBfJ1/7SC3ulDxHl5rzuZeLhK/sHLFan4+pJBF3u
	 ba/06aMLgsuXWNGBHDQa8PdHldeTZdU15e3NvwXe1CRKFKwSCYQuDLQPjo9poFIwChD2b
	 KlO1Rw8qsg4L+sbxoAyUQGj8F8a0aJ6Z5V4fJ60tq8tyT4hG+l++luzWtIbgbU1aPyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326013;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=he3/yFRTtYX5MpHry716fRr98efUv7TFQ0WV2XG+xqY=;
	b=mNL78jXvBnTTGrKP8vmFrHrpDvj/Fop3VisCNS5ycIObk9NAEo7EurW/RcHoKMBhmUbB
	 JV/aPA5SoG+lL/3ZegIJjbGBk2MlWLnX7qiTdvAlmS6l1iearMIsPk8R7aiwipS229Zlg
	 oNBQ1/Y7BnqH7ZACcrrB2lPwv+K+IOKI7aAehSuFNSEQ207hHcXEW3vbPcxGJaBUmxQHM
	 6/vllZLKpYXm/wMAbWQ81eFsvYlZG5oMIpktbWicuwMQsCK0fvVASSngxbeda7HYfkGbM
	 4Hvjt+mxoLrx9QmiqUm3AjZLW88BiFanZ5b4cTGQIEf6dGw3QwFnLYyRmAbzoq++ffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="rgPz+T/j";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zSawRTnh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A124B606A321;
	Tue, 15 Dec 2026 09:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A124B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rgPz+T/j;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zSawRTnh
Date: Tue, 15 Dec 2026 09:13:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326004;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=he3/yFRTtYX5MpHry716fRr98efUv7TFQ0WV2XG+xqY=;
	b=rgPz+T/jDxi+8Fd/5SwDjyN5YSe4lzCxKX3ectbf4OaxN0u/NbZX4f88aEtKSi2gEh83TY
	9wuVZKGkQdQ9RE4s6sc9I5pXlJX+krYFnT4aI6oH4RDfwNKQ9TKR7PGYzeH4ityySB4Stb
	f1iioN5UXKxeWZXOdQ/GSJQ4AbrsFi639t1V53mACt5Aw2fMpNJMt3acJXxA6NQu7ro3Av
	FdgzrZY0GYehAbD5s5YemJJj1L0ekOjiNfMWWuEz/IIMGMMZt/sShdXQGTp4SepzduGgDc
	G7nat6lgKZuSV/Vgvy878pvee3apuOdRb+P6CStkm8JArG30gmL4+mJ472hxkQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326004;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=he3/yFRTtYX5MpHry716fRr98efUv7TFQ0WV2XG+xqY=;
	b=zSawRTnhvWv9z0mFXwgAnU7osXH20OPws95ezpQMxNijabZk6FyrNy8rqYzw9ZSsBM8YIF
	kqiBzbwiFLANUMCg==
From: "tip-bot2 for Jim Cromie" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] x86/jump_label: Sync
 arch_jump_label_transform_queue() with batch limit
Cc: Jim Cromie <jim.cromie@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212-jump-batch-261128-v6-2-3c6a1664e80e@gmail.com>
References: <20261212-jump-batch-261128-v6-2-3c6a1664e80e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600391.3375513.6125679358189863023.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     4c9b06c05c84fdf413249e90a687a604a0508af6
Gitweb:        https://git.kernel.org/tip/4c9b06c05c84fdf413249e90a687a604a05=
08af6
Author:        Jim Cromie <jim.cromie@gmail.com>
AuthorDate:    Sat, 12 Dec 2026 15:47:28 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:04 +01:00

x86/jump_label: Sync arch_jump_label_transform_queue() with batch limit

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
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261212-jump-batch-261128-v6-2-3c6a1664e80e@g=
mail.com
---
 arch/x86/include/asm/text-patching.h |  1 +-
 arch/x86/kernel/alternative.c        | 37 ++++++++++++++++++++++-----
 arch/x86/kernel/jump_label.c         |  6 ++--
 3 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/text-patching.h b/arch/x86/include/asm/text=
-patching.h
index ea09381..de43b52 100644
--- a/arch/x86/include/asm/text-patching.h
+++ b/arch/x86/include/asm/text-patching.h
@@ -41,6 +41,7 @@ extern void *text_poke_set(void *addr, int c, size_t len);
 extern int smp_text_poke_int3_handler(struct pt_regs *regs);
 extern void smp_text_poke_single(void *addr, const void *opcode, size_t len,=
 const void *emulate);
=20
+bool smp_text_poke_batch_try_add(void *addr, const void *opcode, size_t len,=
 const void *emulate);
 extern void smp_text_poke_batch_add(void *addr, const void *opcode, size_t l=
en, const void *emulate);
 extern void smp_text_poke_batch_finish(void);
=20
diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
index c837678..37bda9c 100644
--- a/arch/x86/kernel/alternative.c
+++ b/arch/x86/kernel/alternative.c
@@ -3076,6 +3076,35 @@ static bool text_poke_find_slot(void *addr, int *pos)
 }
=20
 /**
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
+	if (text_poke_array.nr_entries =3D=3D TEXT_POKE_ARRAY_MAX ||
+	    !text_poke_find_slot(addr, &pos))
+		return false;
+
+	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
+	return true;
+}
+
+/**
  * smp_text_poke_batch_add() -- update instruction on live kernel on SMP, ba=
tched
  * @addr:	address to patch
  * @opcode:	opcode of new instruction
@@ -3090,14 +3119,10 @@ static bool text_poke_find_slot(void *addr, int *pos)
  */
 void __ref smp_text_poke_batch_add(void *addr, const void *opcode, size_t le=
n, const void *emulate)
 {
-	int pos =3D 0;
-
-	if (text_poke_array.nr_entries =3D=3D TEXT_POKE_ARRAY_MAX ||
-	    !text_poke_find_slot(addr, &pos)) {
+	if (!smp_text_poke_batch_try_add(addr, opcode, len, emulate)) {
 		smp_text_poke_batch_finish();
-		pos =3D 0;
+		__smp_text_poke_batch_add(addr, opcode, len, emulate, 0);
 	}
-	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
 }
=20
 /**
diff --git a/arch/x86/kernel/jump_label.c b/arch/x86/kernel/jump_label.c
index a7949a5..4a7daea 100644
--- a/arch/x86/kernel/jump_label.c
+++ b/arch/x86/kernel/jump_label.c
@@ -124,6 +124,7 @@ bool arch_jump_label_transform_queue(struct jump_entry *e=
ntry,
 				     enum jump_label_type type)
 {
 	struct jump_label_patch jlp;
+	bool queued;
=20
 	if (system_state =3D=3D SYSTEM_BOOTING) {
 		/*
@@ -135,9 +136,10 @@ bool arch_jump_label_transform_queue(struct jump_entry *=
entry,
=20
 	mutex_lock(&text_mutex);
 	jlp =3D __jump_label_patch(entry, type);
-	smp_text_poke_batch_add((void *)jump_entry_code(entry), jlp.code, jlp.size,=
 NULL);
+	queued =3D smp_text_poke_batch_try_add((void *)jump_entry_code(entry),
+					     jlp.code, jlp.size, NULL);
 	mutex_unlock(&text_mutex);
-	return true;
+	return queued;
 }
=20
 void arch_jump_label_transform_apply(void)
