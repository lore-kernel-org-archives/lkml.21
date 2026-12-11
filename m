Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008830;
	b=EM+xxkmDQaZe1foKOobPc8d3Dfm6KwO5j1fmF6di8VpP+5s8LfSxDZ3u3YL3IDUSsv54
	 4et0z5SniQ1k6m/YxE00EYhfpS51h9YvImDFDy8z9rF7RGkNFa7o2OYyVx51/dbliQE9w
	 A16gRjtLToMwQWH3wxhdIi0w2YC+BYe5qyzThTSsQeJh7yDoS3weNI931i6kuKrLkz5aN
	 fF7Ck0qUoITLOg+aSKChNc8X+ddKXSuHPMm1/9NWsajS2FP6sPAbh396C+dILe1L9Mh36
	 lWXhctRWGGJOFKi0xxxftnSsDRr5oKCR0AfvH2xfKT+KKId4lSboyxCISfktqzo7laA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008830;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=FWg9TPnlyP2FF61chVHvWQ2BzfXNcrm/u9mF6aJ6dil7lLDLPBn7cJbXcj0L0LEgoDlL
	 SXPSKGIfB3Xswoo8az4Xn/Q0QvA1WhQY1Vw77Tbm3xPSqKzfQRet8zfvfocXJ29/kZwXn
	 A4Evuk4Xo7ABmOpiIC6q8PIcio+fljV2TrektCyaMJWyWVevjhh+0n0T3ShiqtCudlC1w
	 8a31g2LhpVn+kQAiVhJQ4QbsoTzPVu/UzTeZLgKkf0QegiVuMiIFGKkREBuzr+baldTSf
	 Fk3hv0Pccw/u7/DAk82BXIbjfr63zsPC3ynZ5kvC4TAP+5zrQM3tdUxulFqrJ1mjhxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jopz+aP7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3DD606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jopz+aP7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008830;
	b=fr0LgcK6rqRuFCd81hCBHjjl0LASINA6WwDpuRvySvJh7GaBTPOu+uDLIqBP+THTLDUB
	 YXcIZ9oEQHOFuOU/D2H7p0xE4y3OEoykdV7M8qzy/wjHix0tiMv2rs4ij1srx567Oh+G1
	 U0rLXieBY1MaWvA7oZgI+k+90f/JkG5HlCBx/3/pRRBI1XHH4O7Jpvia+2Pxk89lbynqq
	 R7Jkd2d2cnnQkzxrv6OCT37DNJsEFDFXUe4/H/extpSv5AfdEScVRTT6D8xIqbiaDtTQw
	 IvM8YoH0f6sflH41USI3WFUuPKaSFLTgfn4lMZc9Fk0rb5VL3JTtbUrGnxWE1eAuSFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008830;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=vhcyyiBz6xz66tm//LWEWZ9XmU9vE817YwlPz/L6FyLoeSwX+KV7ul2CGvaXjHB8Zrjp
	 uAgIQEiTKmuWzGVsG0Vmujs7SzPzHXJWfgjx+Hjjl6ArTt80i8iIhPhZEPES/THMotVm7
	 NOUGAFJZgdBUFM0TwCWoadNSae5Tziq8zozJ/qJ1kMhz+YuGNGpjJIKFBWQWIiZpHOkje
	 loR8ecUwH7EyKiv/LIweZcYXNcDPJAEl4Ci+g7DJYO4xtZPr7WBNz3c6Bj7odx98yItcW
	 dW69tWhwueSHK/vobYq+s5nZPqBE8mMS5enLcLVTG3/VF0zv+MtwfTxlXv+2QHBHJOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66A5E1F01567;
	Fri, 11 Dec 2026 17:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008830;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jopz+aP7BcLdFkw8PIKMms2oxNTG6xe7bTAuHGpClbMBRnaBad47UaMV2NLmOgQ8S
	 nfUEghYgzHp33mULnxgkU2xVlZVpFR3+e5Oty9s5r4ElrtDpuxqqa7v0GPB9yon5vy
	 BHTIBlroZ/HnAjDVzzIWAHH20GnMZnpCbP/58oLe0Wb2FBFXmGPG9xndBFtsIAwlrP
	 Zk8Gwz+7ytMsyq/An7NfNvp+yVxhyVYvF1n871HgQU4UzGLgMgQcIB8agpyQEAga3j
	 eS/4EsKEAASfA1b8eDVEPqf9ghbhAVF1r65j0eyJr0Cdt/16vAmlU042I9OgesSan9
	 gjivJ6cWnw7XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E64035292B;
	Fri, 11 Dec 2026 17:07:08 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:06:56 -0700
Subject: [PATCH v5 4/5] dyndbg: Batch static branch updates across queries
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
Message-Id: <20261211-jump-batch-261128-v5-4-7a54acde2ffa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008827; l=3737;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3nDQ8dGv6DiuAB8FPHMmWpoE3ZayR0ivy0+eNK9CmQ4=;
 b=dZkiftNN9yv8gzFTtPLHYtWTH5/Nog/GyuY5gwqjOH3mN8krdBcndXkFKkYNVAGXOEp2rTAnq
 AalaAW9v6FfDlmvPIaq9l+iys/JZ008rekCQPdZnbv1ifQs7n0qQ0GJ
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


