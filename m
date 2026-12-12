Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067576;
	b=oRp5vmd15WiD4b7+W6DuECmitL7R0wVu0mcQ29Qjo/KIbv2Wn4/80u5N2368PqLU4qIV
	 s/52LSqumMBt8cNCQK3XMCvHWXM0HhsbgARq+XbnZSTItrsK6sv1rWiqq54XzP+cgz+p8
	 gNuZFVMZg7VCRKUjtnI+wKqZi2srsMHnLmw1wFrxavnylz/oSXrg6xERuUL7jQN+M5YjX
	 7N4DWMn+95iF0BbUYgOX5KUckiuijcsZGKde/cCRw1jCptTovXit8zEXG6jn9aO7bI/nw
	 X/KHGtoWaU4ijRrzJiLtNub3Kj/Jb5MK3kjFGAnNC3u2X42X6PFnJPB8P/blRWqy9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067576;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JldC/GEZltX/QB/Q+sg1WFubyQnVGhAp/jhsczZbtCg=;
	b=UJ0WRhwuB5tp+tn1rCZy9Mc8KTQ0UwNPL3r9K66dzhw0kgyhN8hXa1jFw3pIP27MMhcl
	 Q6MupZGlQirEISg9eMvOx+y185ZQj39/JnPQlcczUiWHspycIrvzsOq6/0Yfw7LR3qBvB
	 74aCeIZRf+ksw1jDp3nt4WnKPpLcKLQ75q1sfyf70D94cw9Ga9aWlGL+lF/I2Mdjt2Rxu
	 ksnBtw41y1YHS8xqoBB/UhnW9r9GvRW2YekJQ4Dg3T/YT1frycBs/BOXOMa1B9bWZXd+k
	 FydEC77qXC6cONWcEl33lFDTq3TGJnlCEjo6iH8/oS+zZZH6OwKGm5gn8xLT7y9qKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Aj3Vyk+g;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TsxbW52y;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED7D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Aj3Vyk+g;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TsxbW52y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067573;
	bh=20E3jf+ZwvW1s/qPaXB34GSzKEKm+jon6dP926mwcPE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Aj3Vyk+gQut+gOG6pdIB4iXjbJC6VL9P37y90u+NyccHKyz7Tr8P0eQzux6jPu84j
	 t5YhmAdmma4DgerRklvH/PcESRnXBujWSLAt0ZFBheCpMKJGMHr5cgu/NX6IE3p3iB
	 lkPLRhljvirU2DsWtX7osCKSVMrGVOye3qATG7y7SuUypUBL0aCC8f6OzmaE4rHMI0
	 3AtXEaHgBtLPI1bs9Cf/JQNDjnDFLMarhlGfXt6eXDlRCmdsxEdSKtePiu2vRaOz+U
	 nRcPyFzRvMK6O4W5nXSXtsPREyFRUmR6hHxPyEjOjya5m/u6bJt8ML0yiZQ4AufTGZ
	 LDngSxj33ZuMQ==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 4KYjsX6UQj2rjaWMer6mcw
  for <linux-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067573; bh=20E3jf+ZwvW1s/qPaXB34GSzKEKm+jon6dP926mwcPE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TsxbW52yh1nDjeD5NkNwvWyizswlTMr9kHzf3kSIyYzx59W/byOGd4tivDrxiCUDw
	 rxmpujSS19gMu2Y/ARBnb1xSJ+SeoP2j0VL1Wo/aw+yh90TIIzSIfKV640u1FB8ICc
	 g2agNXHRVL1g6QCZat22V7/etyCXwAWkiLIPElSolO+FIr9A7EZsRLBsCha+jCpXjw
	 oA3T6U1zj4lMdPJ1LRAZ65C3KEO42J7wI2uuF5U+qW6FoRaLjWypFBexBKyQ5Ai6Vp
	 3IAYX1HFYRrgtwqc43I1s+d9IVFdmCFjiUhToskmqSR+q+I8kVrVFf+YqoTtIOMoPs
	 wWMGwXVAZrigA==
X-Session-ID: cXZz8VIPSnS7W22el8P6TQ
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZYqKAblFqJZ+HmZFqu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id cXZz8VIPSnS7W22el8P6TQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:12 -0000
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
Subject: [PATCH v5 1/2] tracing: Compare more hist field properties for named histograms
Date: Sat, 12 Dec 2026 18:26:10 +0900
Message-ID: <c3b7173ae2e8ef7019ff53768d4095dc3f11c27f.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

hist_trigger_match() decides whether a new named histogram trigger can
share the histogram data of an existing trigger. For each field it
compares only the flags, the event field, the offset, the size, the
signedness and the variable name. Fields that differ in their function,
bucket size, operator, constant, type, name, or in the system and event
of a variable reference compare as equal, and the new trigger then uses
the fields of the first trigger on the records of its own event.

Compare these properties as well. A folded constant is printed as a
bare literal and reparsed without a name, so do not compare the name of
constant fields.

This is also needed by the following patch, which moves these checks
into a helper that compares the operands of expression fields.

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_hist.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..c8a966b21d82 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6474,6 +6474,14 @@ static bool compatible_field(struct ftrace_event_field *field,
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
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6524,6 +6532,27 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 		if (key_field->var.name &&
 		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
 			return false;
+		if (key_field->fn_num != key_field_test->fn_num)
+			return false;
+		if (key_field->buckets != key_field_test->buckets)
+			return false;
+		if (key_field->operator != key_field_test->operator)
+			return false;
+		if (key_field->constant != key_field_test->constant)
+			return false;
+		if (!compatible_optional_string(key_field->type,
+						key_field_test->type))
+			return false;
+		if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
+		    !compatible_optional_string(key_field->name,
+						key_field_test->name))
+			return false;
+		if (!compatible_optional_string(key_field->system,
+						key_field_test->system))
+			return false;
+		if (!compatible_optional_string(key_field->event_name,
+						key_field_test->event_name))
+			return false;
 	}
 
 	for (i = 0; i < hist_data->n_sort_keys; i++) {
-- 
2.43.0

