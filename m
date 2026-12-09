Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777263;
	b=D1CcV6Z8LOGGwXH+Leob/BAYipeLs8mpOovoeHURKstelPsWufSYE1HsTsEjNulHZxbR
	 uG3Z/onJUKnOIzB5evld8Nr13lS33GJUGg0XIP8TebKKweRCyEBfBbwN+p1FucoZUWVc3
	 P2R+PVgAsR8ZS+ROOeZoKwQfiqYC2X7fRqRTwg35ybXHGuDndBB0fyp8+BKNmc/n7e/CB
	 k32Z5wWQ6Usz4MeiA/s2KuN3gHpNNPUbMoXqPvLt81y0zPwZubX76q9/YeaJ8OhpbuEOi
	 ATU9fVXHyYAtg67A8izoH4/vbFbVYMd2hkHwkN+l+Sy3slL/pQpmq903oEUfW9owJKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=69G2/eiUqtTi104W17v/q4ssN5nBg+q1A6QiCeGQhz8=;
	b=icx0rLr5GJr7VOufSEvHPj1w/Bza6wDHE7XvHekipfRRBuyRLv3TLeR0kM4RvaYMfENo
	 7ZkdLpf1LBNm+PgJttxKp74JSQ0jF/vxiINXNOYPK6IVACI0kHe56Z1nQOwWlxeyuKBvM
	 eTc+RyYIp5BypNFEbmsEVsgZL6S6O5/bI5ecQq59eAv/OT0ZZkxQcm2V7Ohjh6R8xNH/l
	 TsFZmBq9HRHb2rwOckldX8iomnNd2xGN8XdZme8+4Tox/GTJoBbW61q/ArMEJlBmA+3QQ
	 tGr4gixRu/+jYHEQz7sw+gg361vjTIfd3FXf+LzO/MRrz/14deohH1fvLGTQsC4qgOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvRaRTPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D74606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvRaRTPO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796777263;
	b=wVv1UfNaR1siXrYXoqIkMCvENqJEX5OwKIKYc3qduFU80+Vu6t6lKzTfZnVKo4zRG5A2
	 yS9AEcBC341IxK+CLknEg51xST0e4NVxUAigAM+unMjPntVbI4kRuTOswok8t+EbG8+iK
	 qsIs7+pfubeHRr7tFyjct33vWPhdUHOjalUYv9YBYjDFPbCMg+ULxRfJbMKX0QmJpxmFo
	 mvHFOBPqotTPS+K/m9jSc3AjBf18Czd9lj8oMlrzbfFsi79otZmfpFotjZwZIenM/ts7E
	 c/r2Ffsbm1EQPIFCrb46Y5L7KtBWBDklaI2hkmt81C+QerBTlFcz67gkhez1MwbGu2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796777263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=69G2/eiUqtTi104W17v/q4ssN5nBg+q1A6QiCeGQhz8=;
	b=r7M+zJeP+Oay5MJ/NEo9G97PMu1WLYUsbGOFcdR2O4HGtuV1Hh2eSmMQgbpKrR+NqJnR
	 RNuy+EPK5iF1dejfhvtQC8jdmDVPkxMKa6NWmYmhjNHDJ57CdQYyyvWY+E5Nl8l8p3Wh/
	 XtAoAW+HbmgvYciOONAtzS3DfC5Sblj/+VnVo9ZtknQZ0hbq6OQgysKMvjZfirw9ziZMq
	 RV/R9Cm1WpAlNTBwK41NurRV3mmYkdivwJqBcQA4smku1vmdPYDiV+vo4NjF154wu3UvZ
	 ZV0ILu831QHL+UO5VPZ7OPjLwn9MhRhph1YlEgTw02Pm1KHhP5uZFhFoyEQzalm0uTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A22E01F00A11;
	Wed,  9 Dec 2026 00:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777263;
	bh=69G2/eiUqtTi104W17v/q4ssN5nBg+q1A6QiCeGQhz8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RvRaRTPO0FPn1/OYkFtfHhFygVs+sPFRRF/+ejDVav0ye6jODI1eGVlluqS5QtxMn
	 cmXNd4Yy7ryx+YKGhbWe947C1pB5ZppwaD+abLgsAmNUSTa9jbqpC/28PQN4ODL2if
	 T4qn4s9cm3GtzDApxGp5qWj6IDaxX1cahqfBCR6RvCcE68MOLTKjjs66tnD6kISKZp
	 DaJ9Xyq2K2jKw5JQCrPVQGPX5nvs+ZsTUQIZ86aFQjNhYzU8m36t8mhRho8HtSYQ4R
	 GU8ZUWyX/Lhm3BFkcu4rbPtmJE70S4wJLVOZ2rtwsQ5UlI0QmNLitHy4hlVKW0qopb
	 d5jlidBOGvK9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE9E951656;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 17:47:33 -0700
Subject: [PATCH v4 5/5] dyndbg: Batch classmap param bit-changes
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
Message-Id: <20261208-jump-batch-261128-v4-5-8ed8e73f9dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796777259; l=6618;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=WK7asalCrkTwv+8jidKy1XaBNtupVK/D2EcZ63X0Je8=;
 b=K4c37GG45NlMdW9cFxW3iSOvo/UYu1IGdq56p2D7SAPXNcwjPe8yYfimqFJ8YwCo95OmlzcMY
 D2Qh9fALaV/C+AqdsIPyM7wDMiCh8sm53LcS6sfeQG0s6D1ykEOtYL/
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
   updating *dcp->bits or *dcp->lvl, so query failures do not
   desynchronize cached state.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 97 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 70 insertions(+), 27 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 1659c0604b18..222877870d5e 100644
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
@@ -685,25 +702,45 @@ static int param_set_dyndbg_classnames(const char *instr, const struct kernel_pa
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
+		v2pr_info("%s: changed bit-%d: \"%s\" %lx->%lx\n", KP_NAME(kp),
+			  new_lvl, new_lvl ? map->class_names[new_lvl - 1] : "-",
+			  old_bits, curr_bits);
+		break;
+	default:
+		break;
+	}
 	kfree(tmp);
 	vpr_info("total matches: %d\n", totct);
 	return 0;
@@ -758,7 +795,10 @@ int param_set_dyndbg_classes(const char *instr, const struct kernel_param *kp)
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
@@ -771,7 +811,10 @@ int param_set_dyndbg_classes(const char *instr, const struct kernel_param *kp)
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


