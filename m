Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872683;
	b=Qe+zFuMOESj2fS9KTmFr77a9or3UDnYilk+GP0op+PmrzPaK+H4zvnUM75+na4w4FZP4
	 6+0CseL2pb7MHLVSE3I+nZNBze9YL8FDbEDUpPUmHnZEf6GfcJdQK4u7La0QIm6CfjOu4
	 +ijegeyH7tFcDCx/aGTBKeyEZfGk7O7eGGdFGkt9hjgmbCisJXi+Ply+s7PGyflNBBrjz
	 alHFX2tYEH9Pc0bTX8dbY5ooRhjGdIieIAbazL4B+ka7K+vUo8Mem8XHpoioBem1qoHhL
	 bfgW0g/TTuPl41WO6KvB+yCmFhQlFZXxkEL9LmNnyCFSf28BwVUQIHz1X0kxrzldTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
	b=wzaLGAniHC3HDd/nFIXuQLtx7DIcyQrhlsgSUb2un6fnx++6Nv9mipwOQq4Xdhqp66iT
	 2t+84AGD4RvTTiCtTK7SR6EbKecMB/QCu3ctfeEj4HuzlJGaddzgDTtNrPHl1+BI7U715
	 MSfXr+mnBeFgvHFLelZuBKUYmS6N03cU+akO/fiMy0xMoxFQWAXdGLMmQJxEpX/FOHszc
	 zaMhma7y5u56TcVEQemnFdwOmwiQ1pcKmWTeE8RWETZ/U9oMC8yuTZ9BgTKDuH5PFe/Uo
	 5PPnbesP+UHo8sqEo7uuxjtdek9FoV+9MW+4IsY6yR+4kJtwh/KOOEn+9c7f5NjSJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DWSonJdq;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F54606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DWSonJdq
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso138802a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872682; x=1797477482; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
        b=DWSonJdqQKyv6qmlovBKvozHCpOk/37eGigM+Nr0sA9dAfQB5WZ/PjtVHIJsk2EfTJ
         4lwCz6XOww1lrRo8e787PCp5H+uR4NnCu87dC4mSFe7fVz4Y4/7XF663hGFFsvoEQpU7
         PIiZkRsPEIuP22GB+W85BU4LUemaHgb9cdB4vPQc9sSfos2kOEMPnBdsYyw884ASZUYO
         n7OiMIFXYsvebieqnbXTkHgEh2rExAzmyAPgr6yDzFxv0jaqx6MoCarUAwzSzF4AcQ89
         6Bv1Y3VNS+N05xxwQuKMl/9DfvTd0am4ahSbpEDjaMNhA8ek8SWMCOW7Gd7pJeRiNEGi
         UEeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872682; x=1797477482;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
        b=AOCkqRd82hcmNTiE0pahGY/eP+n+QKRCX4KaWCoDKp+d5hvSSBhCWA0O7WWUjG9Te4
         B9yMNfdar97ZUbrPmYkuRthzFCV+AHKQfV9zj/AqTrsi7quwOwT7HUL8wwpXSrO8pvWf
         uhAZerOcQ+uig94iKnsFYdwRZHYfwSWDbmlP4mrvQHS/lx0A2SbtYgd5YmEdwtH9Cf4n
         G1y0ohtBH/sVHPdX1/tY2N/zS2Flw/RRlk2XYANnVVEmfMYzw1LOa5pCV5LccG0D/qgV
         WHYT1wv5dDPJuPeYJUAal57oQk/MoqfcRFSd6qRtjLfASBVe+WYZIJNXDBf9OkzlXsAz
         nDkA==
X-Forwarded-Encrypted: i=1; AL+hErH9tHFrk3qV12Lxop5Yf8mOCl6R5fb7Xq4zW13VodhKofMlvzN3c/82lpUuwvzvV/CVRuJ3IDbk0Ki/nhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9/p1q4TTSyrtQueyqD49tQXjqbxIE6B9wfo649dIGTxwIkTp2
	t1pBd8ep6gYNa1682budct3Oj/fSCsvaVaBWef05mVwYLxiRBJK4cRjsVSCrNUq5OU91s3MNZso
	eXYZp8I4yd/jEAeJ6q+yF8OUYag==
X-Received: from pgcko10-n1.prod.google.com ([2002:a05:6a02:8b4a:10b0:ce1:83e9:e540])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9c93:b0:3fa:53f1:abf1 with SMTP id adf61e73a8af0-41c5c9a0bd0mr5464949637.66.1796872681779;
 Wed, 09 Dec 2026 19:18:01 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:53 +0000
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
Message-ID: <20261210031759.1376541-2-dylanbhatch@google.com>
Subject: [PATCH 1/7] objtool: Do not classify STT_FILE symbols as cold subfunctions
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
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
2.56.1.987.g2ec0ab4260-goog

