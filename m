Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460821;
	b=C697v2jrYfYBnCANfTq5MPLY1pEB5u4xvhe/Hcd0QaTc2z0wMpX4CbX4go1pbb+6xaP2
	 qwb9x2cUFvJhJsotjqXn0t0JdtCr/aiHXZ95Gobp+VRbNHWo5J4ADDWxuDZ1VRdhM9CoX
	 p68OrAuEJOgt0O9MABx9mii/PnyKhcYgb7a5NG+jAs5CdvAyPzDzNHfPARMEvUqOctFw4
	 mSxq4HnVbYOlw2tqtiBdu0IL14bIqSAbBLmiXj2V/ItEQJUjDd+FEv8BBDfRrspagrLeS
	 nYKRshkIe7LGIkEwxVAP+CLJudBSgPgFG86b5Rg1E0KCCyVn8H6SWEOxRc9tmRavXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
	b=O4P2mUnJMlET2vztksOmDYkdZjM7B8dQZr84RT5pSema4dqplHVItMTxoNXEjaf/u0SY
	 sCw4+f9WdJ3eZxFMH6J6Xfnd4jGIeeseE29DwJ6cfUuibJRmGhZElUS2/5OPFf3axjR0x
	 D08gvYqHK+35XSDSUL9hfwWfwS4CS+ta86G9657Hkf8lvndXAKPFRXnA2dJnD9ozSFEHv
	 AwlCb2Xusdyw8pHTeRYqM7glT5MKsdoDbCMdn0pPaY8vwigvyKY4kJDYSfd+493/YbnbB
	 MvzU9WObOAmAGzA48fnua0N/f0263ioBLrEC7aW/eORX/gY+DZaB9kUXgsT5nOJAYRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIigTopD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB855606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB855606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIigTopD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso97224eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460820; x=1798065620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
        b=mIigTopDNxPipi+1kiwPL967vYy/vZlnw/haMwKApBkwJGBfgb++kp/unWkFjKBcpr
         5jqmY1isdvd6/an/XvdLJuYbABC37EcZ+nLM5MWXulbD5Itm7jDxlYyfxLAGVDm9ULzb
         osgvHMVXsnss+MtNVWKSjT5TVhbbrklNA9qFLKlEx1Z0+DY5DqdOPwgSPCViPY/KSXM1
         L5ogGzawsNWyLVu0Fbm/vXx0WzTRheC6+RHZwJTN2lxr0jE0ChTvJj0URcwY7L8Fp5ei
         ePyFSeTzDL+PxzA+XruhSqFLJev41+5AQ03llKb6lSNj/w+PNGt9sNsaPGH9TRnqI3P6
         ZElA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460820; x=1798065620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
        b=dYZqA7NOm9hYsLnBO8AxJ2vq5QW5bWZDQ27J86y9DskL8Ss71laqXx/rk+bzxYd+0Q
         2GRzIPIDv1IQiemdpYO3iduG1bBrRRQqNN4Kttpohl0/1b7ICFNmnYKKJi8tvEkfG53Z
         eRD/uH/55enfkqpLsMYH0nA8MwtcGLwkW4pFYulUMWvEMVynhmWNwuuyJqJdNpquguQ4
         WuPp9YT04nErMVUjVnUkBOySe7GlFxku3I8qunW8vromQ+MdUSXGPgBHDHz13Y4cVMdz
         tw+3eTsLyoN+mfYtyeScx6SZEEFh7nYNVMym9KlPT0XjpwDArQiEtsXq1tXa67WAXFqW
         sWXw==
X-Gm-Message-State: AB4q+uHlLw0ZqYs2Z+fVUhpgOoxqfWgJqNmHEmwHZhqKc2fYHmQW3EYZ
	uc8KUWUyM+aGQvLPfEhNkYzZdHZvouej5+KxFerHYx0wXhs25s4vxI5yEbrr9A==
X-Gm-Gg: AZFdTZcRVERhof4iFgYAoFLSTwsulZvVHBdwW+mj7loOTLTUDlfhNJ+MNVUbUt0tVC0
	Kc0gsdXDWfTuRCfqULrIUkGgGE+u8hZi0U4gr9wFK7dWZRi5rzu1uy12ud33fW4O2acOBQ/pYBA
	YdGFqp2x6Cbq6g8hzyK7b6URoo0ytA47IPJlCK8/b/dOetBRHT9UpEYlqxZSyj9//J3C4Z3EWlH
	pq+8W8eRzrXjCfuofsH5o0/XOaOZurfe8BunIMPLxZmHxAB0VNjWmhNwdHY75Tt+UKdBLVRuatB
	cdhGRwX4HQsAaj4Hgb66dBUW3UvugB5mbi/SpRzzvZK9MblKfkN/W3AGHg0VZ/Lzah+JroVr+/V
	6BiO7GSS/uACuhPdmGfgWPY1CvHN9Dau6fNk58AtQ8khZlYVVm6xxE+ibuPb49REtRkQdZKTE/7
	9qJyUuWUe37BRLyidZyEJrP6z4K3oD2ls86eArWbjdBT3fHBwybmQj6B6mMfGpgMMu+rzjBpA73
	wrugZJcEqdvrgtOj8oP5iNG5ShPZUDAva/RDwgVigTxFJaotGMarolqaBN5++KiP1/nf0+OpGY9
	MrUJSJ8hCGXQ2tni3cM4CuCkyd657A==
X-Received: by 2002:a05:7300:2d04:b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-38a577f775emr4427872eec.30.1797460819648;
        Wed, 16 Dec 2026 14:40:19 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm14908441eec.7.2026.12.16.14.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:40:18 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: [PATCH v3] tracing: Batch evaluation maps by trace system
Date: Wed, 16 Dec 2026 14:40:14 -0800
Message-ID: <20261216224015.137562-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v3:

- Added comment to explain the shortcut when then first character in a
  string don't match (Steven)
- Removed the anonymous block (Steven)

Changes in v2:
- Keep the original cursor when eval_replace() fails and skip the
  offending token instead of abandoning the rest of the batch. This
  lets later tokens in the same print format be replaced. Thanks to
  Sashiko for pointing this out.

 kernel/trace/trace_events.c | 93 ++++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..d8c8b3fc2a2a 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3496,11 +3496,11 @@ static char *eval_replace(char *ptr, struct trace_eval_map *map, int len)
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
@@ -3531,12 +3531,26 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3544,8 +3558,10 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3640,33 +3656,12 @@ static char *sanitize_field_type(const char *type)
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
@@ -3676,19 +3671,24 @@ static void update_event_fields(struct trace_event_call *call,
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
@@ -3704,6 +3704,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3757,19 +3758,25 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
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

