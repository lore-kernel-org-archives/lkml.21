Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309906;
	b=ahcf9AeduLqsoVm+IcdFTu1br44ujNhEujZcqK8+qHKyJQB/wCsEGlTPfNO4mi+XikLA
	 ZQoeqLZExK9VF1hnAGTkeb+Fkxvm2Npbuh5hiR7MUZsR9C1yGE4tJXl85QkU1P+hLhzkB
	 n7EaUOcrzeZyWrGcZPVlCJSCrI46tfMI9n8OyeFyTXaihMj+LJ64YRmDp7w9o/gsBEJ/Y
	 dHQFeMX1PLAaa7HZhZYwRl4B8mW81TPg7XwmxJC0fyaFyfvc3yEsMTeCAMCDAGZQD93CY
	 g2giRDPJwwedJGFU5Loc9Ak//wzQguTnKfx343QBSAfk8420hu1Yg4PZIZWz39glHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
	b=o2+HVFWm9ps3vsdjifxUrYx+lis/GoleZZ5b7wrjPzQnXEYRl+vFFlyB2nTG6BE9PeZr
	 AJzoL5kMn045f5OB1SvXQyNVeJV1XfMt6uiDtoJK7+1hqRYQLeSMxvPGsIuxFkAxk9HFL
	 OQEJvHYzG595MNwaTaqeOhqBa+x8V2mMLsrAXh2ChKqkXtOZDUXz/PXAQhwfbvAwiiopv
	 Cwpqvu5ki/WW3Ia1dFwDjy/326pe8ftOpiRTxg7hS2uSBWU1A0w0HwsDaRvd3ZJ7sBHRk
	 IBlyJO3poTb2Xl+4P6Wv9dtrbziTBhjxbYtE8qdxBHZWHtHYuEOYFZDSXLgAx0ODpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v12KVHho;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9333606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9333606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v12KVHho
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so125184165e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309904; x=1796914704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
        b=v12KVHhofHro8/Yg19PMglGt6XlPd2T/i+TKcKpbnZ37/3xcsx48q417i9laWbb8md
         gGbkPIDullLfNSBrKArOe0Miyzjuy+piUxwnw0KiiC3pXy0i8DpIzxGlt/chdesrl4Dq
         KbbOzW20LPSAHjt9EHnmC+zqPG+LFxzmw5cJa0AD3Nx+ZkRUq+Hu/JHXYd3Lw7ez1R9r
         6gSETqvf7B5gRiRLdZJdWiD+3Bp2eqXO1HiObPt8h2m+ATyhZ21CUaG7bmZ7b4DNwiq8
         j6v7X1f/4FePLaq1gDmGWlP59lJTtDxEIBbMvrfTsEcd0ZNp9yw+SAoXqCv9DV0+UVeN
         ST0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309904; x=1796914704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
        b=l4TWzKi2Y881weVdAx9KTeoOoNbkKpbXFVmEVVJi9oxeq/X6Y3cyehol3rzWRgRz3A
         uoz6BOphHX5EBN0sWMZJMB/j7SYiYJkgFWTHee6DLa7JEbevb4317VZbZo+BqbUDEpla
         upQxHK66fCeiGL2ylj8N+X1Bfabh8aziNoydDjWVZth5v0nXSY53fR5q/jhTRlEtIhzV
         VYvVfi5XMvjZbZI3k4fkvvnVHkA7DTY1UMKVTEaBSyqbhD4+ngoHt4AmSUSBe4OuX009
         hdMzy6cFh38RuJgzEXHu/uj8Nvq2Vt+DCXel7SV44093f8iZjSVKmLhFzM+Pnrv5pWko
         fl2Q==
X-Forwarded-Encrypted: i=1; AL+hErGygma17H5jXKbWDjIGcb1Ib06iKET7B3yohy9VvEyK6UpgjEDyyLevy0AEH//9Ybrl8jjJ0iLTO0GXuRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z82OSmiWCdC/Uv34MqEOTSN09g3xOaDyI4HhTotMkkNDFz0QkFl
	PQPWf2y4hfnrw1+vehvVl1Dsgo58q/M15JWBiloKW+NsBhKfrgvprUDo
X-Gm-Gg: AZFdTZcB3jfrZs9htwQhGPed3BKNUf41b1ddMHqunAlj4djtgTBJJICGxOhBIe+wMUf
	PFM7yEACUY1PdybRwsUOfHAYdUEPY2sgY3YbOf4OJ0QWb8c3HIrdMwjVDPP70N8jnnlyU6lYeUZ
	CWBEnwpvQDRNu4wgtclgR1h/kr/CZ5H2nO16vsEQom85hLzmINnBTSMdJElJiJv6hyi+KyloUMg
	bkG7arCIsY8QG4exWwMZSjZhJ/VHoMPSJi+YMWIuuQctx7OSBhf2RfR+tToPtOXY0wLvEX/PqAc
	aYdxCK9Z8ElvMT440lxuqOyjkSPZp0Li6RRgn3n6L5xlZn1xRvIsAiMIDI/yBycmzmWoPeZpjhi
	ZoITg9iiv8d4vYt+HouZfLv1+NaeeODNCKFkWQN3P7ZtZu+87cXg5Yskxr/qkFfAVgiU9Aqpi4p
	VHaRMmeGUw1PfSrMevnLB0ud5/cf4T4kgyKP9sXGFCWE6JOUL5Kt5YJPNLvndjRyEBwWFnK8X1H
	Ip5BHEDTv5HT7j0O0WWkUH9EveSsP5SncLoCFnD7/wjMgu/Y+10ifVe/sTIn1mXSr13NKDtdITn
	2YdLDByfGzmuNJtHx+Jkh7kw3zpBMuGKZrA/VNaM+F5RF69DGRJX+JOhlJNhwOtAfdvmqUkyBxm
	WTpZH+21XmmFfMA==
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr861647875e9.20.1796309903897;
        Thu, 03 Dec 2026 06:58:23 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm87053055e9.15.2026.12.03.06.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:58:23 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Thu,  3 Dec 2026 14:58:22 +0000
Message-ID: <20261203145822.591395-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

regex_match_end() assumes the length counts a trailing NUL, which is
wrong for a __dynamic_array() of char. On xfs_lookup,
'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".

Remove it and use regex_match_end_str() for all MATCH_END_ONLY
filters. The char pointer path passes strlen() + 1, so it behaves the
same as before.

Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v2:
- Remove regex_match_end() and use regex_match_end_str() for all
  MATCH_END_ONLY filters (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126215228.1205862-1-devnexen@gmail.com/

 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 42a57cb57ff9..93fa6f6e3124 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1082,16 +1082,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 	return strnstr(str, r->pattern, len) != NULL;
 }
 
-static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
 static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
@@ -1203,7 +1193,7 @@ static void filter_build_regex(struct filter_pred *pred)
 		r->match = regex_match_middle;
 		break;
 	case MATCH_END_ONLY:
-		r->match = regex_match_end;
+		r->match = regex_match_end_str;
 		break;
 	case MATCH_GLOB:
 		r->match = regex_match_glob;
@@ -2061,18 +2051,12 @@ static int parse_pred(const char *str, void *data,
 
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
+			if (pred->regex->match == regex_match_end_str &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dynstr;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
-- 
2.55.0

