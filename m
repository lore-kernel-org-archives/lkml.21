Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938271;
	b=saJ5D4JLqA1PG3bOqgB+bP8FH1hMdgoIA15JP2OGezKHWq1OkewQBhTe65EsswnH12xU
	 Qmu7dLlzZALfy7my6nPm2r2vcGYUoCEVj00Y9GPDrEjsFKbYYpg5DQCCTP0EgysQLVpCZ
	 EIY8YLmA2+aeO0q43JZlLPJrDpaeSJabEZKv2oJlWJpa/t6GWw2YKXb3SA3CKWt24Ir0W
	 gRgvb6rcjueoUVmZJkVWjOt3yCSkjZwJF+UHJ2zWCDUx9jCETk1m2L7uTngNwgLBErdGT
	 qZ4AsAcQCv1gdF4HjSKadjN8lDM4bXp6sSCylNj7ltqR+xpLgD3z65H/vy71arElu1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938271;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0hLOGK4GWBci/jou3fht0ARaH4J/R9H9E75Ci/7JXwM=;
	b=rwaKl+8h9f/6uoKQ4SgxU0ujp/VEVmKZxSj/h6f0gdi8miCgwwDVNtESCS6mcIx7QINp
	 8v4blwKZ7xRy3dniGK0jgHDKgOCxKFvH/jDubR/4rYIHjHhEn2AFaD4qftHupuqg13/fe
	 XwHrpMEwKtKG1IUVzrAypDUIKFXZN77aHcMrkHRY5FCH9Ud88T0K++ey+mWFtnjGhYTSA
	 Fjyflw3yJxoPQmrn80gupvwh+Rj/TehcVFIu9Dc0vx77c1IplQxBcPKWtpbpoOJUli591
	 vYjzw8A9sAXVuRmHscfTX1nL8EdqUu1Eys3WTNdHcbOOfHuxX1QqDsaLZ7IsjSdhCJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOqA9Ph7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1056606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOqA9Ph7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795938271;
	b=oNqV9nGsQC1Bu+x2sgEd4dBLRI2vq0i2EbYGvVFYS0IurLXQIDdeEHeD9G6KlJEp8pbE
	 wfecZhfGImplo24VAYY1GmbjzRy3CJJgsEYqL4bqx7KHcB8FaYkJHm7nMoROmw+eKcJF2
	 unFAeIPQ2Hg3AHCYk5IKkk4vIOJx+HQ0tgD4DRi9Y/vNkmFuHM2NKsNCeCk/pa22Q1il3
	 vyMJNGAmkJ/lXW9fkgED4q8bpTjcpd+KzFQ3HducRzo2pZ4ZudCSlaZAmmRE2Cx1obEeR
	 sj+zNiUtcIbPYYJke5eMuSwO8kR+V9+ssgBPoApAGe/oDoDrDLFEO0uHNSB5CPUutsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795938271;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0hLOGK4GWBci/jou3fht0ARaH4J/R9H9E75Ci/7JXwM=;
	b=DKT89NJterBMPmJmgm+e/A75YJPK4RRffyzOFfT7+uD2Zt9HWXynk4O5uvEVJ4F3UYWn
	 GGTm/6mwj909Qtxz2dbC5ZFBPVmwIRXZRT2DsyPkuj4ddFEWk1trWsBQbPMiMPXJnYF9z
	 1Jvz9P7/56JXg6eiFhmfKGQkeWsfvPCejpw93f08BTT0t06lVawFoaKw+MWDCFn1ciZXj
	 WI60iDFn66NVrmwJFBwEJQj2hG0sXLUp94Mf6ulBIWK9cuY2uqEcSGXMnK443bGDSKCAQ
	 8V/isejgXo5bdupL/+fNHTcAAe4WwWOeeXJIS5R17smonPHqL24K9IyNONOd9zA7tPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 990B61F0089F;
	Sun, 29 Nov 2026 07:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795938271;
	bh=0hLOGK4GWBci/jou3fht0ARaH4J/R9H9E75Ci/7JXwM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nOqA9Ph7RfvP7FQL4a9bTisyUQ2jOUBL7r7JHQjqJ5phNUg3expiPu63VcaFx8Ie9
	 AJyUmtvOfBW+wTSVzYVpolz+W13YrwniAnOW2wFXSWHqH30qhHWdv6wD3WUzfGyVN2
	 6FUR2rePK+iucGLdes+wLMkdeABklTDukwJRx/RwrN0C7K9u06THcV3RWXI+GQ2V+W
	 rIysj4Juz3aQundexURY4MQLCSJ2IFpcn3kB2reBZb8qiq4TNZiXlc00hhl2RTuqh/
	 GI0hu/Ws4kKkWXfkwC9iSZd22IV7kd5ZFPgopcjIulWlTFlXrsT8dP/5Q8+QxVp2Dk
	 1I9njnH7F9/gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6818B4E3F8;
	Sun, 29 Nov 2026 07:44:19 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 00:44:19 -0700
Subject: [PATCH v2 6/7] dyndbg: Batch classmap param bit-changes into
 multi-query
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
Message-Id: <20261129-jump-batch-261128-v2-6-b1829d2429f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795938258; l=3427;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=VkeUhK9sMNtwN/aRcl9onpI1TGJgqZR7TMKlqJ/3d5I=;
 b=WdIuUVWiYsXY9smNxJzuYNd2FptXlEVDtPq7U4GNDW9OMCLAQB42HPQSJBEFMy+VFRdQBAz7d
 itwR9hy46eOCzcYDZ6bkAS+8uw5GfqkheWoTAZvUMeRuO7QzM2N+W91
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

ddebug_apply_class_bitmap() currently runs ddebug_exec_queries() once
per changed bit in a classmap parameter, re-acquiring locks and
re-scanning ddebug_tables for every toggled class in the classmap on a
single sysfs write.

Assemble all changed class bits into one semicolon-separated multi-query
buffer and submit them in a single ddebug_exec_queries() call:

0. Return early when *new_bits == *old_bits or ddebug_tables is empty.
   Built-in module parameters (e.g. drm.debug=0x1f with CONFIG_DRM=y)
   invoke param_set_dyndbg_classes() from parse_args() in start_kernel()
   before mm_core_init() initializes SLUB and before
   early_initcall(dynamic_debug_init) populates ddebug_tables; returning
   0 preserves the existing empty-table no-op while avoiding pre-SLUB
   kmalloc().
1. Allocate a PAGE_SIZE buffer via kmalloc(GFP_KERNEL) and format each
   toggled bit as "class %s %c%s;" via scnprintf(), trimming the final
   ';' before calling ddebug_exec_queries(). Each entry uses
   strlen(name) + strlen(flags) + 9 bytes (<= 15 bytes syntax overhead),
   so PAGE_SIZE (4096) fits up to 50-char names across 63 classes (and
   113-char names across 32 classes) without chunked flushing, guarded
   by WARN_ON_ONCE(pos == PAGE_SIZE - 1).

What's Unchanged:

0. Unchanged bitmap bits are skipped without generating queries.
1. Return value still reports total matched callsites or a negative
   errno on allocation or query failure.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 48f520a57b22..02dfe37aa834 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -609,11 +609,20 @@ static int ddebug_exec_queries(char *query, const char *modname)
 static int ddebug_apply_class_bitmap(const struct ddebug_class_param *dcp,
 				     unsigned long *new_bits, unsigned long *old_bits)
 {
-#define QUERY_SIZE 128
-	char query[QUERY_SIZE];
 	const struct ddebug_class_map *map = dcp->map;
-	int matches = 0;
-	int bi, ct;
+	int bi, pos = 0, matches = 0;
+	char *buf;
+
+	/*
+	 * Short-circuit no-op writes and early-boot param parsing before
+	 * dynamic_debug_init() populates ddebug_tables and SLUB is up.
+	 */
+	if (*new_bits == *old_bits || list_empty(&ddebug_tables))
+		return 0;
+
+	buf = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
 
 	v2pr_info("apply: 0x%lx to: 0x%lx\n", *new_bits, *old_bits);
 
@@ -621,15 +630,18 @@ static int ddebug_apply_class_bitmap(const struct ddebug_class_param *dcp,
 		if (test_bit(bi, new_bits) == test_bit(bi, old_bits))
 			continue;
 
-		snprintf(query, QUERY_SIZE, "class %s %c%s", map->class_names[bi],
-			 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
-
-		ct = ddebug_exec_queries(query, NULL);
-		matches += ct;
+		pos += scnprintf(buf + pos, PAGE_SIZE - pos, "class %s %c%s;",
+				 map->class_names[bi],
+				 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
+	}
 
-		v2pr_info("bit_%d: %d matches on class: %s -> 0x%lx\n", bi,
-			  ct, map->class_names[bi], *new_bits);
+	WARN_ON_ONCE(pos == PAGE_SIZE - 1);
+	if (pos) {
+		buf[pos - 1] = '\0'; /* trim trailing ';' */
+		matches = ddebug_exec_queries(buf, NULL);
 	}
+
+	kfree(buf);
 	return matches;
 }
 

-- 
2.56.1


