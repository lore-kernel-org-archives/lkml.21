Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938261;
	b=W3Nk5PzvZWxbUGr61M7KunDTGazwpoqRnTpqCYn1Xf3fY9E6r2cTnMql6YWaUupTzatB
	 9EhlytIp4TTu5aX3l5upp5QmbW+4uszbM0sMU7SYy2hAL3JRw+gzaunngACrIbccA7q8P
	 5W3+p9GMJrlsjVsN7hYv+Wgj7ksdkyK+flASgtckxKBB7L+Hz/VLZqxin7sSBJ9a+IiN6
	 qgNX6eG3tRFGxG5P5p2N9mhTYcqR4pQ34mt0yGCiMtRgFrDrzlL/UX9bQLWtHyf6B9GJz
	 nK5Lw/0AzEOIcPtjI7lS7SCAL5IsUsj8A1fsQ7YG4lc9STSgYRCOhE+DfSQ62xJsf5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938261;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4g+67BI4TLo5jMbS+sNTFVnkuFFP1MuM4CB6cLAeMk=;
	b=tXU5GMgX+JxLJObzITDJtM0JVsLCrGhgVsrxTC7GiV8RcusFXhfNuzF4oUmr1CF+pGK1
	 yEp7Y5X/Ibbb+hyGuwbIMjoTv3X5Y4jqyyYfTCL88t/r128sJXxagv91OJk12KKw4eufn
	 gLzDn1UWDiQOhAzrSJK2yi3epq12ofQjG8xdFVoVQqalCE5jir2GlpU96FvfRy9ci6s5t
	 mcXpKpjKG3NXoNoDx2Bh29/h1e3sxC84ROGyBXGHa0B4AaqvAU0ExYYsbAwXcug962dIT
	 ZJFi/sUw8vohLV7lo6MX3OesF5TK23s7oPuhxoULmkrGz6uszW9TY/I2yvaga5Ze5eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz3kSPdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED35606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz3kSPdS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795938261;
	b=D4nXqXL4P88Qhxce84wFWSQVXsv9bvGmlxCO82jw9TtxI3ct4FNNbXlP7ziJ9tL14Qgv
	 6JkbiKwKVilfRio76BueqvLjEU2E3KyvwdbRECbOwVOUVOuKCBwpj/+RXbwZs0/bmhpbD
	 kO+kzoEWxh3E7S04GBYJuE3VEkdzmdoYEW6wm/hXU6zKlda9c1nPoYqEh/f/b5Q/Mixkr
	 1Xqhnh9X6WHye+lAdFzH0cwIZiJXRJwXXfZDKZUoiMoeZMWybnsK2ThCuCS83ov/iwjd9
	 KkNSUxgovl/G2Hf8N3UYMkIXd0kMnWmdePVmLJc+qdBwE10aDQaKQ28AHe0ddlSdYdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795938261;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4g+67BI4TLo5jMbS+sNTFVnkuFFP1MuM4CB6cLAeMk=;
	b=wQzds7naMUPrb2Z1tmMm5ky1pbyF3BFGAkRigTvGX/jaTf81mI/1wFRHdYpqLfGQabKg
	 RzYUSxab45meJCKyNLNgbGpqLKkM/HBtIeigZaHWqhQR8o7xmsTrBPv4nTdEuqMwQmYaL
	 ab69fUFDBKEJ0y0vvq3MbV7eYxxFCtthne2CLZseMPoJ84h29/LIajfjWUYcrjTXsR1El
	 PPeGnLUYUtIjm5+k2MPXxtRGoGrkZO42z0gAKGEMCCbcdsAFX6XGUumoZrhwNbqWtZ8Xd
	 zY8UNlHrRnCKnS/JCY4/382RlvHgyZL4QGvObfPqA7AL45LHe5I4rhiKYGaoR+2FudQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97A171F0089C;
	Sun, 29 Nov 2026 07:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795938261;
	bh=b4g+67BI4TLo5jMbS+sNTFVnkuFFP1MuM4CB6cLAeMk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bz3kSPdS2H9Z62IZCcClINTScm/FrGN5jEIrsTwEGTcKhkxp/Qewa5/gAbOATAEn7
	 g+tTz/O5MK40TNdCNZjjPm8fhoE1luaF/rEIBOmRhhphRRr2x/1rqZkon7EmjpHp58
	 CuLrBChiQSyQGtOzJYv1HkClQPRPgzSmFM4UJTPTXAw4/PrEylr/+227NObwrSDaHC
	 wc2fzDSL2vM5jjdSHchNj2KVwz2ZPhQFuLVSZMWV5QkyrPGB6LccK49DFdmVoraiX8
	 B1IlRpFoSuLj24FfPvR7ndHgOV7VoH2K/fT7u+rPPf7M8nLy01u2dqaSelZo9zuXVL
	 igbNyBwRsZfMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4541A4E3F5;
	Sun, 29 Nov 2026 07:44:19 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 00:44:18 -0700
Subject: [PATCH v2 5/7] dyndbg: Use queued static-key batching in
 ddebug_change()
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
Message-Id: <20261129-jump-batch-261128-v2-5-b1829d2429f0@gmail.com>
References: <20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com>
In-Reply-To: <20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795938258; l=2411;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=bQyx4w+VLRpHmJHghGKxF+f3XTlNkT63eqKJt1tJPZE=;
 b=jq9RDMkTXvTZAp6HFU1zN3Iugz30lZ5SGLch2bn1DAHxFrjMnHgQ09lKNeC1MnoWMg49WRxUl
 3vBlmTztwCUB0DO5sXD0hsCmX8OuQUSz+ZuTZus8H75FPddpnLYWSqm
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Toggling "+p" or "-p" across a broad query in ddebug_change() currently
patches each callsite's static branch synchronously, triggering one
cross-CPU text-poke IPI per matched descriptor.

Switch ddebug_change() to the batched static-key queueing API:

0. Bracket the ddebug_tables scan in static_branch_batch_begin() and
   static_branch_batch_end() under ddebug_lock.
1. Replace static_branch_enable() and static_branch_disable() with
   static_branch_enable_queued() and static_branch_disable_queued().
2. Log total matched sites after flushing the batch via v2pr_info().

Instead of one text-poke IPI sequence per matched pr_debug() site,
synchronization is amortized per batch flush (~39.7k -> ~280 CAL IPIs
toggling 1,997 sites across 8 CPUs on x86).

What's Unchanged:

0. Lock ordering remains ddebug_lock -> cpus_read_lock ->
   jump_label_mutex -> text_mutex.
1. Query matching and descriptor flag updates in ddebug_change() are
   unchanged.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 18a71a9108d3..48f520a57b22 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -185,6 +185,7 @@ static int ddebug_change(const struct ddebug_query *query,
 
 	/* search for matching ddebugs */
 	mutex_lock(&ddebug_lock);
+	static_branch_batch_begin();
 	list_for_each_entry(dt, &ddebug_tables, link) {
 
 		/* match against the module name */
@@ -250,9 +251,9 @@ static int ddebug_change(const struct ddebug_query *query,
 #ifdef CONFIG_JUMP_LABEL
 			if (dp->flags & _DPRINTK_FLAGS_PRINT) {
 				if (!(newflags & _DPRINTK_FLAGS_PRINT))
-					static_branch_disable(&dp->key.dd_key_true);
+					static_branch_disable_queued(&dp->key.dd_key_true);
 			} else if (newflags & _DPRINTK_FLAGS_PRINT) {
-				static_branch_enable(&dp->key.dd_key_true);
+				static_branch_enable_queued(&dp->key.dd_key_true);
 			}
 #endif
 			v4pr_info("changed %s:%d [%s]%s %s => %s\n",
@@ -263,7 +264,9 @@ static int ddebug_change(const struct ddebug_query *query,
 			dp->flags = newflags;
 		}
 	}
+	static_branch_batch_end();
 	mutex_unlock(&ddebug_lock);
+	v2pr_info("applied %d queued updates to sites in total\n", nfound);
 
 	if (!nfound && verbose)
 		pr_info("no matches for query\n");

-- 
2.56.1


