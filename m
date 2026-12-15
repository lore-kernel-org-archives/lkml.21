Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326013;
	b=3bLwoD/TQcOM59r142lVqbxziC6MDFQfQl5BSkvUqJ2LNls/PwoNCB0BDCCmSp2sdtmx
	 QtoVoj8iqcIhbRMNFnqZsOfc6/AJgJobeT/mBHkxd83mg8y8R2y8X0XB5egc0GeB4MVNv
	 YGaxgy4DihouedL9nI5Sd9d8KUx+OZgYZgQuufBam6vR/XlmQYchr3wI/otb53DCCOtWl
	 CMV7S8b8HruYSqtI2nAE2agjPLoxUosgcg9VHK3DxQ57x7OtlAfQaTymm/pVWpQMMooKT
	 T23qv71bNhCXSuGleLby0rMGbVWjwEMAPMBrf0XL34OVUCOlQUzwz07Q4sgHkObsxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326013;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=gb1d3go+QOBlZ/FLwH74RPyGKw0aaK201l7ww3H+E8Y=;
	b=TC3C8GkX4ogvfjpMVH2C9CxfIhWmg8ZuOs6fPbr6LU15Gv/WrALQuzVL/NzgkxsnT+jz
	 0MTtu538AhOINNWmswPavSjgpMvSjOzfcbegBI+XpGZSrpGPkgehna50ugqOOv5r5UM+l
	 PQmSLhH62MffeNNTso65as44uLTCpsa8ePNExJOpL/jGtKowcIybZ35+po9VC7oApMk5c
	 XO6fJvClf6qvyqoeGzrrC8ha8kocJBoI3nNxo0kDBjPU2lIWrBR5js10TaVndyWpwM2q9
	 QWrlAow/AFKjyKFtexspJWp3+Y1luE3hoeEgwoEmp1Bq5/jB4QzNDKxDufwkW1gcYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Fg/AGfh/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZDV01O03;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14BA606A327;
	Tue, 15 Dec 2026 09:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14BA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Fg/AGfh/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZDV01O03
Date: Tue, 15 Dec 2026 09:13:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326003;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gb1d3go+QOBlZ/FLwH74RPyGKw0aaK201l7ww3H+E8Y=;
	b=Fg/AGfh/TnZ/7wTAi6+/o525jCxazDH/M4lkQhILmfVNb4r2DbRLPRunU5zlit0sctBaw2
	8xYFot6HrRjIm91r9ydbJ7TgYLKu96s/Knc2Loozder81S0M8n5HTIfFjmLU7xe912GPrW
	/hfzwccKEAbGij3cCXK41UzUsSr+PXgbOGmmUQqHw57Q0UvofGK8KD8D1OwPudFDh6jWz9
	Ae1tYnKBK5okuGbuQKPuX0Xi+9xGiyF7KgqRrBzlS8Kub/KmYcnyxVN7EoRAkkSy1d/Pn0
	UVGAKb1kDujR3ppe7TEH+NRz5SeN7oOTTuFOwoMj0KWX/uvL3X0Jn/M6k1aWQw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326003;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gb1d3go+QOBlZ/FLwH74RPyGKw0aaK201l7ww3H+E8Y=;
	b=ZDV01O03MCDP/n0LiE9NqZQzzHbb0WjqU3UHbWQ8le5H6b59jkpeunR4fcAfb3ff7K+3Ak
	sa7ZAkD5hoMiIIAQ==
From: "tip-bot2 for Jim Cromie" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: locking/core] dyndbg: Batch static branch updates across queries
Cc: Jim Cromie <jim.cromie@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212-jump-batch-261128-v6-4-3c6a1664e80e@gmail.com>
References: <20261212-jump-batch-261128-v6-4-3c6a1664e80e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600330.3375513.15304200405725090185.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     efd7b1d2a32959c3a1d58e3c6b78379979c69d24
Gitweb:        https://git.kernel.org/tip/efd7b1d2a32959c3a1d58e3c6b78379979c=
69d24
Author:        Jim Cromie <jim.cromie@gmail.com>
AuthorDate:    Sat, 12 Dec 2026 15:47:30 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:05 +01:00

dyndbg: Batch static branch updates across queries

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
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261212-jump-batch-261128-v6-4-3c6a1664e80e@g=
mail.com
---
 lib/dynamic_debug.c | 42 +++++++++++++++++++++++-------------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 18a71a9..1659c06 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -170,7 +170,7 @@ static struct ddebug_class_map *ddebug_find_valid_class(s=
truct ddebug_table cons
  * Search the tables for _ddebug's which match the given `query' and
  * apply the `flags' and `mask' to them.  Returns number of matching
  * callsites, normally the same as number of changes.  If verbose,
- * logs the changes.  Takes ddebug_lock.
+ * logs the changes.  Caller must hold ddebug_lock.
  */
 static int ddebug_change(const struct ddebug_query *query,
 			 struct flag_settings *modifiers)
@@ -183,8 +183,9 @@ static int ddebug_change(const struct ddebug_query *query,
 	struct ddebug_class_map *map =3D NULL;
 	int __outvar valid_class;
=20
+	lockdep_assert_held(&ddebug_lock);
+
 	/* search for matching ddebugs */
-	mutex_lock(&ddebug_lock);
 	list_for_each_entry(dt, &ddebug_tables, link) {
=20
 		/* match against the module name */
@@ -263,7 +264,6 @@ static int ddebug_change(const struct ddebug_query *query,
 			dp->flags =3D newflags;
 		}
 	}
-	mutex_unlock(&ddebug_lock);
=20
 	if (!nfound && verbose)
 		pr_info("no matches for query\n");
@@ -573,26 +573,30 @@ static int ddebug_exec_queries(char *query, const char =
*modname)
 	char *split;
 	int i, errs =3D 0, exitcode =3D 0, rc, nfound =3D 0;
=20
-	for (i =3D 0; query; query =3D split) {
-		split =3D strpbrk(query, ";\n");
-		if (split)
-			*split++ =3D '\0';
-
-		query =3D skip_spaces(query);
-		if (!query || !*query || *query =3D=3D '#')
-			continue;
+	mutex_lock(&ddebug_lock);
+	scoped_guard(static_key_batch) {
+		for (i =3D 0; query; query =3D split) {
+			split =3D strpbrk(query, ";\n");
+			if (split)
+				*split++ =3D '\0';
+
+			query =3D skip_spaces(query);
+			if (!query || !*query || *query =3D=3D '#')
+				continue;
=20
-		vpr_info("query %d: \"%s\" mod:%s\n", i, query, modname ?: "*");
+			vpr_info("query %d: \"%s\" mod:%s\n", i, query, modname ?: "*");
=20
-		rc =3D ddebug_exec_query(query, modname);
-		if (rc < 0) {
-			errs++;
-			exitcode =3D rc;
-		} else {
-			nfound +=3D rc;
+			rc =3D ddebug_exec_query(query, modname);
+			if (rc < 0) {
+				errs++;
+				exitcode =3D rc;
+			} else {
+				nfound +=3D rc;
+			}
+			i++;
 		}
-		i++;
 	}
+	mutex_unlock(&ddebug_lock);
 	if (i)
 		v2pr_info("processed %d queries, with %d matches, %d errs\n",
 			 i, nfound, errs);
