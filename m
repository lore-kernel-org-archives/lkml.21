Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115655;
	b=08xaGbojXA6inwLFmqmdpzrZynWxmnklaX3tldx68dNaYwSPlBeCP0wvYmcE0hZgR8kq
	 To4kUTeUlW+hMDrrSH7ozJaZbUAdHJ3RhIDO/WzKpIZoLOGTnrBXFc3uNe7+SWSDVMjLo
	 qmAxT+Phz4kWi/IuIl75sYQQ3/6aB9+xhPV756Ch8xyKU4ByieCCTMu/wsgFYQLXPTV2o
	 VqEhOpE3MLeBb7lN52BxPmOeMIvqGbG/dWGw3dFQL7iCR56+EM8ua3wtfMh4Z/zpvqXIK
	 qlGAEFRdP8MSoV0o9XdV0LdnSgyRdqQG7T+2cEtFsLqFcAt/mElsWnsSxBVJMXRSHng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	b=qmARdaZmC+KcvPRYJe8ejb6VpPkW6Fm4l7i34+eXVqUVJ6JQZeTaiPXg2udJm1SuD+PC
	 sccNRJj8IGKNS42sou4uso950hcl+7RgSwsUFB9FUaa41a4HrWqzqEXDBa4fO1cxq06uQ
	 vtz6z0Doi2Bn8bzm4m4/g2iusE/s6cnB5BEB1wLNNjoEOGNr0tEAdj1tXtmpoW04jKpba
	 E4PzVVXJ8/kCjaDnHBBgSeuNcNPcrWWJJ8L96LriZcwGO6jLVWNeI51EuaprDPMzFejUb
	 fwzs0OxtDoClzvTzE/l2bf6VNHThMxN6KxQjgjJvPdahOm8nf2qT88R9LH43zGZVpOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiycY2eS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E85B606A689
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiycY2eS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115655;
	b=ut5XAb+KMvKroXLOZjeGnuG5zjf56/jOnZjzQ182mXWa0VB83CM6wQloJzgUyfgsE2w8
	 TAsJh1YW1tHnajkX1ZYxZ4z3OQ40GSnOu6Ms2+SbtadvbkocZzZa1sqoz5883dCsMkGkA
	 RMbcNcUMh/ij4xFgc0uRA7V76fpOY2ItzvESnp9EUzvnZDTvCtzNReHTVPWaJEwKt2iz9
	 9NWkdouGRcJGtGsK0lcFyJJYREAmCLMxyYBfk8/7FHfVMrJr4s13UvEAWXdNH8QySwzV/
	 0ZttUCupzPMQ1/mtQ+eJ46uuWw4Ji3EPWLADYoZsjeNJuIGwu8mD/Xb7yRJftauN1sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	b=I6mBn+CiOjXTJIDhpGIaBkwbEo6xUH8m/UFy0Y0Y50pTnb56qjq3nxRk6XK7f0m42UP3
	 KMR3ep34CZZqWGFaJBN1w9uQUW0p6q9Cja0rqb4J6KfWHwj1xegwMHxzH/tgeWpbCAoB1
	 x36lywOOpWDKbDmMHEijjsuiw2RYkmaWeDo+qvDkqOky1GoS2iozV/Aa7LxrKeMI6LDYp
	 pQXYrIjTZnwwSXwcD3uSFvgbXC02a3Armku9A0dgC+r43tjs70QVxC1XI1rXtCJh4PwYf
	 1eyoYSnDApq5CAi+/8vNHOg49s0/lxWxg9xaC6TDKPh6CXDf3XvvLhMMxjQVZ5GKEpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C4291F01562;
	Sat, 12 Dec 2026 22:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115655;
	bh=s8x4x5FP6rHB4g+6bNoIT3c7/JAFW3WW2QMVFVMgBmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WiycY2eSfCEJTzrowQ6IgwfUir9zUOqxT3iRRD/BoLJCCKNE6wHClejwY60ttojNT
	 6bKFRQBj194Yd6HJ6A7QQNMSvY6j/fjkE35HF5C52QLheY0Lu5A31z2ecIbo14Bkjh
	 MfD/S/LQuWtedUy+TItKskz3IVjFT3Mw7r3cX4a56DUgoHDsVwPxCUXueS9fIxrU0U
	 wDHvcor11R/XnKFLZu0nAfcve6F6puYDq8iMZ4Eo3NE8lCwKw1Ve7CIzvDp7dcwMlr
	 75Q1VeCyn4kdB3gfgsLUsZD4/9rkfrEfIMDaVhKoYCATw7K22G/FtCWWwMXdjhuQdz
	 YeFlYKeNY9WkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6A085310A;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:47:31 -0700
Subject: [PATCH v6 5/5] dyndbg: Batch classmap param bit-changes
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
Message-Id: <20261212-jump-batch-261128-v6-5-3c6a1664e80e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797115651; l=6595;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=IrjVJ/vvaeQDQjlvGIsg/szudAV5dlsFTFv9GjyuKmU=;
 b=EleMhMRc73NNEr4YC0wV/Xew4t/T2W29c86YfJ5mnnofljKtJDq2pwqKbFsHh6fqZMZh1Cvvn
 FZNI5TCxFDfA6Xcx9fVjQiKUqxebMrBc/w4RVzrZxGvac4pQjhebiAV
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


