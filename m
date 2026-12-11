Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008832;
	b=HbOCnQzZ18g4i8jzE+6Y/KMYFL0cnfvhhy55PdqlcxM1tglriQ2RtPO73l4YRSxPjNlB
	 X19HKVIodb3bB9aZaG36XQv4xRNf2GXMqA7wd1TLhABUupM5gZ4F4SH1oBk/cvXOKa9qy
	 H+zWOhqawutsRJAvz7JHgQmxo+vqDzYjjfFP5knPvLLbb3j4h+TxhlBOWZwJ9yumeQCWj
	 EvuR7pcGhGilOP0MD7Yr/E3qi4PTxVCMuwT2op12IhaZG/7kEWxK0G9wSgxL7vjBpxvyy
	 SW0QwiVcVKXnkzLgtrgZYUBPpMFStP0K2GBBM/GTnqQytE3x2en5yID0LwIjaZUVLuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	b=z2lhnerzZxIl48Ir51alsAlGJKAzGF+YlD24kqoMcxZLLHwx74y+uR05BowCVuo1Vs0o
	 r8/t4Fm3OyNNNPEBgAO87s7DwAgKrDpiZmATzoiQfwSANXRRVFiILhVysRHn8I3mwgRdQ
	 uBRHhiZkoo7LnboqzqusljiOfMPgzQrbmHV1aK3ZBs4akRywtRRLTPtDhtx7as5gYkqYI
	 5QiWz73M4g9FAEi9eDEWOypZv6Pe40BN+SP6RZZo6uABtbQ1383RIZ74UyUbYm/NXPrmk
	 JRKTQC1Zb+GgnL4wCt8rR0aTqm5/10tWYojDOpIJtL4PWvBS+RRUbVNygpXF7wXUZTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSYxL3g5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386B3606AE8B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSYxL3g5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008832;
	b=iGX5LAUPRz/uwOnySAL/WoyBv/UyeNg7w3lH5Y4w1ogQULfaGyNqq0eK6TtseFa6oLBK
	 b+/8FWGCryRM1Pq4b6ioBzGjF6Yi1YTEiXRqp9AX8zwikO5tyG0ivtSqhUXJOmh5RM21O
	 eIMNg3LrN5u3vAHLTYGRIgfxLZmwLOtxL0fz+Dmj7OujUHMLleqG0/mIF/v0jduCVrjTm
	 hl2wcdk99P/8y8OzKyEVYaccKaplSP+S3TUQd2Uy40Yz+M3hS8eKjU461zuQCSpFTjYJb
	 xaR7qRX0wNYb4eTvAzKzWLgPgE2wL/UKZXgWBawQTnFdMh32gA6TGIDm6NfNIdS4+bQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	b=C6t4XP9naiBAkX7ashhirLOBBb5dFj8BUHpRgAONHOHIwwyfl16czL7D/9COMJpdVjth
	 c3xUdxyKQCmkidjYBgPrNQxfl1nROlkQp2UqGzxOdihj44JwjL7zWUXUvCMiKmKULxnWV
	 8U9gR9YFZJT708T9cC2yrnJqRC0p8hGoR6vjBVwE5vW1wifDwLWxJ0ruuRwU4L1eaT4/Z
	 vwXvU8IO9OEtjIZGXg6EWrOe2f8ZgoSsn54+lMEx9nr0k0UCecSNYk53htgFxJhGv7d5r
	 +TglVkiUwRpJMsQsaCNfkHRyUdiECz81YE7hU8ftdacjuvS7hSXjpzpGho030xmeaow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1EE7C1F0156C;
	Fri, 11 Dec 2026 17:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008832;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TSYxL3g5FJG70YOsAZNJpyWi+x7lXYD0/yMJbAkcNx/Hoyx0pdqifVRfbctYBYfy5
	 jddY9gwSSeKe7H3ug/j/CmcUB4oATkmtnVMRRjiOybfb0vGt6gEk27llI7aqhRhO6N
	 kQ1mZ7pztXNq/mjL8Wuyb6oFLtGYbgA+FGxeO9H2f+qgyx0qhCOjVcBkXA7sbmlF40
	 mD7YY86v3FLfK2NLra09lTluPfS6UsrEJA6XYmVYyH05bsHoGU49ewxBIKTHuH/pE+
	 H53dIaDQxy1Gg2fLLr5FAdTJBB/njBW/nQDIwkKKzhbDbMvOp92CNhaSJGyhFYdqXx
	 8Cy3oNH5vbyRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 202DC5292F;
	Fri, 11 Dec 2026 17:07:09 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:06:57 -0700
Subject: [PATCH v5 5/5] dyndbg: Batch classmap param bit-changes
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
Message-Id: <20261211-jump-batch-261128-v5-5-7a54acde2ffa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008827; l=6595;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=IrjVJ/vvaeQDQjlvGIsg/szudAV5dlsFTFv9GjyuKmU=;
 b=dXTQqR5gWlyvDYseeqp2FvEAxy9nO59IaUONBBZaAzcWuwOP09/ZIuV9vSlU1AjRdhG7+WsG1
 0jsUJXo6STWAVyOOEPYZY/hZP6ajvr3Xb/mXmVX3bPCNnkHTLRW2xcg
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

ddebug_apply_class_bitmap() currently calls ddebug_exec_queries() for
each changed bit in a classmap parameter, and latter takes ddebug_lock
and static_key_batch.

Instead, call ddebug_exec_query(), and take the lock and guard ourself.
This allows us to combine all the bits into a single batch.

1. Acquire ddebug_lock and scoped_guard(static_key_batch) directly in
   ddebug_apply_class_bitmap(), invoking ddebug_exec_query() per
   changed bit with the stack query buffer and propagating errors.

2. Accumulate the final bitmap or level across the comma-separated
   token loop in param_set_dyndbg_classnames() and invoke
   ddebug_apply_class_bitmap() once afterward.

3. Bail out on negative returns from ddebug_apply_class_bitmap() in
   param_set_dyndbg_classnames() and param_set_dyndbg_classes() without
   updating *dcp->bits or *dcp->lvl.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 98 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 71 insertions(+), 27 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 1659c0604b18..be29aacd275b 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -613,25 +613,36 @@ static int ddebug_apply_class_bitmap(const struct ddebug_class_param *dcp,
 #define QUERY_SIZE 128
 	char query[QUERY_SIZE];
 	const struct ddebug_class_map *map = dcp->map;
-	int matches = 0;
-	int bi, ct;
+	int bi, ct, exitcode = 0, matches = 0;
+
+	if (*new_bits == *old_bits)
+		return 0;
 
 	v2pr_info("apply: 0x%lx to: 0x%lx\n", *new_bits, *old_bits);
 
-	for (bi = 0; bi < map->length; bi++) {
-		if (test_bit(bi, new_bits) == test_bit(bi, old_bits))
-			continue;
+	mutex_lock(&ddebug_lock);
+	scoped_guard(static_key_batch) {
+		for (bi = 0; bi < map->length; bi++) {
+			if (test_bit(bi, new_bits) == test_bit(bi, old_bits))
+				continue;
 
-		snprintf(query, QUERY_SIZE, "class %s %c%s", map->class_names[bi],
-			 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
+			snprintf(query, QUERY_SIZE, "class %s %c%s",
+				 map->class_names[bi],
+				 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
 
-		ct = ddebug_exec_queries(query, NULL);
-		matches += ct;
+			ct = ddebug_exec_query(query, NULL);
+			if (ct < 0)
+				exitcode = ct;
+			else
+				matches += ct;
 
-		v2pr_info("bit_%d: %d matches on class: %s -> 0x%lx\n", bi,
-			  ct, map->class_names[bi], *new_bits);
+			v2pr_info("bit_%d: %d matches on class: %s -> 0x%lx\n",
+				  bi, ct, map->class_names[bi], *new_bits);
+		}
 	}
-	return matches;
+	mutex_unlock(&ddebug_lock);
+
+	return exitcode ?: matches;
 }
 
 /* stub to later conditionally add "$module." prefix where not already done */
@@ -644,9 +655,10 @@ static int param_set_dyndbg_classnames(const char *instr, const struct kernel_pa
 {
 	const struct ddebug_class_param *dcp = kp->arg;
 	const struct ddebug_class_map *map = dcp->map;
-	unsigned long curr_bits, old_bits;
+	unsigned long curr_bits = 0, old_bits = 0;
+	unsigned int new_lvl = 0;
 	char *cl_str, *p, *tmp;
-	int cls_id, totct = 0;
+	int cls_id, rc, totct = 0;
 	bool wanted;
 
 	cl_str = tmp = kstrdup_and_replace(instr, '\n', '\0', GFP_KERNEL);
@@ -654,8 +666,13 @@ static int param_set_dyndbg_classnames(const char *instr, const struct kernel_pa
 		return -ENOMEM;
 
 	/* start with previously set state-bits, then modify */
-	curr_bits = old_bits = *dcp->bits;
-	vpr_info("\"%s\" > %s:0x%lx\n", cl_str, KP_NAME(kp), curr_bits);
+	if (map->map_type == DD_CLASS_TYPE_LEVEL_NAMES) {
+		new_lvl = *dcp->lvl;
+		vpr_info("\"%s\" > %s:%u\n", cl_str, KP_NAME(kp), new_lvl);
+	} else {
+		curr_bits = *dcp->bits;
+		vpr_info("\"%s\" > %s:0x%lx\n", cl_str, KP_NAME(kp), curr_bits);
+	}
 
 	for (; cl_str; cl_str = p) {
 		p = strchr(cl_str, ',');
@@ -685,25 +702,46 @@ static int param_set_dyndbg_classnames(const char *instr, const struct kernel_pa
 				continue;
 			}
 			curr_bits ^= BIT(cls_id);
-			totct += ddebug_apply_class_bitmap(dcp, &curr_bits, dcp->bits);
-			*dcp->bits = curr_bits;
 			v2pr_info("%s: changed bit %d:%s\n", KP_NAME(kp), cls_id,
 				  map->class_names[cls_id]);
 			break;
 		case DD_CLASS_TYPE_LEVEL_NAMES:
 			/* cls_id = N in 0..max. wanted +/- determines N or N-1 */
-			old_bits = CLASSMAP_BITMASK(*dcp->lvl);
-			curr_bits = CLASSMAP_BITMASK(cls_id + (wanted ? 1 : 0 ));
-
-			totct += ddebug_apply_class_bitmap(dcp, &curr_bits, &old_bits);
-			*dcp->lvl = (cls_id + (wanted ? 1 : 0));
-			v2pr_info("%s: changed bit-%d: \"%s\" %lx->%lx\n", KP_NAME(kp), cls_id,
-				  map->class_names[cls_id], old_bits, curr_bits);
+			new_lvl = cls_id + (wanted ? 1 : 0);
 			break;
 		default:
 			pr_err("illegal map-type value %d\n", map->map_type);
 		}
 	}
+
+	switch (map->map_type) {
+	case DD_CLASS_TYPE_DISJOINT_NAMES:
+		rc = ddebug_apply_class_bitmap(dcp, &curr_bits, dcp->bits);
+		if (rc < 0) {
+			kfree(tmp);
+			return rc;
+		}
+		totct = rc;
+		*dcp->bits = curr_bits;
+		break;
+	case DD_CLASS_TYPE_LEVEL_NAMES:
+		old_bits = CLASSMAP_BITMASK(*dcp->lvl);
+		curr_bits = CLASSMAP_BITMASK(new_lvl);
+		rc = ddebug_apply_class_bitmap(dcp, &curr_bits, &old_bits);
+		if (rc < 0) {
+			kfree(tmp);
+			return rc;
+		}
+		totct = rc;
+		*dcp->lvl = new_lvl;
+		if (old_bits != curr_bits)
+			v2pr_info("%s: changed lvl-%u: \"%s\" %lx->%lx\n", KP_NAME(kp),
+				  new_lvl, new_lvl ? map->class_names[new_lvl - 1] : "-",
+				  old_bits, curr_bits);
+		break;
+	default:
+		break;
+	}
 	kfree(tmp);
 	vpr_info("total matches: %d\n", totct);
 	return 0;
@@ -758,7 +796,10 @@ int param_set_dyndbg_classes(const char *instr, const struct kernel_param *kp)
 			inrep &= CLASSMAP_BITMASK(map->length);
 		}
 		v2pr_info("bits:%lx > %s\n", inrep, KP_NAME(kp));
-		totct += ddebug_apply_class_bitmap(dcp, &inrep, dcp->bits);
+		rc = ddebug_apply_class_bitmap(dcp, &inrep, dcp->bits);
+		if (rc < 0)
+			return rc;
+		totct += rc;
 		*dcp->bits = inrep;
 		break;
 	case DD_CLASS_TYPE_LEVEL_NUM:
@@ -771,7 +812,10 @@ int param_set_dyndbg_classes(const char *instr, const struct kernel_param *kp)
 		old_bits = CLASSMAP_BITMASK(*dcp->lvl);
 		new_bits = CLASSMAP_BITMASK(inrep);
 		v2pr_info("lvl:%ld bits:0x%lx > %s\n", inrep, new_bits, KP_NAME(kp));
-		totct += ddebug_apply_class_bitmap(dcp, &new_bits, &old_bits);
+		rc = ddebug_apply_class_bitmap(dcp, &new_bits, &old_bits);
+		if (rc < 0)
+			return rc;
+		totct += rc;
 		*dcp->lvl = inrep;
 		break;
 	default:

-- 
2.56.1


