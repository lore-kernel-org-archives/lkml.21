Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115656;
	b=rkHUX++dJMcALctW9H0bBsERo/6t1EsgqcI3KNqcrcYfLO190KgY5hYcHHW2010sGkYa
	 V6B18+XQVbAWYa9ZH3WiYELT3LbolAkKqUQB/e9c71rNYVAf/z+Kfq1Ppqi43Xad5aqpA
	 vj/jrMzYDNN8UhZbpt7KO4t7iMKe8MKPvG5L7Aiux8BfQR99C62iFWdvfSvQu/lXvocCX
	 6wzuoVwR+tL+RWjc3j4gjqdyNpFqpqdGRBG98mmDZFtoVvxKg21EhKN8HY5TG5thbZYMa
	 ITPTk7ZPQMLGjK/EqN0o8Ezu73orPoYipL+Fc5iO4K91y9B20uloJwGis3jnaapcNNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=epeb2Sg4Qz5QdhO0HxjjKDcGPLd56vWvjSvzta9Pbn0b8DYafeVnWy9O4gNgF0bIso6H
	 LMU68zt30xmSnnuL1GIs5EGF6SnGJtD7kZ2xygpNcUV5VingVpA0g9FOOyJRiKrlMj6qH
	 FsaEF50O1b8v0sC/YAj56w1ykxPOwcjg+iF0SmWoVWfKEHa9wZeZ9yWHO3tdDlmcwbmCL
	 bYNCWlg++OJYQpiaMwWUChNdKNnyot+tnWobKxOOWz+U+DQ2Da3xNua+ffFobfFwXRR5g
	 aDNDlmM96wxjx63S2mHDtxhlf+zFSbxFSuLhG0zBxBnEP4pxhqZ9ToszNijAj8VZ+Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc5gr5qi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B91C606A69B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc5gr5qi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115656;
	b=cuiDbVFE0j9AT7utRzi9kGDOsVJ17lZmo2AgF+6EHisySv5q8xF5o1A5Qr0maId9vQyc
	 DAzAmlFjVTwfXYJ4Uqjgg9/GZU/8K1KhHBWiwzeCBREwBO6o2hQDQIqgOpprrOvOhqoPl
	 4cUzTSAYdOv3GGKVLc69b58vMZb0g3SjInwplcrNBoE3z3Tx/aBRIIKACtFB59wptnGfj
	 0H7iOeHCSV5Yxc5COBtOtOEPU0qT1z0rnNIXvH/Wed0uxDW913lD2Hy2umJ0YFiM556gB
	 jr7sVQrGzxcIN1sM2MDXiYHnerXwVq9W/Ux5v5HV2Kuw9zrnzXSdogk6qx8YHwTt2Tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115656;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=KzW5VfUhLtRGnmPqkxtd/3Swic6zWIgSy0+xbf22VDZSLW3R4pwTCinOdVRogsufHI6e
	 4CyD8NR6aKt2r4A8j1fw7uVfxf4JMdqdQxtIAFeVojmdKcPAApEMK2NFgUu456eowM3TZ
	 bHLCuH2nipsW5VfiJN+dpoTUtfdinb+szzKRtGZk0x0vxVJWkOHVyQrNUV88afdO4mQ9r
	 Yx3mvrYvBsaLBqvuKZNRffZ217WbLhyN1R4gumZ7kQUpC3cm2JxYO2FyazN9kViUJgRom
	 /Ed8LJyUF0UTiRsMmiNIWC8NDMkGFR7SOYQws1+CP8estHB6avlhQrHNDciWMqFdpiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EED9A1F01567;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115656;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nc5gr5qi2ErHAVYH7yNUMVFDocSxwRAXtjIFx1hmAxMEjhjxkHeWjcn9HP7X7K64G
	 fLfSs6PfJZz1eh9JVsCwTcVvuRzhwEXHTQH64fmuG2X9IivPXUSncn+5TBGRWaPl3c
	 NBZFkAy0osrrYsIE/riQMmqksHzfUjKEW5k0YwqXxJZsJ5Qn9uFCslX9KRANg4hzdd
	 WTqsucW421svqDrAI4Nvpa+HZuitqYzU78ad2eMzyL3bZKLLyBoyHK6qE43XRhT0SQ
	 +hRC4EZLSiIwYBgjnKCuFOCct06QJ2X8LjWxhUPTFwQzdlBEnhZso+Gxi0ZywLIA/R
	 Oc23RIDAcZk1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7776453106;
	Sat, 12 Dec 2026 22:47:33 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:47:30 -0700
Subject: [PATCH v6 4/5] dyndbg: Batch static branch updates across queries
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
Message-Id: <20261212-jump-batch-261128-v6-4-3c6a1664e80e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797115651; l=3737;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3nDQ8dGv6DiuAB8FPHMmWpoE3ZayR0ivy0+eNK9CmQ4=;
 b=ZoXwLqhWycHM97Pb9Ubpey0+Pp/lD/Wv1zXEGYE47u/PeAnrD24kCf1EuuiASem1HhGxltXRN
 ALLwrH9JyJYAmbqHJh0bNYf7hHlU+Ty22C5ilKCnbukz5lWlvYO4TqO
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Enabling or disabling pr_debug() callsites in ddebug_change() currently
patches each callsite's static branch synchronously, triggering one
cross-CPU text-poke IPI sequence per matched site. Because
ddebug_change() also acquires and releases ddebug_lock on every query,
semicolon-separated multi-queries cannot coalesce updates across
sub-queries either.

Hoist ddebug_lock and wrap the sub-query loop in static_key_batch
inside ddebug_exec_queries(). Disjoint sub-queries (e.g.
"class A +p; class B +p") coalesce into one shared text-poke batch,
while overlapping toggles (e.g. "module foo +p; func bar -p" or
"+p;-p") automatically flush the pending batch when revisiting a key so
the first state settles before queuing the reverse transition.

1. Replace mutex_lock(&ddebug_lock) and mutex_unlock(&ddebug_lock) in
   ddebug_change() with lockdep_assert_held(&ddebug_lock).

2. Acquire ddebug_lock once in ddebug_exec_queries() and wrap the
   sub-query loop in scoped_guard(static_key_batch), flushing all
   queued static branch updates before releasing ddebug_lock.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 42 +++++++++++++++++++++++-------------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 18a71a9108d3..1659c0604b18 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -170,7 +170,7 @@ static struct ddebug_class_map *ddebug_find_valid_class(struct ddebug_table cons
  * Search the tables for _ddebug's which match the given `query' and
  * apply the `flags' and `mask' to them.  Returns number of matching
  * callsites, normally the same as number of changes.  If verbose,
- * logs the changes.  Takes ddebug_lock.
+ * logs the changes.  Caller must hold ddebug_lock.
  */
 static int ddebug_change(const struct ddebug_query *query,
 			 struct flag_settings *modifiers)
@@ -183,8 +183,9 @@ static int ddebug_change(const struct ddebug_query *query,
 	struct ddebug_class_map *map = NULL;
 	int __outvar valid_class;
 
+	lockdep_assert_held(&ddebug_lock);
+
 	/* search for matching ddebugs */
-	mutex_lock(&ddebug_lock);
 	list_for_each_entry(dt, &ddebug_tables, link) {
 
 		/* match against the module name */
@@ -263,7 +264,6 @@ static int ddebug_change(const struct ddebug_query *query,
 			dp->flags = newflags;
 		}
 	}
-	mutex_unlock(&ddebug_lock);
 
 	if (!nfound && verbose)
 		pr_info("no matches for query\n");
@@ -573,26 +573,30 @@ static int ddebug_exec_queries(char *query, const char *modname)
 	char *split;
 	int i, errs = 0, exitcode = 0, rc, nfound = 0;
 
-	for (i = 0; query; query = split) {
-		split = strpbrk(query, ";\n");
-		if (split)
-			*split++ = '\0';
-
-		query = skip_spaces(query);
-		if (!query || !*query || *query == '#')
-			continue;
+	mutex_lock(&ddebug_lock);
+	scoped_guard(static_key_batch) {
+		for (i = 0; query; query = split) {
+			split = strpbrk(query, ";\n");
+			if (split)
+				*split++ = '\0';
+
+			query = skip_spaces(query);
+			if (!query || !*query || *query == '#')
+				continue;
 
-		vpr_info("query %d: \"%s\" mod:%s\n", i, query, modname ?: "*");
+			vpr_info("query %d: \"%s\" mod:%s\n", i, query, modname ?: "*");
 
-		rc = ddebug_exec_query(query, modname);
-		if (rc < 0) {
-			errs++;
-			exitcode = rc;
-		} else {
-			nfound += rc;
+			rc = ddebug_exec_query(query, modname);
+			if (rc < 0) {
+				errs++;
+				exitcode = rc;
+			} else {
+				nfound += rc;
+			}
+			i++;
 		}
-		i++;
 	}
+	mutex_unlock(&ddebug_lock);
 	if (i)
 		v2pr_info("processed %d queries, with %d matches, %d errs\n",
 			 i, nfound, errs);

-- 
2.56.1


