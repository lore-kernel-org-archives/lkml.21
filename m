Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586217;
	b=evrQ0v1p62cbDbY9PFPqeojzdAbDh7/q9Hr/BxrBaC/q3Cm9YXUvU1WBmY46fHODnDhD
	 1btEMx3Af1xTnetYc/l6VrkW8q8LYtZyOTtllXufvhZ/9vLrMHawWHvahsUn5wIiA3RAD
	 aIKio5anIaf1r5nsOj6lBJ1WDNONPMoXKdStY8/ni1j+yOe8Twv+xusU0uXmuS6VV41B0
	 9tgq0svuuVIkf1J/HghMj4SIfvV9GYyaaVA2bhT9YTEDOVThP5dY48Ls2i96xwRhfDr5U
	 y3HyqiJmfp2WGJ6aFi8P/cOWnQsAxUEYooEB/floZqPA5JFNjccf0y+LkY+rJL2SuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586217;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=paj0UZvBWjq9pKTycZw52vQ7JZQ/q4wKBWOV5YIvDhE=;
	b=ekIbFVbGrsN31KJ85xMVF2E5UD2PSBib1X7fbi+BJdndSfBLym9pkWVfQAyGEhiOK2D6
	 I79pmHMHNxfAxGLEzCBVwF1OvEOP5i/6jvVvyLLUxIJyshvYZdNGK3APGvYp9Ax3oHtW/
	 nVQpAe/uIHG0edZ4Im1dgXUOteco1h12T3344nZcS3Qoa0LVObcUgjgm9rKlKYwMJa/dA
	 OuT++6wkCYvruNUvbeT+lAqBuR5UDUCDoAdRpGG2eVv9qyyvO4xRXl/U7OHZvQaPzev71
	 CDBfl3QefYheHUEZF5geKBFnzPrLQntyQi3aSXlZKltWd9z6e2Va0JeZ5hv9NEk4l3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+H9NQHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741F1606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+H9NQHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503131F0093B;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=paj0UZvBWjq9pKTycZw52vQ7JZQ/q4wKBWOV5YIvDhE=;
	h=Date:From:To:Cc:Subject:References;
	b=M+H9NQHqhvIpdraOGerw5erQvGCmd65xH8ayjwfRosIioSOR2Cw02+285+uo28BgT
	 omD/Fu9dCfNtT9WgPr1IyetVc4x4jP0iuj4LQCTBh1yoToq5tSB4b/DYV66J8mprZj
	 mnGo4fWvIQHFmOFPH2wrCaw64dVJsEPxs+E0YzLt+iZCUwqJsPK11BpWpu/+IQv+Wl
	 5aR+0yE8mODbEl/T9rsUWteGS/P7hyipbd3/mkDhS96XTmtCIuhVcSReCNmVob8fPF
	 pqa015pNVKWAPzep1kCTmRJCacf0B/RXg7tIrDThgQY5+DPwD0QA5B+/5dlFODRBAN
	 4+RWL929W5ArQ==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xaI92-000000009TY-2PKb;
	Sun, 06 Dec 2026 14:43:36 -0500
Message-ID: <20261206194336.386436336@kernel.org>
User-Agent: quilt/0.69
Date: Sun, 06 Dec 2026 14:43:14 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 1/4] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
References: <20261206194313.417562191@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: David Carlier <devnexen@gmail.com>

regex_match_end() assumes the length counts a trailing NUL, which is
wrong for a __dynamic_array() of char. On xfs_lookup,
'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".

Replace it with regex_match_end_str(), which uses strnlen(), for all
MATCH_END_ONLY filters and give that the regex_match_end() name.
Rename regex_match_end_dynstr() to regex_match_end_dyn() to match.
The char pointer path passes strlen() + 1, so it is unaffected.

Link: https://patch.msgid.link/20261204040238.5221-1-devnexen@gmail.com
Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 0666d12c2afd..2b040131fd90 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1083,16 +1083,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 }
 
 static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
-static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
 
@@ -1106,7 +1096,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -2006,18 +1996,12 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
-			if (pred->regex->match == regex_match_end)
-				pred->regex->match = regex_match_end_str;
-
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
-			if (pred->regex->match == regex_match_end) {
-				if (!field->size)
-					pred->regex->match = regex_match_end_dynstr;
-				else
-					pred->regex->match = regex_match_end_str;
-			}
+			if (pred->regex->match == regex_match_end &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dyn;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
-- 
2.53.0
