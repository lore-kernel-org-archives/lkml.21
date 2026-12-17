Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548545;
	b=XAOe/+nAjOE2nKGrAKDmhPA0lpL1dcvRJQvU9bG22toO7nYqOIkYzh/hSo3yds9eUAt1
	 BfisnFUBX7NKyuqknZuE89LIDAaWxd1lnWNHDvPOY2Gc8FUI2jO67wQicNJkOeSl5GIhd
	 VzbBUMtx1gVjWuALcPd6Bxkdv3HHLBOr5aYT2O7UEdR88raxBPS7iGzbGJsmaQ42nl5ur
	 hBHDXozmtGxI2Ov0PZAZqDm59+6g0nnw1J1vgjODukbUUPSARuZvUCx729zjPY3GW5XW8
	 5BaWtPzmqbfL5wM5SFccBjYe38xSAke41VH5dGFYwTZUC5Hs60/1NQoQqskKgIRgc4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
	b=tppzgiXu+uoxLFCLLZXJ/+whDCP5hNDB2naWQSpnn/JMvTEsnRpqMKRKKrlpd+GQ8BB/
	 9Y9l7rlsdhpk/wxNo3gW7+PabdBi2saWrr/FEJlDTcYXFDALh/9lANSgMCV2FpJMLfiSu
	 L6x0OtXXKz/Oe5PoO4q1Sp5+z3aLwgFeqizC9R6T3ZgVillhIcyDfa3BTWJDac0pV7ss7
	 mrIOhiTYKHOqudtIM5vPp8yfOA/rTWcT6n7mEfI+T2Q8ZIt3QzMfh1EUAZIeh3e3sHkiH
	 twlEYfiE0MvlRFo0WpMCEyD9Bv4Evg8kh1EPot6STqXUTqr21uao1XFXBOD6CK9vPLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LvxSBjrO;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB668606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB668606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LvxSBjrO
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so900590a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548544; x=1798153344; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=LvxSBjrOvzPVxNnyx91arensTH+CAWdmY1UJAf7rNQCcRwsn8vknV9A9Rey5AIF/Li
         JUY06YG6UpKVW8/F86A2xDsTrpDwSmX0VogN1D588kSVGGra3GeJkwmRkf8uR/jubjZ2
         kJEbvKumG3d//usKfFx3FJYijuL43xgKqQawnkpDq8nApfZAJH12HwKRtY0dhU+BMkgF
         y6B9GLVozmHp++/NbkNamUk7mPTHQRcVIjBsSCX75uE8LRvbc4O30McRsoZXXpc4ybAW
         rLoF4K5aOwZCvnbUnGloqn2tb0fa52NavsfovIIYDyA9H/EcwuxrAUSaHXbE7d8m3epj
         XDTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548544; x=1798153344;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=cXQx0OUfJUVMHKcz+By4vse2ctBE4nsFQO11iBLWYeaN98nT4Wbnf2Qfpcxz9Puj53
         774Szqqa1rz7V0Xfz5Ht8jFffwjBhfir+3GMhzH4UYDVYKQh/5YShFLJg4LVY16qigye
         297SFTHJPuefJVwR9YOM12Frtfgnx9lj5AEn2nUJl2GfAFF47435gfGP2MV0S/kON8Qg
         rRM/lbgRmxcwIfBLQjXzkFkKeM5FhVt8TlKUH6O8CvyfiDolaLrVYjappHlB5cLQHjfo
         xa7izpiB9Q0kmAoSFerZ0h6f/Yk6EwIrm7EUT2YIWCHhNhGuyf1V37Cxyiqb3ubjkSMd
         itSg==
X-Forwarded-Encrypted: i=1; AL+hErHRYcw20HmGrQ8MQxwBqbynG2gU/C2VtMwF6p8fvtq6APGDQVp+raROLyr5cZZBOHrGVJBtiR9nxz2ogSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWIfyEviNuKVt06Y/UEH+Grz/9Ou0fbG9lgfet6TdoKB0rPonv
	PDCF2M8njz6vWEZ4/P9OBj9rMyMugtZqnIVxjWrV7fxdXigc3rSKxU3EGjZLMPi6T4kd6DGqnF6
	+IQpNhhkq0XwtsCxleoCU1mLQug==
X-Received: from pjyq13.prod.google.com ([2002:a17:90a:e08d:b0:3b9:13bf:2e87])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id 98e67ed59e1d1-3b98f67974bmr123642a91.13.1797548544098;
 Thu, 17 Dec 2026 15:02:24 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:09 +0000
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
Message-ID: <20261217230214.3170732-2-dylanbhatch@google.com>
Subject: [PATCH v2 1/6] objtool: Do not classify STT_FILE symbols as cold subfunctions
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

elf_add_symbol() reclassifies any non-klp, non-section symbol whose name
contains ".cold" as a cold STT_FUNC subfunction (working around Clang
missing STT_FUNC on .cold subfunctions).  If a translation unit's filename
contains ".cold" (e.g., foo.cold.c), its STT_FILE symbol is already counted
in elf->num_files and then erroneously overwritten to STT_FUNC, causing
elf->num_files to disagree with is_file_sym().

Exclude STT_FILE symbols from cold subfunction reclassification.

Fixes: 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/objtool/elf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec19..21254cbfa6c26 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -556,7 +556,8 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	if (strstarts(sym->name, ".klp.sym"))
 		sym->klp = 1;
 
-	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
+	if (!sym->klp && !is_sec_sym(sym) && !is_file_sym(sym) &&
+	    strstr(sym->name, ".cold")) {
 		sym->cold = 1;
 
 		/*
-- 
2.98.0.rc1.299.g237ac43ce3-goog

