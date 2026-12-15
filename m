Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326013;
	b=MCMJOV4oUQrz5464yz7ZebiOO1rNuBA4GLDA2tVnZ6VYZagpXmJUtmUxLfaB552DgD4k
	 W5Dyw9Q9cAvNpffVfOH7NOKO00pp8G6+0o8RfqTUA2TQZ0fNWwRxws+WVXihL6Ru0Mn3u
	 x/cwl1cxc9gbAEFolv3KpmW+vvEdOEKNiS6rbDNcigbiTmIMp5c3/5Dj23NtZH9WePC7x
	 nHvoLtrTLJV+Sut4lqLNIzPS9tScYDawdw9w06pqJkt1z6cwb7uP2CRigmL36voHflxEo
	 Okjt62PqQTOkogNnyuH5W/1k+kZWyKRvkM9iTQrKc4Y+em2WTHBkeWIdXNfQf1nYpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326013;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kq3VC8kZcXkCaN8zI5qa/t6TKHsScoopR0NBzCbgil8=;
	b=1i0EcmDza0KXYYyIGKCK044+h5ZUrUevYrI2/QrmitED40pWO1G7xNHuyE3ODkvJMoGd
	 NK6CfDCm6uWxwYODYP2jBvulVhJBCbgqYcrC23ssH3rLd1ZN+wOwp3EQwiYNbyxqSYhDo
	 WQvGenlZ/O77EdZVd3qcGyhQ7p8JFsvRMhCUvU/3MF+skSqJjghGLQ9gu6Qg6UQPD6iIm
	 e2SJxSoheWOJB2pY/AiqOeDLMmNbgas6EVuW9XxGPSRUItGYCQXBucMIPamktW4q0+6dE
	 ZWir3ZOGhEdtqlA2IIobS6SmB0oYz6kshWzafxjq6PoHGOL/gRoHsjZM3V8tSMTqosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4GL3EtGT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gn1HLMaO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1388606A326;
	Tue, 15 Dec 2026 09:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1388606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4GL3EtGT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gn1HLMaO
Date: Tue, 15 Dec 2026 09:13:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326003;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kq3VC8kZcXkCaN8zI5qa/t6TKHsScoopR0NBzCbgil8=;
	b=4GL3EtGT/ha+TUob/3jwVdW6WCcIWuEubs+bWfv58xU60mIMwAw+TmPpfOsnjg5XS9jRsM
	h/8Zy7YL9NH6gb1OefvqRpXqbVCtQkbY/g0Lgah2So5VC0O8cckQ14lhCZHq9wQH8SFZph
	jEl4fE63+9zn+Hmg2Rb8ipIcmIs51vDj2fpAEndWpfCwxTCZ2+Iv4uT5vRVsPZytOZ7nRD
	rg9NuGGq3snJMnBsflgq8bdjt//A7ZXPKRst01XyHAjZYY5lfx1hkN0gO4SDLXpTk81yAH
	T6ioUk2R2MCuow6S5gPYkxljHqZQHKSnFt7LwI7rzuDA3wo5A7L6wpM0vfUzVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326003;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kq3VC8kZcXkCaN8zI5qa/t6TKHsScoopR0NBzCbgil8=;
	b=gn1HLMaOP3T8bzRfoUd1b9TuGorbGU5InEkKoBz1vInghaEUYxt3+2EXUsqB5ZZM57GX4P
	ZJr+90vR/NrYqKBA==
From: "tip-bot2 for Jim Cromie" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] dyndbg: Batch classmap param bit-changes
Cc: Jim Cromie <jim.cromie@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212-jump-batch-261128-v6-5-3c6a1664e80e@gmail.com>
References: <20261212-jump-batch-261128-v6-5-3c6a1664e80e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600304.3375513.9875062452335602709.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
Gitweb:        https://git.kernel.org/tip/98b4d9a1ea9e39beb76bd86bf779ceb13e6=
0d5d3
Author:        Jim Cromie <jim.cromie@gmail.com>
AuthorDate:    Sat, 12 Dec 2026 15:47:31 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:05 +01:00

dyndbg: Batch classmap param bit-changes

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
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261212-jump-batch-261128-v6-5-3c6a1664e80e@g=
mail.com
---
 lib/dynamic_debug.c | 98 +++++++++++++++++++++++++++++++-------------
 1 file changed, 71 insertions(+), 27 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 1659c06..be29aac 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -613,25 +613,36 @@ static int ddebug_apply_class_bitmap(const struct ddebu=
g_class_param *dcp,
 #define QUERY_SIZE 128
 	char query[QUERY_SIZE];
 	const struct ddebug_class_map *map =3D dcp->map;
-	int matches =3D 0;
-	int bi, ct;
+	int bi, ct, exitcode =3D 0, matches =3D 0;
+
+	if (*new_bits =3D=3D *old_bits)
+		return 0;
=20
 	v2pr_info("apply: 0x%lx to: 0x%lx\n", *new_bits, *old_bits);
=20
-	for (bi =3D 0; bi < map->length; bi++) {
-		if (test_bit(bi, new_bits) =3D=3D test_bit(bi, old_bits))
-			continue;
+	mutex_lock(&ddebug_lock);
+	scoped_guard(static_key_batch) {
+		for (bi =3D 0; bi < map->length; bi++) {
+			if (test_bit(bi, new_bits) =3D=3D test_bit(bi, old_bits))
+				continue;
=20
-		snprintf(query, QUERY_SIZE, "class %s %c%s", map->class_names[bi],
-			 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
+			snprintf(query, QUERY_SIZE, "class %s %c%s",
+				 map->class_names[bi],
+				 test_bit(bi, new_bits) ? '+' : '-', dcp->flags);
=20
-		ct =3D ddebug_exec_queries(query, NULL);
-		matches +=3D ct;
+			ct =3D ddebug_exec_query(query, NULL);
+			if (ct < 0)
+				exitcode =3D ct;
+			else
+				matches +=3D ct;
=20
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
=20
 /* stub to later conditionally add "$module." prefix where not already done =
*/
@@ -644,9 +655,10 @@ static int param_set_dyndbg_classnames(const char *instr=
, const struct kernel_pa
 {
 	const struct ddebug_class_param *dcp =3D kp->arg;
 	const struct ddebug_class_map *map =3D dcp->map;
-	unsigned long curr_bits, old_bits;
+	unsigned long curr_bits =3D 0, old_bits =3D 0;
+	unsigned int new_lvl =3D 0;
 	char *cl_str, *p, *tmp;
-	int cls_id, totct =3D 0;
+	int cls_id, rc, totct =3D 0;
 	bool wanted;
=20
 	cl_str =3D tmp =3D kstrdup_and_replace(instr, '\n', '\0', GFP_KERNEL);
@@ -654,8 +666,13 @@ static int param_set_dyndbg_classnames(const char *instr=
, const struct kernel_pa
 		return -ENOMEM;
=20
 	/* start with previously set state-bits, then modify */
-	curr_bits =3D old_bits =3D *dcp->bits;
-	vpr_info("\"%s\" > %s:0x%lx\n", cl_str, KP_NAME(kp), curr_bits);
+	if (map->map_type =3D=3D DD_CLASS_TYPE_LEVEL_NAMES) {
+		new_lvl =3D *dcp->lvl;
+		vpr_info("\"%s\" > %s:%u\n", cl_str, KP_NAME(kp), new_lvl);
+	} else {
+		curr_bits =3D *dcp->bits;
+		vpr_info("\"%s\" > %s:0x%lx\n", cl_str, KP_NAME(kp), curr_bits);
+	}
=20
 	for (; cl_str; cl_str =3D p) {
 		p =3D strchr(cl_str, ',');
@@ -685,25 +702,46 @@ static int param_set_dyndbg_classnames(const char *inst=
r, const struct kernel_pa
 				continue;
 			}
 			curr_bits ^=3D BIT(cls_id);
-			totct +=3D ddebug_apply_class_bitmap(dcp, &curr_bits, dcp->bits);
-			*dcp->bits =3D curr_bits;
 			v2pr_info("%s: changed bit %d:%s\n", KP_NAME(kp), cls_id,
 				  map->class_names[cls_id]);
 			break;
 		case DD_CLASS_TYPE_LEVEL_NAMES:
 			/* cls_id =3D N in 0..max. wanted +/- determines N or N-1 */
-			old_bits =3D CLASSMAP_BITMASK(*dcp->lvl);
-			curr_bits =3D CLASSMAP_BITMASK(cls_id + (wanted ? 1 : 0 ));
-
-			totct +=3D ddebug_apply_class_bitmap(dcp, &curr_bits, &old_bits);
-			*dcp->lvl =3D (cls_id + (wanted ? 1 : 0));
-			v2pr_info("%s: changed bit-%d: \"%s\" %lx->%lx\n", KP_NAME(kp), cls_id,
-				  map->class_names[cls_id], old_bits, curr_bits);
+			new_lvl =3D cls_id + (wanted ? 1 : 0);
 			break;
 		default:
 			pr_err("illegal map-type value %d\n", map->map_type);
 		}
 	}
+
+	switch (map->map_type) {
+	case DD_CLASS_TYPE_DISJOINT_NAMES:
+		rc =3D ddebug_apply_class_bitmap(dcp, &curr_bits, dcp->bits);
+		if (rc < 0) {
+			kfree(tmp);
+			return rc;
+		}
+		totct =3D rc;
+		*dcp->bits =3D curr_bits;
+		break;
+	case DD_CLASS_TYPE_LEVEL_NAMES:
+		old_bits =3D CLASSMAP_BITMASK(*dcp->lvl);
+		curr_bits =3D CLASSMAP_BITMASK(new_lvl);
+		rc =3D ddebug_apply_class_bitmap(dcp, &curr_bits, &old_bits);
+		if (rc < 0) {
+			kfree(tmp);
+			return rc;
+		}
+		totct =3D rc;
+		*dcp->lvl =3D new_lvl;
+		if (old_bits !=3D curr_bits)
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
@@ -758,7 +796,10 @@ int param_set_dyndbg_classes(const char *instr, const st=
ruct kernel_param *kp)
 			inrep &=3D CLASSMAP_BITMASK(map->length);
 		}
 		v2pr_info("bits:%lx > %s\n", inrep, KP_NAME(kp));
-		totct +=3D ddebug_apply_class_bitmap(dcp, &inrep, dcp->bits);
+		rc =3D ddebug_apply_class_bitmap(dcp, &inrep, dcp->bits);
+		if (rc < 0)
+			return rc;
+		totct +=3D rc;
 		*dcp->bits =3D inrep;
 		break;
 	case DD_CLASS_TYPE_LEVEL_NUM:
@@ -771,7 +812,10 @@ int param_set_dyndbg_classes(const char *instr, const st=
ruct kernel_param *kp)
 		old_bits =3D CLASSMAP_BITMASK(*dcp->lvl);
 		new_bits =3D CLASSMAP_BITMASK(inrep);
 		v2pr_info("lvl:%ld bits:0x%lx > %s\n", inrep, new_bits, KP_NAME(kp));
-		totct +=3D ddebug_apply_class_bitmap(dcp, &new_bits, &old_bits);
+		rc =3D ddebug_apply_class_bitmap(dcp, &new_bits, &old_bits);
+		if (rc < 0)
+			return rc;
+		totct +=3D rc;
 		*dcp->lvl =3D inrep;
 		break;
 	default:
