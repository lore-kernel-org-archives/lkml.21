Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326014;
	b=npXBSXltiIgKFUJpox+0sZHVTDvl4EZdNctN4/NaAd/mhUmM8YWnbZ0oHkOGupRu+vDn
	 94UWmMDveOUbHqeT9Q8dKI8R4WjD1LeIcb5yA4boTdEP8IxKVa+Tkg/KcA/tqayA3A8Em
	 jwLY6AGO7A/P3v6OSPSfE+HW7QIQFo/4qvG5pGXYf3N8+mmhI+ArDcCc9vOr2ZuukyOnF
	 9Rtcdxa39M8Icegtby4jH8pfToaSscwvnput3CCu7Qb9QTtTzD+kgVAn7CDkAWcSDMH/T
	 /RVui3jUnGJP5dHpHxd8AaDi8FowxO5OmTvfTT/j6cVhH9n+EZsOie/emsQGCP89UKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326014;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JXErPQZTGrb4cNyDoQ4/d9nnxKxIx7nlcbZh+K8g2OY=;
	b=dtCsNurhglCpjl4noZAPobNNl9wK2IoCn0/duE+QDlAoWUHgLXzzn0JtjsL4SjY8LGDz
	 aRUWLW8xBudTVHNuJHkQKVtDNED+v+zd1qJBZT46RzOMPZRcs620OJ4JrBgxYmWI3u+hH
	 7JmRL1Zz6q/Vp35+FctEFQNWfeVJlgdgLkAdZSQTcB4FjEgHlWuJvu1wQqG9XuyhjgtzN
	 yiCz8LP0N46j6zgzKFHJknKZ/kZEs1caC35IlCbZufRnpDZYF46CExRQISf1kFK3OK6Bz
	 7MSAQgR1xkKtyv1Hu63UEFHMwc/rfZHDsIkkNrrkDKWv6n+kS4Zh7mT0Wji1V6p8VeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nExLhVpw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=haxoBo5c;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12E4606A324;
	Tue, 15 Dec 2026 09:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12E4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nExLhVpw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=haxoBo5c
Date: Tue, 15 Dec 2026 09:13:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326004;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXErPQZTGrb4cNyDoQ4/d9nnxKxIx7nlcbZh+K8g2OY=;
	b=nExLhVpw1DzepeSGVZcBmxxJQLhC65JItpcIlIDW81tBjKcjMiMRFdJfvPL5NHPCkdFDbZ
	KjUSidoDYmEkXUGwgRbi8G//JYWaktoZdIP8zxUDvdpgbj4EM75pSy/g13fFY+oixnOxUH
	rGq8FvZo9u+vnF+iSrnZVJmMMq8z73H9ffDth7o97/3SFWKmIOTfFwC/lB3FbByWLib8UQ
	S33PeLlr9W3vkrjIwqbd6V12ecynU50fwe7bU78/8iI9y1htfKvsYCuTDJyVnQyVhx4CGV
	lCYa4rCZLE/JYAGR2g8W0WDs4hBilABPvmpL19Dhfjm/bbYoBghvyacpCj4CZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326004;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXErPQZTGrb4cNyDoQ4/d9nnxKxIx7nlcbZh+K8g2OY=;
	b=haxoBo5cohGwf5NTWqoo5C0og14Hb8+rODaTigWUNAXiRBsLv9kQDXa7TDGFYiFrNpHOMn
	A9ZyPI/omMycR2Bg==
From: "tip-bot2 for Jim Cromie" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: locking/core] x86/alternatives: Keep text-poke batch sorted on insert
Cc: Jim Cromie <jim.cromie@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212-jump-batch-261128-v6-1-3c6a1664e80e@gmail.com>
References: <20261212-jump-batch-261128-v6-1-3c6a1664e80e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600409.3375513.16995230116050384573.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     5b480997cabb9a192f1cfa0f0704efa92b4775c1
Gitweb:        https://git.kernel.org/tip/5b480997cabb9a192f1cfa0f0704efa92b4=
775c1
Author:        Jim Cromie <jim.cromie@gmail.com>
AuthorDate:    Sat, 12 Dec 2026 15:47:27 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:04 +01:00

x86/alternatives: Keep text-poke batch sorted on insert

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
bug where addr =3D=3D tail passed the old check. It keeps the one
comparison tail-append fast path when vec[] is empty or addr exceeds
the last entry, otherwise binary-searches vec[] for &pos, and returns
true.

In smp_text_poke_batch_add(), if the batch is full or
text_poke_find_slot() returns false, flush via
smp_text_poke_batch_finish() and reset pos =3D 0. Then pass pos to
__smp_text_poke_batch_add(), which memmove()s trailing entries up when
pos < nr_entries before inserting at pos.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261212-jump-batch-261128-v6-1-3c6a1664e80e@g=
mail.com
---
 arch/x86/kernel/alternative.c | 57 ++++++++++++++++++++++++----------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
index efbc11f..c837678 100644
--- a/arch/x86/kernel/alternative.c
+++ b/arch/x86/kernel/alternative.c
@@ -2955,13 +2955,17 @@ void smp_text_poke_batch_finish(void)
 	text_poke_array.nr_entries =3D 0;
 }
=20
-static void __smp_text_poke_batch_add(void *addr, const void *opcode, size_t=
 len, const void *emulate)
+static void __smp_text_poke_batch_add(void *addr, const void *opcode, size_t=
 len, const void *emulate, int pos)
 {
 	struct smp_text_poke_loc *tpl;
 	struct insn insn;
 	int ret, i =3D 0;
=20
-	tpl =3D &text_poke_array.vec[text_poke_array.nr_entries++];
+	tpl =3D &text_poke_array.vec[pos];
+	if (pos < text_poke_array.nr_entries)
+		memmove(tpl + 1, tpl,
+			(text_poke_array.nr_entries - pos) * sizeof(*tpl));
+	text_poke_array.nr_entries++;
=20
 	if (len =3D=3D 6)
 		i =3D 1;
@@ -3032,26 +3036,42 @@ static void __smp_text_poke_batch_add(void *addr, con=
st void *opcode, size_t len
 	}
 }
=20
-/*
- * We hard rely on the text_poke_array.vec being ordered; ensure this is so =
by flushing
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
+	int nr =3D text_poke_array.nr_entries;
+	int lo =3D 0, hi =3D nr;
+
 	WARN_ON_ONCE(!addr);
=20
-	if (!text_poke_array.nr_entries)
+	*pos =3D nr;
+	if (!nr || addr > text_poke_addr(&text_poke_array.vec[nr - 1]))
 		return true;
=20
-	/*
-	 * If the last current entry's address is higher than the
-	 * new entry's address we'd like to add, then ordering
-	 * is violated and we must first flush all pending patching
-	 * requests:
-	 */
-	if (text_poke_addr(text_poke_array.vec + text_poke_array.nr_entries-1) > ad=
dr)
+	while (lo < hi) {
+		int mid =3D (lo + hi) >> 1;
+
+		if (addr > text_poke_addr(&text_poke_array.vec[mid]))
+			lo =3D mid + 1;
+		else
+			hi =3D mid;
+	}
+
+	if (addr =3D=3D text_poke_addr(&text_poke_array.vec[lo]))
 		return false;
=20
+	*pos =3D lo;
 	return true;
 }
=20
@@ -3070,9 +3090,14 @@ static bool text_poke_addr_ordered(void *addr)
  */
 void __ref smp_text_poke_batch_add(void *addr, const void *opcode, size_t le=
n, const void *emulate)
 {
-	if (text_poke_array.nr_entries =3D=3D TEXT_POKE_ARRAY_MAX || !text_poke_add=
r_ordered(addr))
+	int pos =3D 0;
+
+	if (text_poke_array.nr_entries =3D=3D TEXT_POKE_ARRAY_MAX ||
+	    !text_poke_find_slot(addr, &pos)) {
 		smp_text_poke_batch_finish();
-	__smp_text_poke_batch_add(addr, opcode, len, emulate);
+		pos =3D 0;
+	}
+	__smp_text_poke_batch_add(addr, opcode, len, emulate, pos);
 }
=20
 /**
