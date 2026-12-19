Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681952;
	b=qKAhg4WzX26vfJPlPzSE1AEC39jyLdFkOCmFrQi0wRhF+mCObkXyro20UVaL6rBZp7lN
	 7mgofBZCvzww6/de+v8BcaYRN2ThNYELtK5NhpVUgfz4658Gu8exsFZrrfbw6p/PzzC9E
	 P62xVY5FKeu5lXu6PRwh6HbzFr2KdTbZGKDfdYumg2bN0VRsSwa37zccKrfC/nWKQkHiD
	 8m4VMG8hifSd2DW52EkV6Tl3lSPewS9AAWYRhV2zHmj++NLGTz+zAyXgdKtd6aZOBlNwk
	 PNdtn8jg1f5NI9UOLDFiGmGlGFFeykTJpRcA+O9iKw+dW5KH2j0foeQvN7lhZSt+x3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681952;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=ztWhPHaK+ixL6zCHVeC4JZBFuCOWVLYpw2uj1NwuA/k=;
	b=xHPnywjRW4FYROk85hPq2yGK1BwyPumweCyVZE6I77ssw/BYyi/NClJ5EsEwoshJO7zM
	 qDvGfMKBb2duARHoFml0LzDsXUPrdQj11RIVtck6r1iisFjY0XDo3+nmaiw3/MVfj21tF
	 3th4l8QnGFwDJ7GPO2j0pEQ4L4KnZ47JcppODJDU4dQ5ZaStZFbteoV6X0dmB9/fV1QJv
	 VOwgenA3qJfcQfH/b7HswTs8sLLiTmC3UnpRuYfhyg8Uw54fkSB2JRBzoCrthwEHToy4H
	 s7Oav7bw7dKluEjpvaXoxLhp+1XgHP/G+B+8mUVwJp1X+Oei+7FU0boDshTGmfBb/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmK8nOoA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691BC606A69A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmK8nOoA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517601F000DA;
	Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681952;
	bh=ztWhPHaK+ixL6zCHVeC4JZBFuCOWVLYpw2uj1NwuA/k=;
	h=Date:From:To:Cc:Subject:References;
	b=nmK8nOoAWapdf07GPLa57x5tu/YafZwLGNnCpMnRH63+wqvIgLMsXYadPfyowy3OW
	 ca9+czNuZVGTnK03dPvNmg6sb6QwbECB/NE5UM+opSNlXY3eP4JOkxWcQ3lUuB5afg
	 AzloMbtrsPwfE90uCcLl07jEePpYqB9iGfYRD2ZJErxBHmxNWenE+3xbVPEV0dW0iP
	 eYt+9DzOTSIXtSXnp/VV8Wau5zEYZpVBgyyjrV9FuVs65GUVX64l2FInMvY0JrKK+s
	 651qaePWK06BkmW7DQT2UetmtdvVHZh+iF3XyyEyeCN980lTbli0rVHVwJfxHoXWC3
	 WrCaS5YlTbqTg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCB-00000006MpB-2g2L;
	Sat, 19 Dec 2026 07:05:51 -0500
Message-ID: <20261219120551.474970469@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:38 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Florian Fainelli <f.fainelli@gmail.com>
Subject: [for-next][PATCH 14/16] tracing: Batch evaluation maps by trace system
References: <20261219120524.122461600@kernel.org>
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

From: Florian Fainelli <f.fainelli@gmail.com>

trace_event_update_all() scans an event's print format and sanitizes
its fields for every matching evaluation map. On a Cobalt Qube2 with
1,074 events and 899 maps, this processes nearly 24 MB of format strings
for 2,194 substitutions. Only one field needs a substitution.

Pass each contiguous run of maps for the same system to both helpers.
Parse the print format once per run and check candidate identifiers
against the maps in order. Sanitize each field once per run and search
the maps only for symbolic array dimensions. Keep sanitizing fields
for events without a matching map.

With event tracing enabled, measure trace_event_update_all() with
ktime_get_ns() and report the median of three boots per build,
except for the Qube2 measurement marked below.

CPU                                    Before     After  Reduction
BCM4708 2x Cortex-A9 (SR400AC)      110.61 ms  30.00 ms      72.9%
A20 2x Cortex-A7 (Lamobo R1)       1696.09 ms 225.47 ms      86.7%
BCM1250 2x SB1 (Sentosa, 32-bit)    126.37 ms  48.97 ms      61.3%
BCM1250 2x SB1 (Sentosa, 64-bit)    125.36 ms  40.00 ms      68.1%
JZ4780 XBurst (CI20, UP)           1097.47 ms 210.00 ms      80.9%
Alchemy Au1500 (MTX-1)             1006.61 ms 414.29 ms      58.8%
88F6282 Feroceon (EA4500)           286.47 ms  97.32 ms      66.0%
4x Cortex-A72 (Pi 4B, 32-bit)       419.45 ms  86.53 ms      79.4%
4x Cortex-A72 (Pi 4B, 64-bit)       331.94 ms  61.30 ms      81.5%
RM52xx 250 MHz (Qube2, 64-bit) *      1808 ms    452 ms      75.0%

* On Qube2, time trace_eval_init() with an explicit worker flush
  in one boot per build. With normal scheduling, /init started at
  7.27 s instead of 8.73 s. All 1074 event formats matched.

Link: https://patch.msgid.link/20261216224015.137562-1-f.fainelli@gmail.com
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 93 ++++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 1018ed8f83ee..9c2f36cf50f0 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3601,11 +3601,11 @@ static char *eval_replace(char *ptr, struct trace_eval_map *map, int len)
 }
 
 static void update_event_printk(struct trace_event_call *call,
-				struct trace_eval_map *map)
+				struct trace_eval_map **maps, int nr)
 {
 	char *ptr;
 	int quote = 0;
-	int len = strlen(map->eval_string);
+	int i;
 
 	for (ptr = call->print_fmt; *ptr; ptr++) {
 		if (*ptr == '\\') {
@@ -3636,12 +3636,26 @@ static void update_event_printk(struct trace_event_call *call,
 			continue;
 		}
 		if (isalpha(*ptr) || *ptr == '_') {
-			if (strncmp(map->eval_string, ptr, len) == 0 &&
-			    !isalnum(ptr[len]) && ptr[len] != '_') {
-				ptr = eval_replace(ptr, map, len);
-				/* enum/sizeof string smaller than value */
-				if (WARN_ON_ONCE(!ptr))
-					return;
+			for (i = 0; i < nr; i++) {
+				struct trace_eval_map *map = maps[i];
+				char *next;
+				int len;
+
+				/*
+				 * Skip strlen() and strncmp() if the first
+				 * characters differ.
+				 */
+				if (*map->eval_string != *ptr)
+					continue;
+				len = strlen(map->eval_string);
+				if (strncmp(map->eval_string, ptr, len) ||
+				    isalnum(ptr[len]) || ptr[len] == '_')
+					continue;
+				next = eval_replace(ptr, map, len);
+				/* Skip only the token that is too short. */
+				if (WARN_ON_ONCE(!next))
+					goto skip_more;
+				ptr = next;
 				/*
 				 * No need to decrement here, as eval_replace()
 				 * returns the pointer to the character passed
@@ -3649,8 +3663,10 @@ static void update_event_printk(struct trace_event_call *call,
 				 * back to back without something in between.
 				 * We can skip that something in between.
 				 */
-				continue;
+				break;
 			}
+			if (i < nr)
+				continue;
 		skip_more:
 			do {
 				ptr++;
@@ -3745,33 +3761,12 @@ static char *sanitize_field_type(const char *type)
 	return ret;
 }
 
-static char *find_replacable_eval(const char *type, const char *eval_string,
-				  int len)
-{
-	char *ptr;
-
-	if (!eval_string)
-		return NULL;
-
-	ptr = strchr(type, '[');
-	if (!ptr)
-		return NULL;
-	ptr++;
-
-	if (!isalpha(*ptr) && *ptr != '_')
-		return NULL;
-
-	if (strncmp(eval_string, ptr, len) != 0)
-		return NULL;
-
-	return ptr;
-}
-
 static void update_event_fields(struct trace_event_call *call,
-				struct trace_eval_map *map)
+				struct trace_eval_map **maps, int nr)
 {
 	struct ftrace_event_field *field;
-	const char *eval_string = NULL;
+	struct trace_eval_map *map;
+	int i;
 	struct list_head *head;
 	int len = 0;
 	char *ptr;
@@ -3781,19 +3776,24 @@ static void update_event_fields(struct trace_event_call *call,
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return;
 
-	if (map) {
-		eval_string = map->eval_string;
-		len = strlen(map->eval_string);
-	}
-
 	head = trace_get_fields(call);
 	list_for_each_entry(field, head, link) {
 		str = sanitize_field_type(field->type);
 		if (!str)
 			return;
 
-		ptr = find_replacable_eval(str, eval_string, len);
-		if (ptr) {
+		ptr = strchr(str, '[');
+		if (ptr && (isalpha(ptr[1]) || ptr[1] == '_')) {
+			ptr++;
+			for (i = 0; i < nr; i++) {
+				map = maps[i];
+				len = strlen(map->eval_string);
+				if (!strncmp(map->eval_string, ptr, len))
+					break;
+			}
+			if (i == nr)
+				goto sanitized;
+
 			if (str == field->type) {
 				str = kstrdup(field->type, GFP_KERNEL);
 				if (WARN_ON_ONCE(!str))
@@ -3809,6 +3809,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3862,19 +3863,25 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		 */
 		for (i = last_i; i < len; i++) {
 			if (call->class->system == map[i]->system) {
+				int start = i;
+
 				/* Save the first system if need be */
 				if (first) {
 					last_i = i;
 					first = false;
 				}
-				update_event_printk(call, map[i]);
-				update_event_fields(call, map[i]);
+
+				/* Keep disjoint runs in their original order. */
+				while (i + 1 < len && map[i + 1]->system == last_system)
+					i++;
+				update_event_printk(call, map + start, i - start + 1);
+				update_event_fields(call, map + start, i - start + 1);
 				updated = true;
 			}
 		}
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
-			update_event_fields(call, NULL);
+			update_event_fields(call, NULL, 0);
 		cond_resched();
 	}
 	up_write(&trace_event_sem);
-- 
2.53.0
