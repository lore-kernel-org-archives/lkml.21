Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303287;
	b=cRnU0pJwDTiFSIHvIbRZlWY4yBLXBHbF9jWX4kd6UbN8xIrOsv6le1Vgo+DqdZoVLuQC
	 47hCr0hQWmgTUdDAMbFsVxkTB2SBqL6EiEE/cwdzYr/eKEgO/mgCLf+ye3dRimDwIWK8M
	 I6OKoCVCIaV2xEnRX7rPYXCojmRuS1p9egYHlNKa1ScaLkiZdVrfrY/85GMcmhlmx77jC
	 sUkBcgWAC54ShB44dyDZD13VH6ZDGlK7tYA7SZ0V4x+9SiCsf7f5kUdxKJXRkzmZxQJuR
	 Ilgm4n0gDMBaWnX1BELCLO6iLPr7mXqmpV/zKecg/wRYgkgWQe9+Nu1BuA3etBCe83Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303287;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QLzzd7mfOo7gb8jSVWOLRN3NjLjI9+EJ1yXej5DbZpM=;
	b=Y7bFF5koLRbn4Qopb+WuxAuAoDM5Itz7jmdcWABynrG61gbcrlcFJudh6g2lc1pZpPpp
	 P3o8dfIxTrQVD/bN+d5JzodMiYpIANyV0wq7HRpxpfwo/2bjuayseJ8Ltv4j3U75+laKn
	 Wm1nNCh2NtYYFPnMPKKCSfwX9wIV9voULsdmMIqRr0QJJZ7JQKu0BZjhIyrm8mNxNqEe3
	 AdlG/isuEP5j/zrIFfupY+ehvRRHrA+WvG3ACdNoIk4gJZ2pmAOFe38mSNtdS+cbsbdf7
	 5Wuneh3ZII6KA54/mVspOsxfwhzrD71V8S+kJyuiVj403gdsF0DWfUBnF0qeHvyM9RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wW+FILV2;
	arc=none smtp.remote-ip=91.218.175.190
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B340606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B340606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wW+FILV2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E8jvip0jiz52hcbm74+jgARVvNt6840eeRGzIZqSPbc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303284; v=1; x=1797908084;
 b=wW+FILV2gsa2D3RtRm+y4wT8m26sXfyzPT9+5na3yQGp9P5Lkn3naAgdg6mRTUyhR8LpmFkE
 K333Jp7N38SJAvySbsol4voaBAs2i3oO51BzP/eA2SjNq6lXz7Fn29PKQeWjdoWjDwtK/uhz7eI
 SDTXolYHAQjOxEsfUoBJOmNM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c31a36c422216e8e;
	Tue, 15 Dec 2026 02:54:44 +0000
X-Mizu-Trace-ID: c31a36c422216e8e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Mon, 14 Dec 2026 18:54:38 -0800
Message-ID: <20261215025438.40243-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

klp diff rejects a changed function which has no __mcount_loc entry in
the original object, since such a function has no ftrace call site for
livepatch to redirect.

An architecture which selects FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY,
such as arm64 or LoongArch, has no __mcount_loc in its objects.  The
compiler records the call sites in __patchable_function_entries instead,
and MCOUNT_REC() in the linker script collects that section into the
same table.  So klp diff rejects every changed function there:

  error: objtool: target: no ftrace call site, can't patch

Mark the functions recorded in __patchable_function_entries as
traceable as well.  The entry need not be at the start of the function:
it is before it with arm64 CALL_OPS and after it with arm64 BTI.  So
subtract the offset read_pfe_offset() found in the patched object, as
the original one was built the same way.

Fixes: dee7e5a566e7 ("objtool/klp: Reject changed functions without an ftrace call site")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
This is against Josh's klp-build-arm64 branch: it needs read_pfe_offset()
from "objtool/klp: Add arm64 support for prefix/PFE detection".  In
objtool/core only x86 selects HAVE_KLP_BUILD, so it doesn't show there.

Tested with the objtool klp self-tests, built for arm64 with Clang 22
and the arm64 kernel's CC_FLAGS_FTRACE added to CC:

  flags                            before              after
  -fpatchable-function-entry=2     10 pass, 34 fail    44 pass, 0 fail
  -fpatchable-function-entry=4,2    9 pass, 34 fail    43 pass, 0 fail

All 34 failures were "no ftrace call site, can't patch".  The second
row is the CALL_OPS layout, with the entry before the function.  The
x86 results are the same before and after.

The self-tests don't catch this as they are, because lib.sh sets
FTRACE_CFLAGS only for x86, so the arm64 fixtures have no ftrace call
sites at all.  I can send a patch to add the arm64 flags if you want.

LoongArch selects FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY too, and
its klp-build support needs this as well.

 tools/objtool/klp-diff.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index ba7b8da8c1d4..e92ad3e45561 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1238,22 +1238,42 @@ static int mark_changed_functions(struct elfs *e)
 	return !changed ? 1 : 0;
 }
 
-static void mark_traceable_functions(struct elf *elf)
+static void mark_traceable_functions(struct elf *elf, int pfe_offset)
 {
 	struct section *sec;
 	struct reloc *reloc;
 
 	sec = find_section_by_name(elf, "__mcount_loc");
-	if (!sec || !sec->rsec)
-		return;
+	if (sec && sec->rsec) {
+		for_each_reloc(sec->rsec, reloc) {
+			struct symbol *func;
 
-	for_each_reloc(sec->rsec, reloc) {
-		struct symbol *func;
+			func = find_func_containing(reloc->sym->sec,
+						    reloc->sym->offset + reloc_addend(reloc));
+			if (func)
+				func->traceable = 1;
+		}
+	}
+
+	/*
+	 * With FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY the call sites are
+	 * recorded in __patchable_function_entries, one section per function
+	 * with -ffunction-sections.  The entry is pfe_offset bytes from the
+	 * function's start, and may be before it (arm64 CALL_OPS).
+	 */
+	for_each_sec(elf, sec) {
+		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
+			continue;
+
+		for_each_reloc(sec->rsec, reloc) {
+			unsigned long target = reloc->sym->offset + reloc_addend(reloc);
+			struct symbol *func;
 
-		func = find_func_containing(reloc->sym->sec,
-					    reloc->sym->offset + reloc_addend(reloc));
-		if (func)
-			func->traceable = 1;
+			func = find_func_containing(reloc->sym->sec,
+						    target - pfe_offset);
+			if (func)
+				func->traceable = 1;
+		}
 	}
 }
 
@@ -1266,7 +1286,7 @@ static int validate_traceable_functions(struct elfs *e)
 	struct symbol *patched_sym;
 	bool error = false;
 
-	mark_traceable_functions(e->orig);
+	mark_traceable_functions(e->orig, e->patched->pfe_offset);
 
 	for_each_sym(e->patched, patched_sym) {
 		if (!patched_sym->changed || patched_sym->twin->traceable)

base-commit: be0790732a9e9c69f465b0543b91cc69c5ad02f5
-- 
2.53.0

