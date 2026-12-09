Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777264;
	b=hN/6hey+PU20Xz4WfL4BMqevRd//V3XBSmLH+jHIDlsG9OIAR1LsDKHzMx4hWRAv1e4Y
	 ax7N/P6Poe1Gt7CWVZm4OpjLRrsabjMZtZPrIRlZLQnU8gTclosvQsk9Haco+RhQvhs2U
	 UNloC4bQ6Gfox39YWREIPxNycvXrH8fudrqzf6AmaamNJjoVkgommvhWbbWLM4TrhqNL4
	 iDSrmnyWAJPSXOtSmj7tBlZxOczKFlX43LtgNkcRg0WF1i1l1fdNvp66rD+JtWcDdCgH4
	 b70rO+PnWq6VFri6Ilt5sKRs2aEeYzs19+3ajiJOx9wLkxkZZ/NL3b3XCtuVUhKDV8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=BS9SI+lFUlDgBQsISAABzIuiMZOsVIyzfHEVZONfIUG4soFFCzS0wheBKw5edxfajyof
	 wV4mWOVSP1vHWamlcAC3P+h3YGhl6TnPIMzydE/wUOoW+MNJZIory4QnswYLc4JW2xNMu
	 0PX1MVz0zsLP3MQMz8g4BWfD1+3jnbeE6Im6eqBxz8KeirLQncMAX1RbbHe6Ka3H493Yt
	 2O4lTPhlsJTHn6E35/XNTygylAqNwnZspisAsVF5eTYXgzypOZgi+XqDgGJueQd2cfJd+
	 zSpSddMFrHFAJu6hAJ1iH2S9UkJmb3GxH726nfF06qs+/TTDvS1LRbPsGm7TLUC2RLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eg/fw9Qh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD42606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg/fw9Qh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796777264;
	b=z+nK1rjG9hdo327DnMGvWmYbEvJzGIRnwI7ntnGEVqUJgq2oLEKEwpzEgbreszYwkBkO
	 HfQBSMXkLs0fg4P651kAGuP2Z7Xg2IYSEc21QRtubYfkkJN/UadTGETWaX7J8F0D8/MFo
	 TP0EPlBao63f0C1XUZwNkzJXjSWYny1pjYeC52tyxDThNobDIMQdqwERFw3E7PIafIQwB
	 J57uwWok2tNAxJpPmfr6hviVIjEdpaoDGrUPFSmnMNsCxBi3SHlOIXcS5eKnMVseBI5GC
	 6VrQNTcewDWNndYeZDqcCyIE1EdNBj2xfXY+mC+ZDaCgFYTtIc91bC/7eRAM3+iCqfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796777264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	b=zUIZfjTQC/R9CkFMOpYiVT21qz02oAemrXIF9uObeyp7lnhnEI73cxuOyjCmQ2uWFORL
	 2S8DppNDhDrv6AUSjqu33tSvlap2vIx5Pu00MySKG5HYkO23nMN/swY6YhnnyHBh3Fk9J
	 5IGFiRHBH8h/TgMdpHisvI/EDe6s4bsJPI6RTjY+ATvuAYsrOgHAlwa6xw5idaEJfFic8
	 IM/7Ut9gM4hHQZkCJiNDVdnlbKdvjrjwf+FOuXwv3k2YOmSeMbIlyyr8j2+W3v6xxpymG
	 4BL3wDxDMOHpl4gV9qd0rMOYzlbW/tlX3CpGzqQGVXiw2gQNtFMDN0fyvm6m/slf/7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13CDB1F00A07;
	Wed,  9 Dec 2026 00:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777264;
	bh=eff8tEMaIEavOqMSrzz90EtmSs50s3bZl8lU03blAxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eg/fw9QhLEP0r1CllB1t5bOM4hJ9JpOhoIwWO5PEOt6M85LEjiK4L/2ecXtj9X7No
	 5t18ayhTUHVRFTgsIV7GThGBLKn1q4Lw1iI30r3qkoqb5asPp8H/EvO3ahmqsgeuJ7
	 Hzmb6gKzgEv7IjNH23lHRuC5KpAmzWQsolFhj2zcO24kVUKnPMWUN+zOJtIU+B+/jW
	 vj1iWXVXSk1+f+3MLk3rI+0JmLGdIkyrmHUvFID4g7lTxttFOMZMKe6dkoxKic1uO2
	 new23yvDHtLH5AGtPcHiScX25cshBwYngslYCg5ncDoYijSLM+XeSRUtELhasthmcj
	 +bDsNu61MceMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 905E251652;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 17:47:32 -0700
Subject: [PATCH v4 4/5] dyndbg: Batch static branch updates across queries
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
Message-Id: <20261208-jump-batch-261128-v4-4-8ed8e73f9dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796777259; l=3737;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3nDQ8dGv6DiuAB8FPHMmWpoE3ZayR0ivy0+eNK9CmQ4=;
 b=7iohufbqysOjmpnUBFUUMHY9hzL31Ei4VtqMzwnXrB9UIr9s3XeJr9G2k+Wtp3kVthc6OhX98
 Ttycpg8uFrvAqcNz/k0lySE3XaClhIlPaCOGTkGhQRjII8qgid5nJi3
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


