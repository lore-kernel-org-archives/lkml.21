Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872684;
	b=mKbjIr0nx67mqc0fAwHPh4HOQQ2mdxx/UhO4pgIv5bSIMvo2auFbbATeZBTsXu2xpPzI
	 GqzlbSrUStaBkv5oBnARA8OorUYN9XSEWp0UFCoFiLW2bFCZnKhT37ZDDNx8IBFKgmE+s
	 xZG9wixgIw9UNBS7c2pJiH8dAlQORRRCcPX15miOAiyL4B7D6kqIW4dAdpShvLbrmDB3G
	 5PyR3e3QEK9z2A6TseXiqPBFpoWE+OSB+Id+2C5taIDCbrQv5vyUlW/1G/V6RqsmSY75m
	 NfrmuH/ZjXdJUuup+TtBK7g94ZHE/gSxP1jXVNmMQUEfnTr4CzWU93DKOu6z1d5m1Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
	b=E9opdUpZI+hzU+AerAc/szyUnqDN3yZJLlVGwj3nPEGWCMDO3DZ9cDkVNSL2nd2D//k6
	 jchOakACb007FfEHI2IENqrPW4p6VEtZuIqx0hAbH+ZvM5Ej/VLhWCVhkDBLFv7CEOBxx
	 OCUhWtccAl3MLb+vGONuOo342BES3Gi6R/5bccVVxI+tUs0W9AlRu6MQqa4Hy9MFelnxf
	 +oiCAsM0hR5rLhvbn1KbJBegFJ/o61Cpx8qj6unZFzGLownO7IdCl5PErdHzSpZ6sFLMr
	 sxENgSaMPw4pIDxp9WNVmiDfY2GI/gHQmSZCTwXbo6M5ILBCyVekMsYDTUSHoLDkgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwF9jeVY;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339DF606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339DF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwF9jeVY
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3126576b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872683; x=1797477483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
        b=IwF9jeVYCipBehEW1WFUYqwoNTcqJmTHTafAyE1T+xyJAZSKwGOO97wCy3VzGHalnl
         53oGgu9cRAvjTtKP6sNfsNPoRNZ0LJoXiE2K6WVKYL8uuKSs+3myYnRUc9Qfe3+V0tM9
         wJ8kB/fZmSp0ZQ7ifr8opG6UYYSzvE/ar3J2LFT1h+xJZ3BxrgtC6r8Y3cEaFCk5eM7Y
         VR7+Rj6NeNrW/eN2RvXJsDOVR0nyNreRrnLfEiXUfQlzsYrnhJcDejVW4ORM5HtsZIUG
         7MoxN635SMP3+pRFKvYdBZeAHv1j6aveLX9tlOR8QzNlyT4gb0ga8CFIPwIWLeVs6dqi
         2JVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872683; x=1797477483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
        b=xOEXx/+VHu/hR8ZW2YJ4ewYtKjkUCf9G+lw6Z19DDv/o26ah236IXzFSwICItOFCoh
         jLDDgvu3rxv4qDSYf4Z1wE9jb0qhbphILr7jeuTW3qp7wVEZSbPYfz08A8ncHlyQb7EH
         AKloFtQzf+ygmFdKSAmkyWXqP4TjTvxxz/HQv5ebOfDz+SR50+O39c14CVQldEf685CS
         AF2qAvwPhW8MuYEdLdkUE1cPB1uap52WZVxOIS5nw8dFbAJXEUZzhOqvwBXqBZT08nnD
         W8+b6/bFUR89l7SI5reLEW7zO6ygTafUUz8VFNM6fi3gv5s6RqAQchTLWtV+RIrThLMK
         mW/g==
X-Forwarded-Encrypted: i=1; AL+hErHqvuNBxRJZK8y7vIYx+nz/Ot8ZlRjzFaN7IAsf5humvGW5RLHrU4m+hF2lm3f1mF1JEizYgOZHw0bBDUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0IVj9eckGJ504kvFyg9i9tLUXSSCi8kOJvRtBadECGOyc5A5p
	doIGCfhKYr08t1Pvfu1u5UDyUAfDLlH3vo1ce06Q3KJk9PKTVTFh2rb3YxNfdvqUBP5J0V6e+wL
	BPUAGivwiKx43SfMJsxP2enDz2w==
X-Received: from pjbci23.prod.google.com ([2002:a17:90a:fc97:b0:3b6:1f9e:bb71])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2c88:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b86f4f169fmr5305062a91.54.1796872683347;
 Wed, 09 Dec 2026 19:18:03 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:54 +0000
In-Reply-To: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-3-dylanbhatch@google.com>
Subject: [PATCH 2/7] klp-build: Fix fix-patch-lines on new and EOF hunks
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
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
2.56.1.987.g2ec0ab4260-goog

