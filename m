Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502105;
	b=1mA1xUVM35jeK1t10AiIJjcxgjc/dN8Abf5BvLge4wouTCZBUGNOXR9ghZDBXVTVBMIx
	 rpJ5qQPxXJoDPTcrmAfX/C2JgHQwVbmo5Ak+W+DXwgNnIRwWK2b1HTHsMvxuel9+ArNLb
	 JmiLRKRrpLcTmpg135iKwhQ6dsEajb8lBoRjdtwJXKI2rjGckvtLMxzjqF8X//qPN2I32
	 UTwSyufsXO5ynMDMQdqaX3KRDFNj4bPWb/nJnhUhSQu92nHMlem0MkqCxbgiWEStxHzUD
	 EXtYWnFoVViXiEVVzi05g0w9IDRoAJW2WYaDmnxcZEG26CKFRv4JVFq7su7ncQ2yVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v+qU3Tf39H2UZ4wwQQcgFaaCZj6AUliaqMxlSEsg34I=;
	b=0wvmNqRYLBbpRjRWKYPTqUVsQ+v+OET4dolWumr8TzPXpc3qEqA/2I8Qj0BRAia7va2A
	 FyOODdxRXz7an/ocUxd0mg0nNO054Bz7tZzCcVU2HJHUPutkbZLm+vAP9f+Rwn4WDgRsh
	 RWs0OT9EUFeShq94gpNPl1wD/Sy818yzvGHuxpyzDA41LZW2gHT7huY+Dlmr3yvzSIP9c
	 0GITevixlfc0XRKbuTCLYDtaFVdqAjHcVLEGlcCq47oInE+rwydyOT/WDaLsGvL5uGeDk
	 37afr0m7aOaCLia1X6LmUOhgJq2fKyiY1tF/czF/4BUB6s9s/f42XsoQ2kpyxNW5QnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OL16p01q;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754EA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OL16p01q
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f554371927so1397895ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797502104; x=1798106904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+qU3Tf39H2UZ4wwQQcgFaaCZj6AUliaqMxlSEsg34I=;
        b=OL16p01q0HfFdNze1SLJSaNXiOSBZvsfb4359Ea9YSTiBozgZavxiuFlqwcZbuO5nh
         TBkSNGShdVtheU6H5rps4blY71zunaiS5/rxHqoHNMnVht4rCmFKceVIXEVZw7gycbXl
         RVSkQvb8eG76oWMOhP6xoyKaE31nP5GL//lE0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502104; x=1798106904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+qU3Tf39H2UZ4wwQQcgFaaCZj6AUliaqMxlSEsg34I=;
        b=sOvqSYCeD+9GO46ve3bLit1BZV8vaKPmAKVzeOlXtAC14viv62Y6OaJjAxPQRuLphG
         ZTHe9lT9d3G2+3mOd17S4EXP6R2zhKE24QmnJa87UmAPbWnlqHvfsmv2ZzJIQT5UDvym
         dzJTHtkW0Az4XCrPVJ+SYk+V4quHc4DY6w8DxlE/c1rKHzJlXy1BnFbxWOgWnfsg972U
         M0JElhsPW1692I/Fxcy+d5ZxNmh1yMPE0xZ2nHCeNY+vY83nmhZyp+U9d/e7zoxltPoG
         d22Tjr77YnvsD6+x2flmAK0wO21X3dRTx9ZPnVudBmNcVMetaAeCG5wfWGg5TulzPYx3
         B/WA==
X-Gm-Message-State: AB4q+uFHDr/rXghcz8cUF2v2G/G4mADUpX4D7kapqjy9QIyfxs1fo8HY
	CWB6gQoTUtcjwtzXDHFqyiQTYKXOlBM32ImWCXrv8biYEDpT4imYNJ3GrS+MltGK4YGqeBLaTVz
	d2Mevy8U=
X-Gm-Gg: AZFdTZfAUhAxxM1F5wMs5E7FDx/LxT21WaXNZpdIefIoGyOQO4Hyhmbk20i2U92Xdrt
	Ao8AgcPkFrO0WW7M5OUnwDAkIRfAvVjmqi+I88gKWwDfpBiZIqCkYzw8XbnwvoqFgUC88XiFFjW
	f5lxeqcV6Op1JFWM/HgUwjypKBaFUbfDc1/B7qYWja1zMd8bz1h7TINmX1UBQj59cgsOtZ5BHuT
	d67kEqP7REatLTD4/Ht4te4a7EKHCW+hUxXuMIf9lVBLJ35PiadWK8SQgmjbzD6AcBJF/aFbfB2
	aL60zOOOCCklxBNXH07Cw0D+XIbUDuV4CiEdh679poVj8lvAjbL6ywfvaT/xTBp9PUmxx6aFmoq
	7ivhxwb/0LeK2bKdAIzaxmY6MtYzowYl1BE4O3HrwPL1C7IOXWC6qFStrnmtqIrUPYXEeraIL/a
	CCT9xpzNpMLT5S9ulkcl4qykM3lTe+cV7VjKquylvx7ls7YeACM7jYPxDFPYZOHsVJjGGdzMI/m
	DOotDWXPP67IsmmuEHY9r0IWB9BykmLZ5bjJTy9vzJkSFyk4K5bWAwYQ4zaSRsIaCib4qW9zmly
	FBxZQFoLq1xn/DEEMJz2gRHrDYFrYA2hqMLgMKpPdBi+M5wvU0aR1zhfC+fpuN5P56GccUsREdq
	tZIXM9/X50gJOK8k=
X-Received: by 2002:a17:90b:3911:b0:3b3:b8dc:5e0b with SMTP id 98e67ed59e1d1-3b95e47e418mr2139869a91.14.1797502103609;
        Thu, 17 Dec 2026 02:08:23 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7815531b3a.22.2026.12.17.02.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:23 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] tools/nolibc: Add a subsection for the crt code
Date: Thu, 17 Dec 2026 19:08:15 +0900
Message-ID: <20261217100815.4117519-1-daniel@0x0f.com>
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

Each arch provides a little bit of entry code in asm to prepare entering
_start_c() and jumping there.

Currently the compiler/linker/flags decide where _start_c() ends up in
the final binary and that might be too far away for the entry code to
reach it.

On SH _start_c() is no longer reachable once it's >4K away. M68K is less
bad at >32K away. SH is the most problematic one as it's very easy to get
_start_c() too far away even in small programs. Other archs might have
their own limits but I didn't do an exhaustive search.

Define a subsection in .text for the crt code and put the entry code and
_start_c() in there so they always end up close to each other unless you
really try hard with the compiler/linker flags to force them apart.

Suggested-by: Thomas Weissschuh <linux@weissschuh.net>
Link: https://lore.kernel.org/lkml/20261022100159.525910-1-daniel@0x0f.com/
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

Sorry for the delay on the follow up for this. I keep going back
and checking if this is actually right or not and not actually sending it.

This is a little spin on Thomas' idea to put the entry point and
_start_c() into .text.sorted. From what I can tell we only need
the "put it in a section" part and not the sorted part.

I don't think this is perfect but it seems good enough for Quake on SH. :)

 tools/include/nolibc/compiler.h | 12 ++++++++++--
 tools/include/nolibc/crt.h      |  2 +-
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/tools/include/nolibc/compiler.h b/tools/include/nolibc/compiler.h
index 375c45ce81c8..849d42f40982 100644
--- a/tools/include/nolibc/compiler.h
+++ b/tools/include/nolibc/compiler.h
@@ -21,11 +21,19 @@
 #define __nolibc_aligned(alignment) __attribute__((aligned(alignment)))
 #define __nolibc_aligned_as(type) __nolibc_aligned(__alignof__(type))
 
+/*
+ * This is a special section for entry code so that arch specific entry
+ * is always placed next to _start_c().
+ */
+#define __nolibc_entry_section ".text.nolibc_entry"
+#define __nolibc_entry __attribute__((section(__nolibc_entry_section)))
+
 #if __nolibc_has_attribute(naked)
-#  define __nolibc_entrypoint __attribute__((naked))
+#  define __nolibc_entrypoint __attribute__((naked, section(__nolibc_entry_section)))
 #  define __nolibc_entrypoint_epilogue()
 #else
-#  define __nolibc_entrypoint __attribute__((optimize("Os", "omit-frame-pointer")))
+#  define __nolibc_entrypoint __attribute__((optimize("Os", "omit-frame-pointer"), \
+					     section(__nolibc_entry_section)))
 #  define __nolibc_entrypoint_epilogue() __builtin_unreachable()
 #endif /* __nolibc_has_attribute(naked) */
 
diff --git a/tools/include/nolibc/crt.h b/tools/include/nolibc/crt.h
index 714256228914..fd185cd875a8 100644
--- a/tools/include/nolibc/crt.h
+++ b/tools/include/nolibc/crt.h
@@ -50,7 +50,7 @@ char *__nolibc_program_invocation_short_name(char *long_name)
 }
 #endif /* NOLIBC_IGNORE_ERRNO */
 
-void _start_c(long *sp);
+void _start_c(long *sp) __nolibc_entry;
 __attribute__((weak,used)) __nolibc_no_sanitize_undefined __nolibc_no_stack_protector
 void _start_c(long *sp)
 {
-- 
2.55.0

