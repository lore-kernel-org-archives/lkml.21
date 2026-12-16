Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400414;
	b=1u2+L3jSKYsYHWc0MiJw1uytXJNb/VTUzNBUw0yAwh3uLUjdu8y08nv06IUYJNssaHHP
	 vp6xCWJcX6rgTD54QhuLs75i+RcxMTBrGCJEl3RlAfQ1nHOCgLkj5JPQDsEUadRypm0yB
	 Ld6ZucehsJGt+7DboEtYDVGffrB74IUvY5eWzd7aY0E4j15UHIYqttBqryIByldUhf7YD
	 uaO+TRErKCCuVZ/Pkac5xFCBTUGD7lP94DcsGg+yvmntLl9AJQoplB2Ocld5Sla/4gAxv
	 CB/8YXQEfQJsT/NAoA7gjovjyxRVOg5xdEpezaQQQw3cOhH3KIuBPEY5UESQWXEdxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OxzkP/D5GR4xKWhWkGNcQZNGdpF4CEZ97HNnNQDXUkI=;
	b=XDlW9Vuh9FtbyqNse4JHs2B1wrw1hOGBgO0tZCF5V5HuIjv575cPLPWW9/0x+SitO9HP
	 W5e0H7iq2qghQtHSwx1HPkUbjXXjDzhsXEK0BcBTVyCJVa6OlNHNsIixwWf0mxBSY81sL
	 P4iAqdUPxT7986zTcfpKH3YCAiZ9M4LCCGtD5x33iFANlCRjUUeOvaSf5ymyDDRGLgf82
	 TRXmhW70BWnan5gjpaXcfx09kzSEQu0Kz78fY/iZAl6warNSosbR0AHnNouAoljNEj9/1
	 bQRXr8gkp28lSkgcSGOFgTKsmDTe4YB1Gsi2gwJtFYEl8hL2JxM0SyAA1nBA4qsO0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQrh54hU;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B80E606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B80E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQrh54hU
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso976496c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400413; x=1798005213; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OxzkP/D5GR4xKWhWkGNcQZNGdpF4CEZ97HNnNQDXUkI=;
        b=kQrh54hU1HkPP2wEQQC0AY80nA8mgYShNF4GLRZqugE5TLZ9EhBZemdf29mcqybfgH
         eTri/JTeT9i9zY82abJlAEisFO/KhKt9kJWxzSPoWEwbmi82DAKwjvD0/WaZChckpGzS
         1xlwhHIR6GYktHIXE3+LyeZBU2vJw3ewdQrpz598V7ZhURE1+JAK8KQqAUlwa4N1sulG
         KxQ6HqlXblJ14iOM0KzxYAiYqIEN9pDPabme8xuaAFpS/gJtfu0pa8rMXWs5ZxDaYyK4
         6xBfhXI4awtDEakw5vb59faDxpKnP/eB7kgL6H+OP41xx1CQHSDOqyXgjizQoFEuK5VP
         07Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400413; x=1798005213;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OxzkP/D5GR4xKWhWkGNcQZNGdpF4CEZ97HNnNQDXUkI=;
        b=lnn4nI6H5vdX5i+JVTuhIo/EWGB/QWbmOpiRw9aGgZI6BS788ehT82A5u0h0fnjgIR
         MahPFaK1hBJy9RNprxFpUrLELgYVZWW/0i48zz9zNQJNgCqC87LyfWurh1TJadVwRwXN
         RNlZhR7Bh/eFhlBmbkGX9JfXYKyVQJoh8uBKcfC3vRusNPo6DMfXh3dLSZL1NJHfLm8x
         gL3TKC+2sR8axA23c4iVb344bCz/eUWdJyf7G0dsDc1YByn5JlGoUFeDNr3FjZ3dJLtD
         bGG1sJTWQ1VvbtIGp8M1oWvDphYNl+4yc7ZfN2OPgbdqM0vaxo7BIqsCS3WApMDjwiYB
         Nopg==
X-Forwarded-Encrypted: i=1; AL+hErGuJJ0S8WDOgRpGv9gJqskyw5UsNDjTq3enbYdyipXyfB5/VVF84RmtVBQojUwcpXYAELZ0iYn/ROyjizw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWT77/t1JhA//EV0j1wNlWZZFAkO7UMuRSfq2lr2ARZ4ENzl2k
	SytAnQriLAqxoWjs74ziOzqtAXHhdbVr1UKIn7Ag/mBcdqUwDvbdTFNycZBBQiHKxd0JHug54Sz
	ej5LmAHGZKg==
X-Received: from dlbur6-n2.prod.google.com ([2002:a05:7022:ea46:20b0:1b3:b6c4:6fd4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6981:10b0:1b2:42db:8a54
 with SMTP id a92af1059eb24-1b8ec5b8be1mr1119013c88.23.1797400412993; Tue, 15
 Dec 2026 21:53:32 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:55 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-7-irogers@google.com>
Subject: [PATCH v14 06/24] perf disasm: Avoid storing cross-DSO symbol
 pointers in ins_operands
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

call__parse(), jump__parse(), symbol__parse_objdump_line(), and the
arch-specific call/jump parsers resolve branch targets via
maps__find_ams(), store the raw target.ms.sym pointer in
ops->target.sym, and immediately release the target map/DSO reference
with addr_map_symbol__exit().

When a target resolves to a symbol in another DSO, nothing keeps that
DSO's symbol table alive for the lifetime of the struct disasm_line.
If that target DSO later has its symbol table shrunk or evicted once
its remaining references drop, later disassembly formatting
(call__scnprintf(), jump__scnprintf()), TUI navigation
(annotate_browser__callq()), or data type annotation
(update_insn_state()) can dereference a freed struct symbol. Taking a
strong dso__get() reference on the target DSO from struct disasm_line
would instead introduce intra-DSO and cross-DSO reference count cycles
that leak unpurged annotations on dsos__purge().

Introduce ins_operands__set_target_sym() to only store ops->target.sym
when the target symbol belongs to the same DSO as the annotated symbol
(which stays pinned while annotated and matches annotate_browser__callq()'s
assumption that target_ms.map == ms->map). For cross-DSO targets, clear
ops->target.sym and copy sym->name into ops->target.name instead, and
update jump__scnprintf() and jump__delete() to print and free
ops->target.name.

Fixes: 696703af37a2 ("perf annotate: Find 'call' instruction target symbol at parsing time")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/util/annotate-arch/annotate-alpha.c  |  2 +-
 .../util/annotate-arch/annotate-loongarch.c   |  4 +-
 tools/perf/util/annotate-arch/annotate-s390.c |  2 +-
 tools/perf/util/disasm.c                      | 56 ++++++++++++++++---
 tools/perf/util/disasm.h                      |  4 ++
 5 files changed, 57 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/annotate-arch/annotate-alpha.c b/tools/perf/util/annotate-arch/annotate-alpha.c
index ccb13e2338a2..284abf3449c0 100644
--- a/tools/perf/util/annotate-arch/annotate-alpha.c
+++ b/tools/perf/util/annotate-arch/annotate-alpha.c
@@ -89,7 +89,7 @@ static int alpha_call__parse(const struct arch *arch, struct ins_operands *ops,
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map,
 			      map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
diff --git a/tools/perf/util/annotate-arch/annotate-loongarch.c b/tools/perf/util/annotate-arch/annotate-loongarch.c
index a949b4392dd4..2ccdb0508ae9 100644
--- a/tools/perf/util/annotate-arch/annotate-loongarch.c
+++ b/tools/perf/util/annotate-arch/annotate-loongarch.c
@@ -57,7 +57,7 @@ static int loongarch_call__parse(const struct arch *arch, struct ins_operands *o
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
@@ -101,7 +101,7 @@ static int loongarch_jump__parse(const struct arch *arch, struct ins_operands *o
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	if (!ops->target.outside) {
 		ops->target.offset = target.addr - start;
diff --git a/tools/perf/util/annotate-arch/annotate-s390.c b/tools/perf/util/annotate-arch/annotate-s390.c
index af9cabd0a586..4f706fdbf93b 100644
--- a/tools/perf/util/annotate-arch/annotate-s390.c
+++ b/tools/perf/util/annotate-arch/annotate-s390.c
@@ -52,7 +52,7 @@ static int s390_call__parse(const struct arch *arch, struct ins_operands *ops,
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index f0dcecfa8679..4d780c4889db 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -221,6 +221,40 @@ bool arch__is_arm64(const struct arch *arch)
 	return arch->id.e_machine == EM_AARCH64;
 }
 
+void ins_operands__set_target_sym(struct ins_operands *ops,
+				  struct map *src_map,
+				  struct map *target_map,
+				  struct symbol *sym)
+{
+	if (!sym) {
+		ops->target.sym = NULL;
+		return;
+	}
+
+	if (src_map && target_map && map__dso(src_map) &&
+	    RC_CHK_EQUAL(map__dso(src_map), map__dso(target_map))) {
+		ops->target.sym = sym;
+		return;
+	}
+
+	/*
+	 * Cross-DSO targets must not store a raw struct symbol * (the target
+	 * DSO's symbol table may be shrunk or evicted once target_map is put,
+	 * and taking a strong dso__get() here would create reference cycles).
+	 * Copy the target name instead; formatting and data-type analysis fall
+	 * back to ops->target.name, and TUI navigation only targets src_map.
+	 */
+	ops->target.sym = NULL;
+	if (sym->name) {
+		char *name = strdup(sym->name);
+
+		if (name) {
+			free(ops->target.name);
+			ops->target.name = name;
+		}
+	}
+}
+
 static void ins_ops__delete(struct ins_operands *ops)
 {
 	if (ops == NULL)
@@ -291,7 +325,7 @@ static int call__parse(const struct arch *arch, struct ins_operands *ops, struct
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
@@ -431,7 +465,7 @@ static int jump__parse(const struct arch *arch, struct ins_operands *ops, struct
 	 */
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	if (!ops->target.outside) {
 		ops->target.offset = target.addr - start;
@@ -451,8 +485,12 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 	if (!ops->target.addr || ops->target.offset < 0)
 		return ins__raw_scnprintf(ins, bf, size, ops, max_ins_name);
 
-	if (ops->target.outside && ops->target.sym != NULL)
-		return scnprintf(bf, size, "%-*s %s", max_ins_name, ins->name, ops->target.sym->name);
+	if (ops->target.outside) {
+		const char *name = ops->target.sym ? ops->target.sym->name : ops->target.name;
+
+		if (name != NULL)
+			return scnprintf(bf, size, "%-*s %s", max_ins_name, ins->name, name);
+	}
 
 	c = strchr(ops->raw, ',');
 	c = validate_comma(c, ops);
@@ -476,12 +514,15 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 			 ops->target.offset);
 }
 
-void jump__delete(struct ins_operands *ops __maybe_unused)
+void jump__delete(struct ins_operands *ops)
 {
 	/*
 	 * The ops->jump.raw_comment and ops->jump.raw_func_start belong to the
 	 * raw string, don't free them.
 	 */
+	if (ops == NULL)
+		return;
+	zfree(&ops->target.name);
 }
 
 const struct ins_ops jump_ops = {
@@ -1123,7 +1164,8 @@ static int symbol__parse_objdump_line(struct symbol *sym,
 	}
 
 	/* kcore has no symbols, so add the call target symbol */
-	if (dl->ins.ops && ins__is_call(&dl->ins) && !dl->ops.target.sym) {
+	if (dl->ins.ops && ins__is_call(&dl->ins) &&
+	    !dl->ops.target.sym && !dl->ops.target.name) {
 		struct addr_map_symbol target = {
 			.addr = dl->ops.target.addr,
 			.ms = { .map = map__get(map), },
@@ -1131,7 +1173,7 @@ static int symbol__parse_objdump_line(struct symbol *sym,
 
 		if (!maps__find_ams(thread__maps(args->ms->thread), &target) &&
 		    target.ms.sym->start == target.al_addr)
-			dl->ops.target.sym = target.ms.sym;
+			ins_operands__set_target_sym(&dl->ops, map, target.ms.map, target.ms.sym);
 
 		addr_map_symbol__exit(&target);
 	}
diff --git a/tools/perf/util/disasm.h b/tools/perf/util/disasm.h
index 7a1c889f2c50..6e45a716ba30 100644
--- a/tools/perf/util/disasm.h
+++ b/tools/perf/util/disasm.h
@@ -167,6 +167,10 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 int mov__scnprintf(const struct ins *ins, char *bf, size_t size,
 		   struct ins_operands *ops, int max_ins_name);
 
+void ins_operands__set_target_sym(struct ins_operands *ops,
+				  struct map *src_map,
+				  struct map *target_map,
+				  struct symbol *sym);
 void jump__delete(struct ins_operands *ops);
 
 int symbol__disassemble(struct symbol *sym, struct annotate_args *args);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

