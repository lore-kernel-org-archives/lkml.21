Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163432;
	b=47Z5KU9NKMXyA3Y2/P6xf8ei9r9CmH1XYvUe4oGL1wUGUc9TXEMyTjfsrjN6bOa0YDwD
	 GzqP4U2Shb/g1xPspZhSghfEZ53S+SStpK3DIq+zqnDfCX9Qt2SVgUw2fE15mOT/qxocq
	 kbYlGoqs99zg0uzKHcJ02j8aFbd2DdqTQ8wkS+oJKJdpnhfjlua9A/z/owNm2OZufzw/T
	 QNn4BsCmgjJ8XHAMwZDARjWY1toh2oapALBkOcBqptnMtCsAc4UiviFmgNPOy2F9aMQuy
	 gv+nH85I62KgQ5bKyQcdtphHWXLIJj1gktRzkUr6kK/Wem7v1NKd9Cxbz6omWDiO/Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163432;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M5qoyM9zLpbqZhzC2XiW200upj//DGEpEq9wyXIQ43k=;
	b=VG3M7tHDW+3N3NMB5Uz+eVXGqq9jZ0MuUkVDtskiQ0P6LSjRTTsULbJwSaAexuCbwEfC
	 PyvLrER/0LxNjkQ5urovXTM0jmr0vRR2PH2mH4xcDrKkn8GGoUhU8dA/lnlpA6auKz8HV
	 CAcbhEkSEERSwE/2CuHwxtk1b3c8+cDoAfCtN/aiUE/57uGQDQ1/EznzmY85xmGjf3rmi
	 SLo1o3IqVwVhYFzzyGtkq/+7sPgdW9Xr8cJfBH2TwkRqfS3wbaz5tI2FkKd89PzGp+aoW
	 CX9cFoKarco6TusGSuD/CsgzsVHj8XId4w/zd8smtnbiVuj5z/E1VnSSRZpv9OQ57dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=UYGzi9fm;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TctV8KaV;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98013606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98013606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=UYGzi9fm;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TctV8KaV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797163424;
	bh=WwIn6VpVTEZMw2mnonDv4i7d2bsHkjSgahoqZhLqUKo=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=UYGzi9fmOdAur8DdSs2nuIKLqskpG8fZvd8OWQ7lHRRMkapVtm512Z17t8ObV6ffM
	 Q8Y+60rVW/HZg9CDfU4cDTF6GHlBfpd/zKyHKDw/lUpSz1Pf8JYy6N+ZvA2VsUBWAX
	 /TR/HdAtalm9XocHq14N0bUf2eInbAbJ2mwqg1pPXGFlemJtxDoPNf9tpOs9sKEmn+
	 SSz8iq4QdsPoROQFtUwY23BRWlLBhiEPKw13ZHPy+0+LDYEBx8Yfydn7zCQP0ljANT
	 YwJt70Z56n87Q+2Q6zx8QX1ZAmPfrmrCEHfHMiSaVP1QiAKYqibK7rsCh740Q6i41P
	 vrXxSmsea+1Ew==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id nKF2PBrDS42Oyg4Ah8p0rg
  for <linux-kernel@vger.kernel.org>;
  Sun, 13 Dec 2026 12:03:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797163424; bh=WwIn6VpVTEZMw2mnonDv4i7d2bsHkjSgahoqZhLqUKo=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TctV8KaVm2w6pTwAcMXCdskD9hs2BqkmE9NTcED/RyzVbXYGU93Qj/LxSeNflQ1RE
	 R/GlV9IZEFs+xt1vDQiZYtxsT24WP8pTR4NJC4FG5TQWbWWEVrh6usvsiBJPBNiSRC
	 lp7aLiZb/V+9czkGJm7r8ugoQ7uNUXkO3+iWG1/ew+ACpOJfhm0kgj+6q0v6yCOnTp
	 d9OKAgsdJdaDz3jGe7XdSX9mWIvyBVZlWNmqnz0OSOFG0Y++xckhPceBnaL4wPssFQ
	 cMDobKGNQfFGktaxvtIfXV6DYcDUTKTgEpCV5EH1UGTYuP+H6NUIeSQwcM4ttq63Db
	 ISpxkD0R6k1qQ==
X-Session-ID: nTO91V-8QGi0CkqraiDM0Q
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YmnqKxblFqJZ+HmqKogw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id nTO91V-8QGi0CkqraiDM0Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 13 Dec 2026 12:03:43 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Fengguang Wu <fengguang.wu@intel.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] tracing: Compare named histogram expressions recursively
Date: Sun, 13 Dec 2026 21:03:41 +0900
Message-ID: <9f1532b12d7349033922691e16dc87772b9fc190.1797148495.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797148495.git.kyuwon.cho@skku.edu>
References: <cover.1797148495.git.kyuwon.cho@skku.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hist_trigger_match() compares only the top-level hist_field of each key
and value. An expression field keeps its subexpressions in operands[],
so two named histogram triggers whose expressions differ below the top
level, for example in the event fields they read, still share the
histogram data. The second trigger then evaluates the first trigger's
expression tree on the records of its own event, which can read beyond
the end of those records.

Move the per-field checks of hist_trigger_match() into a new helper,
compatible_hist_field(), and have it compare the operands of each field
recursively. Bound the recursion to the depth the expression parser
allows: three parsed subexpressions plus one modifier or alias wrapper.

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_hist.c | 105 +++++++++++++++++++------------
 1 file changed, 65 insertions(+), 40 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7fd65fabfc68..7e7aa567ab8c 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -92,6 +92,7 @@ typedef u64 (*hist_field_fn_t) (struct hist_field *field,
 				void *event);
 
 #define HIST_FIELD_OPERANDS_MAX	2
+#define HIST_FIELD_DEPTH_MAX	4
 #define HIST_FIELDS_MAX		(TRACING_MAP_FIELDS_MAX + TRACING_MAP_VARS_MAX)
 #define HIST_ACTIONS_MAX	8
 #define HIST_DIV_SHIFT		20  /* For optimizing division by constants */
@@ -6482,6 +6483,68 @@ static bool compatible_optional_string(const char *str, const char *test_str)
 	return strcmp(str, test_str) == 0;
 }
 
+static bool compatible_hist_field(struct hist_field *key_field,
+				  struct hist_field *key_field_test,
+				  unsigned int level)
+{
+	unsigned int i;
+
+	/* Three parsed subexpressions plus one modifier or alias wrapper */
+	if (level > HIST_FIELD_DEPTH_MAX)
+		return false;
+
+	if (key_field->flags != key_field_test->flags)
+		return false;
+	if (!compatible_field(key_field->field, key_field_test->field))
+		return false;
+	if (key_field->offset != key_field_test->offset)
+		return false;
+	if (key_field->size != key_field_test->size)
+		return false;
+	if (key_field->is_signed != key_field_test->is_signed)
+		return false;
+	if (!!key_field->var.name != !!key_field_test->var.name)
+		return false;
+	if (key_field->var.name &&
+	    strcmp(key_field->var.name, key_field_test->var.name) != 0)
+		return false;
+	if (key_field->fn_num != key_field_test->fn_num)
+		return false;
+	if (key_field->buckets != key_field_test->buckets)
+		return false;
+	if (key_field->operator != key_field_test->operator)
+		return false;
+	if ((key_field->flags & HIST_FIELD_FL_CONST) &&
+	    key_field->constant != key_field_test->constant)
+		return false;
+	if (!compatible_optional_string(key_field->type,
+					key_field_test->type))
+		return false;
+	if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
+	    !compatible_optional_string(key_field->name,
+					key_field_test->name))
+		return false;
+	if (!compatible_optional_string(key_field->system,
+					key_field_test->system))
+		return false;
+	if (!compatible_optional_string(key_field->event_name,
+					key_field_test->event_name))
+		return false;
+
+	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
+		struct hist_field *operand = key_field->operands[i];
+		struct hist_field *operand_test = key_field_test->operands[i];
+
+		if (!operand && !operand_test)
+			continue;
+		if (!operand || !operand_test ||
+		    !compatible_hist_field(operand, operand_test, level + 1))
+			return false;
+	}
+
+	return true;
+}
+
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6489,7 +6552,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 {
 	struct tracing_map_sort_key *sort_key, *sort_key_test;
 	struct hist_trigger_data *hist_data, *hist_data_test;
-	struct hist_field *key_field, *key_field_test;
 	unsigned int i;
 
 	if (named_data && (named_data != data_test) &&
@@ -6514,45 +6576,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 	}
 
 	for_each_hist_field(i, hist_data) {
-		key_field = hist_data->fields[i];
-		key_field_test = hist_data_test->fields[i];
-
-		if (key_field->flags != key_field_test->flags)
-			return false;
-		if (!compatible_field(key_field->field, key_field_test->field))
-			return false;
-		if (key_field->offset != key_field_test->offset)
-			return false;
-		if (key_field->size != key_field_test->size)
-			return false;
-		if (key_field->is_signed != key_field_test->is_signed)
-			return false;
-		if (!!key_field->var.name != !!key_field_test->var.name)
-			return false;
-		if (key_field->var.name &&
-		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
-			return false;
-		if (key_field->fn_num != key_field_test->fn_num)
-			return false;
-		if (key_field->buckets != key_field_test->buckets)
-			return false;
-		if (key_field->operator != key_field_test->operator)
-			return false;
-		if ((key_field->flags & HIST_FIELD_FL_CONST) &&
-		    key_field->constant != key_field_test->constant)
-			return false;
-		if (!compatible_optional_string(key_field->type,
-						key_field_test->type))
-			return false;
-		if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
-		    !compatible_optional_string(key_field->name,
-						key_field_test->name))
-			return false;
-		if (!compatible_optional_string(key_field->system,
-						key_field_test->system))
-			return false;
-		if (!compatible_optional_string(key_field->event_name,
-						key_field_test->event_name))
+		if (!compatible_hist_field(hist_data->fields[i],
+					   hist_data_test->fields[i], 0))
 			return false;
 	}
 
-- 
2.43.0

