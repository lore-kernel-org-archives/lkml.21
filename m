Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544443;
	b=X/LKCYFDPpSbxo5HoJvqR1erxglffqsCiYQqSnxn9LHvWKduDo8mauRjIujWqBtVj6Ss
	 jX+GI/yhdsNzJp/8OXQ/ZVlFcF51JHMthFgeY/TJtjU+nRjWeJrMqNejDgI1xC0uu2IYo
	 Efm6sUYpWmd7GgryN06ZuScXOPDP2iJPXBXaDwb2NWVusX8agp4BS05hbWLDVvVDzjx5w
	 6dKWG2Gjq7cYxqc4ndi08hxEyS1sJM74JE4gxgdae7rvRBbNQNvv8BIO2y+8KVop/AcPx
	 gTY4XowL36/r5BQ/jvArbBZ1W4C7K+/vZ84DDOUhTqne8vWYsqFmgLp3rSvzKT/WB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544443;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRH8e2QRFaHbkny6f3reIks/bvn/znM/SdknzoNPy/M=;
	b=gAkHEbLm0DOiFU/Wujs3nb03ir3anj24TP0Ig7H6r8nr2uwZla8c8V0GaJw9Ro809/XZ
	 245p6IDQKQfKNbgaiKxLjPOOQZ6iPswOyvAzvsW0ua+2P0XvyaxhYywU4BlYWBOLPZ36b
	 DgXdNRqRDxO7qsX3IT6MFG38iUPC+kjcJRQLzK6e9hoXTZhsoCho0lRKHCl2rkgGjQW0D
	 j5UrRn6Yj+prXegILjp0IhtymC6uV19wBqBlmaoiAx5IBar8ytBx8kYhcidFuxmgtveky
	 gZI7hjBgs7VOtTF11KdvEJu/xZ7MkPwZ3KiRlEeWyOfyCDAHIOrGeZ1zwuYtMm2lobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HUz7a6fI;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="cim/Z3TO";
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA6C606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HUz7a6fI;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cim/Z3TO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544440;
	bh=nKnbyOf0Y5nnTk9YyXZ+nm8utNtt3po+k3XGZDKAJA4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HUz7a6fIk5Bw0UDbnyLsYdcrB+73gCnq0XCxe8bftZNQoFfZytgRNBm2y8vUf9oTh
	 s1ZTOsXmELTRJk05N9XfGDklaKmhAFhp5rWzJ/+Ytt5/GrTEF5oEvdlbMOrFjyNchn
	 G8SfbMGij/rinn2tprKYyG9TUK27L2w3hyVs4zUI/pj7ok8ocBTEOqocwbDjXdKfnY
	 lb9awACvELm7jWL10+EtUoqX4vkvfEw4qUVtTGyN7P0HAoiTAGioUvnhQnaXnRktok
	 DzJeNU3GkyMnZl96F1ZYdkg91g0PJMKeU/kEAtIVtAe0TijKL5p+nTlvoODF9PbyzF
	 HhvRGsAXWY+7Q==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id uapqLo7vQ+Comy7IzuZ5bA
  for <linux-kernel@vger.kernel.org>;
  Sun, 06 Dec 2026 08:07:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544440; bh=nKnbyOf0Y5nnTk9YyXZ+nm8utNtt3po+k3XGZDKAJA4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cim/Z3TORTbqo7AJDY3lBaplNsZMj4J/E21Ftiu/Xsubuxv5Dke30vkI2UDU5wSL1
	 VuzyMIxwtkdihLxYVob/UQMTuFj7khyAJiYkQfcflubc0GhZeLEnHpD86Xnqlo0ijG
	 UEfPy8EP2XTKZk/BDbXfUcaF6feeQpTyFIi/QflyrI+kVB6mkOg/+TAviBhl7GzdxX
	 7W7Lmi4GJgjajxMmHoTup8GXFadexuUixdwiHaUeSzCZ0u9UeQOt/hP4LnuArGhDos
	 aFLs7TtDDuvuStGswI7yECebH24FBMet0eGzeOle5riBYFFCDtOvRak7m+XOMo/0PO
	 G0FymQv6y2kNQ==
X-Session-ID: HSCr86xzR7yZOj5TMj9hcw
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: emnwFxMlFqJZ+HmmFAgZ+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id HSCr86xzR7yZOj5TMj9hcw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:07:20 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Fengguang Wu <fengguang.wu@intel.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4] tracing: compare named histogram expressions recursively
Date: Sun,  6 Dec 2026 17:07:19 +0900
Message-ID: <179654229702.483753.11725242665592417659@skku.edu>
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

Named histogram matching checks only the outer hist_field properties.
Different expressions with compatible wrapper fields can therefore share
the first trigger expression tree, which can read beyond records of the
second event.

Compare the complete operand trees before sharing named histogram data.
Bound the recursive comparison to the maximum depth allowed by the
expression parser and its modifier and alias wrappers.

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v4:
- Add the explicit recursion-depth limit requested by Steven Rostedt. The
  limit covers three parsed subexpressions plus one modifier or alias wrapper.
- Rebase onto the current trace/for-next tip.

Changes in v3:
- Ignore the presentation-only field name when comparing constant fields,
  as identified by the Sashiko review. A folded constant is printed as a
  literal and reparsed without a name.
- Rebase onto trace/for-next.

Changes in v2:
- Correct the Fixes trailer to 100719dcef44, which introduced recursive
  expression operands, as identified by Sashiko.

v3: https://lore.kernel.org/all/179633347054.69950.8886355849048927258@skku.edu/
v2: https://lore.kernel.org/all/179632407670.3855722.5777623149223641405@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.15463715908322121429@skku.edu/
review reply: https://lore.kernel.org/all/179643157816.1720715.5946320154470436468@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_events_hist.c | 72 ++++++++++++++++++++++++--------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..94928d8f4919 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -92,6 +92,7 @@ typedef u64 (*hist_field_fn_t) (struct hist_field *field,
 				void *event);
 
 #define HIST_FIELD_OPERANDS_MAX	2
+#define HIST_FIELD_DEPTH_MAX	4
 #define HIST_FIELDS_MAX		(TRACING_MAP_FIELDS_MAX + TRACING_MAP_VARS_MAX)
 #define HIST_ACTIONS_MAX	8
 #define HIST_DIV_SHIFT		20  /* For optimizing division by constants */
@@ -6474,6 +6475,57 @@ static bool compatible_field(struct ftrace_event_field *field,
 	return true;
 }
 
+static bool compatible_optional_string(const char *str, const char *test_str)
+{
+	if (!str || !test_str)
+		return str == test_str;
+
+	return strcmp(str, test_str) == 0;
+}
+
+static bool compatible_hist_field(struct hist_field *field,
+				  struct hist_field *test_field,
+				  unsigned int level)
+{
+	unsigned int i;
+
+	/* Three parsed subexpressions plus one modifier or alias wrapper. */
+	if (level > HIST_FIELD_DEPTH_MAX)
+		return false;
+
+	if (field->flags != test_field->flags ||
+	    field->fn_num != test_field->fn_num ||
+	    !compatible_field(field->field, test_field->field) ||
+	    field->offset != test_field->offset ||
+	    field->size != test_field->size ||
+	    field->is_signed != test_field->is_signed ||
+	    field->buckets != test_field->buckets ||
+	    field->operator != test_field->operator ||
+	    field->constant != test_field->constant ||
+	    !compatible_optional_string(field->type, test_field->type) ||
+	    (!(field->flags & HIST_FIELD_FL_CONST) &&
+	     !compatible_optional_string(field->name, test_field->name)) ||
+	    !compatible_optional_string(field->var.name,
+					test_field->var.name) ||
+	    !compatible_optional_string(field->system, test_field->system) ||
+	    !compatible_optional_string(field->event_name,
+					test_field->event_name))
+		return false;
+
+	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
+		if (!field->operands[i] || !test_field->operands[i]) {
+			if (field->operands[i] != test_field->operands[i])
+				return false;
+			continue;
+		}
+		if (!compatible_hist_field(field->operands[i],
+					   test_field->operands[i], level + 1))
+			return false;
+	}
+
+	return true;
+}
+
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6481,7 +6533,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 {
 	struct tracing_map_sort_key *sort_key, *sort_key_test;
 	struct hist_trigger_data *hist_data, *hist_data_test;
-	struct hist_field *key_field, *key_field_test;
 	unsigned int i;
 
 	if (named_data && (named_data != data_test) &&
@@ -6506,23 +6557,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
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
+		if (!compatible_hist_field(hist_data->fields[i],
+					   hist_data_test->fields[i], 0))
 			return false;
 	}
 
-- 
2.43.0

