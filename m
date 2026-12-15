Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294474;
	b=EWzQKH4pucFv8zHlSjq7ktL+vNK5kg7AJNk3/c7gsN/VCXvQ5Mo8hio+TtUm7RFxdQqF
	 SYmgEsBmcJYlCNhaNPLDwZQwtsr6ulHFD2EARuicRuhS50+jg6EDbCSbgXGlBQ1HQG+Mh
	 ZlkpYhRG5nCth5hER3SpxABUykfApcLVpR27zy5nkueNDuNqHzI+dFU4FpB/EOom9QpiD
	 8eAmRcKwfMWcBRe7WVKvLo/waXJI91Aq0C1F46zQi7rwnylVzu0i1B5wG8taEwFFLfoXq
	 FRg07bs/lWvoAmaep6caYe7+xO+WsVgACU3EqxdUHkHjOuehiYHF4nWka92XlUytEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
	b=gI+4bH70oPOQ8u5LSfAJJMt6fHvJ5kyvwJhfmkeodc96gxV18ejOL6EkHyeSjgz00D25
	 1XE8w/VRtqVZIKIRKDOc/s5zzbGsCJe1GNwgENnjQXNkncf+rpV0D5xxeoSjcfj7l8Jkt
	 SHwBVCgf57hQ904YRN+9Wpq6wdyhgnSr3GF9Obzzf1w5WqhhG2vEFoYUk1oE1KsUj+z13
	 Myns51e3FPiK050E8USbRBophztpPlki8claZP295/BmZ5BsJgTKVKeHXnKe4v7fezExj
	 uf2yMC8Y1CFzv2GzfiXkrS5YKSdd6to0YZV0FYVyq1ZwPsx/mX8/VUtevQwjNeb8inQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkZZF8Gd;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E06606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkZZF8Gd
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so307485c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294473; x=1797899273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
        b=UkZZF8Gd7BVaq3Z8ayhwxmk1knDCv+LWCOoDFgs4JfzKxo5w0HZ35YJrCdxiYDvNBe
         4miJS1b7+KXSNmorGd0VfQE3Qu/6izTG7iGdQyiB6IdcFSLz5BwJ6/+TF0KSGkt0abYn
         uU0jU7Pc5oaigBwtMDmNrsS53YYES2hCxlFrJ56u4mVcvDSerorOXYw51qMnCXXqFF/t
         MMzX0Mlw7Md/WzlxQzNYEU+bquRLJbVG07WucIEoHFoCwRx4BccZRtLL1QEhSam2xLq4
         oy7NZhG/eotNsnD9uSTx5TJnrqPf5fLIVOuWgLKEnl02VJeqPEXhAwtdCFcz7kYatL7E
         sIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294473; x=1797899273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
        b=GLUe0VylQeq0o9fc/l+hDuI4l0580pzz1GtN44xAs08IdJZQd6uqFiSEBroN2ZEg/X
         U68gZ5bsstbR2uC2XIuh8hvyL9hWpZE9C4Bm0ekZTh8L9/5wtYbixr1tdyZsbsEHXFou
         u9Vuvdw10gFAeOkFYgXnguzeMgKm2z9QuOqKGEe14nwt2i5bxsXj2Iq+MNrs2Nvid9d1
         ekwdWNOi6g5OUAAQeVjfG46N1sMG7dmlkai86gPrTxHMj8McmeQgnVwZTFzW4gCQwamA
         9i7/3RWYZZZ+80CVorSmE1cBw0TKgAi843tNKAJNwtjpql5l2bOSQE9A2hCQCqC9/6H0
         bJJw==
X-Gm-Message-State: APuU4Z8zHAXhbs01h/qdD8i2CMRmjz8goMo13DdFw+cDlTVgeHzp1NVc
	jIARaavyv6o3BGadEGs+uaYaz0GrS98ht6YJpzSrOAFvr/oPzi3OILv/YwnSSA==
X-Gm-Gg: AZFdTZePt8KaWYtin8Qmbr5FfCjaJe/oe/pC5UyEuneK7YmCeRmPDomtNpOwcDUgwdp
	ruyNX1Lb+xYM0pNaLtAOPIf/POijY4ZVmaOdC4q4SMffgYZE7zr03R58V7bGQSXqQkj6H3C/EGc
	YOIoGAYO/nPQjUATHUwWk9ux+1J6PGE4C/uvvnfeM3cJLpzlynkCO4vrHfkQuo3qa0HHJmkcTrg
	lBGDrqWHe2/SkQ85okFe/5YrQpVViYzLUNvFsRa45F/0DBz0133EqlQ3RvDEqabYofdRsD8dFM5
	HqpjOod/omQsl3tt1c6hIdaOYxT/nazrePMokssXS5P04VG6g4C8IPMtfR0D8UTgrJz7yduWiB1
	LZDXbqlvnv+TZvpLMRXzwd0XobUQGHaRu556eFpIimo0YZCdkpWqO+sCn7A7s+cCfEwffUxwGNg
	Xy+j7BPWn8Ba/aGBrI6cDcVUpgQrMssGzKNpMtfE626+iOalkIXSKtDbnbkfKvMSbHw8krt9nu1
	s9bNcnO9LgBeDtTZRq0wACEVu8AknLo6+wPH3NvDxsXV8qKv2ao9UqiJha+HBk9CBydgT6XShe+
	6PhoF1cn
X-Received: by 2002:a05:701b:4286:20b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1b625340fcbmr6177498c88.22.1797294472827;
        Mon, 14 Dec 2026 16:27:52 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm403705c88.4.2026.12.14.16.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:27:52 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: [PATCH v2] tracing: Batch evaluation maps by trace system
Date: Mon, 14 Dec 2026 16:27:47 -0800
Message-ID: <20261215002747.4194147-1-f.fainelli@gmail.com>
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
Changes in v2:
- Keep the original cursor when eval_replace() fails and skip the
  offending token instead of abandoning the rest of the batch. This
  lets later tokens in the same print format be replaced. Thanks to
  Sashiko for pointing this out.

 kernel/trace/trace_events.c | 90 +++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..d7b865590417 100644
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
@@ -3531,12 +3531,22 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3544,8 +3554,10 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3640,33 +3652,12 @@ static char *sanitize_field_type(const char *type)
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
@@ -3676,19 +3667,24 @@ static void update_event_fields(struct trace_event_call *call,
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
@@ -3704,6 +3700,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3762,14 +3759,21 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 					last_i = i;
 					first = false;
 				}
-				update_event_printk(call, map[i]);
-				update_event_fields(call, map[i]);
+				/* Keep disjoint runs in their original order. */
+				{
+					int start = i;
+
+					while (i + 1 < len && map[i + 1]->system == last_system)
+						i++;
+					update_event_printk(call, map + start, i - start + 1);
+					update_event_fields(call, map + start, i - start + 1);
+				}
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

