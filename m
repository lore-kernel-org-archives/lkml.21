Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548548;
	b=vQ4oT4b0HCjYvhY/zTQhEtW5KJ+iBXcgbiB7DNeoHY5hopkFXZM5V+PZqpAeNU8tL03z
	 hnF0fTa1qKctuPY2S/jn0KncTtTG3DJuyShF0PjjRmO7ikHf3Mx/QsYEmZrDabtFGt0rD
	 vfwekKPGWQ/X0m+xHlAC64xSfh9GvUQu/UQADVKTH/Q7PpzNUFV/TXcuw1ZggjoaFTLy+
	 gNhvf1W0zEU+TduGtCqiZI8RoxIMRTQW8qFLx6GmYOH04UzDXD7ri7jXf0IqR/LvOIKtS
	 kHCc3UoZKACPtMsUWB5paQDdRQiHiOAvd/G5p3eyTP/w4QVoJMcoVfAVzzp+FBqZNBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
	b=2egCKfxazGX3rjYwj+hE2iofVDAgdontXvvR9gEjVezh2MczkVMT3xe5RVwVDf0u7M2Z
	 RQ+mtYapFNXxhzoj+bEXDU1EIXKLQ1Dkyiguzc5RVDVtFLhrmYEpzm0jUlDxfn3XA/SAM
	 20tNml+azdb6RHknhSzwBdZpSrbxXsL591Zamx2wkDmn4KvX9IOOw3uV3zeyVkXor7spp
	 2jGIkzdfI+eVBRLDEgl10FdCqs5C3IB47temunaJsWRydMTU3K6xh1sezWjIX6UxMwyAH
	 W1UMJ5k4tO5yF/KeDfFc0gjHsUmOVBpEpKPu/hCPqp/1X+TKKuicd/x/bZpTFbk8WHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CB+Ta20R;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79048606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79048606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CB+Ta20R
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eb946e261so1691932b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548547; x=1798153347; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
        b=CB+Ta20RkAktc2uqMwNKYe79C9sEk/fVgMsPzygZ5/+JEDuQonNBcjTNqZ8GiCTZpA
         9uzHvmCxVKpccOB7dxiBR6xW6PDXZXu3F6Nat2fnpGXgx5EDec4z5wYwVP3lAt52LrbG
         EtoFlkW9p2gtmH65TPkX8Xyy9CUP6sIkfHcjYBVLbCVOhOqU29EUIWwJczF3Ntj2QY1r
         SrUaWrhvkPqVjHumW413SKWG1j0u+NK02tcM50JZcv24n0XOdXnenSBct5ZHkDYf2aC+
         4V4ez4sxSGrQcLhYGGOfGgBBweugLEAQZu13Knev4To1mKcjt6oRGUmd5DED7+GrPbJY
         EfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548547; x=1798153347;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
        b=j5Tmie6qpqCh/muXnw2Ise7t9i6q9U+pW29m38F7LEgnRZ6kqYjpqneGVKQZYkUbwy
         dERcH/72FRf8szaI1OGeAQ/mqWnAZ1MLTjBDqKV5cyWDVAXTmZaBlB9VgxwsIre9v7EJ
         yVmXo+Gj7gw83NvDKefYIZ2RItWsd5S/vuJ9lHpHcPPXI8iOic9wyvqeubSv2q3tA1UU
         fCzwxhiP5odrmZ47+vPA966Jarg+flgO5EHJkDsZBgeCWudhN3Vr40wDsBLCVXKtRR/P
         Ja6Z1zX1Gd7W98cdDpoSzxocSSxRAQcs/WVKZbqhjheb+QEmt+ztcKWpafgXBZa9CAHT
         +usQ==
X-Forwarded-Encrypted: i=1; AL+hErELrWW/U4W4HYkdnRjpt8AQDKecdAeQ0ZmbxlfjShYUCU9mz1GB/dffpc9Eam4pxw4DN8NVRDjAK7Brcx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiVySozzYCyQ2QfBVf3Nu0Z6cXsNVMTAsxocdE+Gp+GsuFYz3s
	XQ9f4ORSLBfM3b7lW6wqGlkuHhqHlhHk2nXtwCjfV2xg8B1suMXdwoZw5/nqUGQvdWJATQtinxV
	zITOXJ1EE/Su/S0VUihqpocox2A==
X-Received: from ioca22.prod.google.com ([2002:a05:6602:a816:b0:9cb:41b6:2064])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f06:b0:571:3ee4:9a63 with SMTP id 5614622812f47-583c0cba1e9mr251992b6e.52.1797548547121;
 Thu, 17 Dec 2026 15:02:27 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:11 +0000
In-Reply-To: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-4-dylanbhatch@google.com>
Subject: [PATCH v2 3/6] klp-build: Fix fix-patch-lines on new and EOF hunks
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Rong Xu <xur@google.com>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

When klp-build refreshes a multi-file patch with "diff -Nupr a b", a
newly-added .c/.h file gets a "--- a/<file>\t1970-01-01 ..." header and a
"@@ -0,0 +1,N @@" hunk containing only '+' lines and no context lines.
fix-patch-lines previously stayed in in_hunk mode until the next file's
"diff -Nupr ..." header, misinterpreting that header as a context line and
emitting a bogus "+#line 0" directive at the end of the newly-added file.
Hunks ending at EOF without trailing context lines, -U0 pure additions or
deletions where ",0" was treated as falsy, and removed lines starting with
"-- " inside a hunk could similarly corrupt hunk state or the skip flag.

Track remaining old/new hunk line counts explicitly from each "@@" header
for all non-empty hunks (including skipped non-.c/.h files and pure
addition/deletion hunks), guard "--- " and "@@" header matching on
!in_hunk, suppress "+#line" emission when skip is set, accept empty blank
context lines inside hunks, and exit in_hunk as soon as both line counts
reach zero.

Fixes: abaf1f42ddd0 ("livepatch/klp-build: Introduce fix-patch-lines script to avoid __LINE__ diff noise")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/fix-patch-lines | 59 ++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/scripts/livepatch/fix-patch-lines b/scripts/livepatch/fix-patch-lines
index fa7d4f6592e6b..bbad3d07e6111 100755
--- a/scripts/livepatch/fix-patch-lines
+++ b/scripts/livepatch/fix-patch-lines
@@ -9,36 +9,38 @@ BEGIN {
 	skip    = 0
 }
 
-/^--- / {
+!in_hunk && /^--- / {
 	skip = $2 !~ /\.(c|h)$/
 	print
 	next
 }
 
-/^@@/ {
-	if (skip) {
+!in_hunk && /^@@/ {
+	# @@ -1,3 +1,4 @@:
+	#   1: line number in old file
+	#   3: how many lines the hunk covers in old file
+	#   4: line number in new file
+	#   6: how many lines the hunk covers in new file
+
+	if (!match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)) {
 		print
 		next
 	}
 
-	in_hunk = 1
+	old_rem = (m[2] != "" ? m[3] + 0 : 1)
+	new_rem = (m[5] != "" ? m[6] + 0 : 1)
 
-	# @@ -1,3 +1,4 @@:
-	#   1: line number in old file
-	#   3: how many lines the hunk covers in old file
-	#   1: line number in new file
-	#   4: how many lines the hunk covers in new file
+	if (old_rem == 0 && new_rem == 0) {
+		print
+		next
+	}
 
-	match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)
+	in_hunk = 1
 
 	# Set 'cur' to the old file's line number at the start of the hunk.  It
 	# gets incremented for every context line and every line removal, so
 	# that it always represents the old file's current line number.
-	cur = m[1]
-
-	# last = last line number of current hunk
-	last = cur + (m[3] ? m[3] : 1) - 1
-
+	cur = m[1] + 0
 	need_line_directive = 0
 
 	print
@@ -46,7 +48,7 @@ BEGIN {
 }
 
 {
-	if (skip || !in_hunk || $0 ~ /^\\ No newline at end of file/) {
+	if (!in_hunk || $0 ~ /^\\ No newline at end of file/) {
 		print
 		next
 	}
@@ -56,24 +58,41 @@ BEGIN {
 		# inject #line after this group of changes
 		need_line_directive = 1
 
-		if ($0 ~ /^-/)
+		if ($0 ~ /^-/) {
 			cur++
+			old_rem--
+		} else {
+			new_rem--
+		}
+
+		if (old_rem <= 0 && new_rem <= 0)
+			in_hunk = 0
 
 		print
 		next
 	}
 
+	# Defensive fallback for malformed hunks: non-context line ends hunk.
+	if ($0 != "" && $0 !~ /^ /) {
+		in_hunk = 0
+		print
+		next
+	}
+
 	# If this is the first context line after a group of changes, inject
 	# the #line directive to force the compiler to correct the line
 	# numbering to match the original file.
-	if (need_line_directive) {
+	if (!skip && need_line_directive) {
 		print "+#line " cur
 		need_line_directive = 0
 	}
 
-	if (cur == last)
+	cur++
+	old_rem--
+	new_rem--
+
+	if (old_rem <= 0 && new_rem <= 0)
 		in_hunk = 0
 
-	cur++
 	print
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

