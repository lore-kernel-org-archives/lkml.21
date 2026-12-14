Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291426;
	b=w5eAjEVaM1mE4w6Gdpj1X9N/nMZrB6oFMcFmcHn97tdk6dPLz6NoFPU4/4U7XtlQfArJ
	 vQ4PbPdhAEj/bWJyWZv5YSKG4Id+oHkT56rPqQ6wcSMmwYsOh1rwXtLgiTRp7lYmYQyAP
	 0FJzauXJXpkQmif52yCxfBNgnzoUhQOKSKLASfqypRrT0xM2CNPwDMfJoKBBf94XCigPB
	 9xx3THtuI5cQNcCc1H4FIukrpsZr4MfHaDeR+HfM1370h2Gf+kZ/wkvpDsJog5xfxBXBh
	 7bL3NZuImWSvaZ6xQpaOJrgfOVnwg/zuqvgROhpExm9eGl3Pb0og1vv5WprdMgZkB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
	b=eY6emPAmsdKEyeEU2LD+euXAH3k+TZN1+7w8PBc62cV2tJXnjS4kVwnhj/4zvxFAAda/
	 1gau9a636Lk7iJhncdL2hiUwQkNbBNwvxLhFD622P0EEqXTSg70DIuVCSzRkzCs3jRQqG
	 ppgxQ9VwuqtaMGe9zJDw1Ki6v1mKmIiPQQH6cqzZbGEjqZMq+Y0olJ78z3PWnWZNbbF0l
	 kpOd8G/V/ojOINzfcyIw0q1uTl9adm1IK0mADUOoVuDhK6ZUsig+GbDzrVDDh5ECdZvfL
	 aNurRpLHqjpIh7/vBbmshJ8Bg39e6N16P3zP2K2ZmDU0QxEq6cSkOjUVeg0ZB2gOPmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbyVgfl;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE7E606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE7E606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbyVgfl
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so138657c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291425; x=1797896225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=cJbyVgfl7vJcV9QUbc+2SmplBV5BIKSCw4RTUYjhzwnvUX/Nxa9kTJRtP7iQu5hDZh
         AKfcPw/3ObjBxnvBkZjcbKeeG1tJPVeOUJLjr7Qi1jGO1FIkp+0UHHJC50tVkrcMZTm6
         adUaL8fuxf1Tqvd0lVWAIj4yHApx1g3PXVzo3kNKsEOKg2mqJi0nEdBmuWP4/6ABi1Vu
         RcRDfx4prT/04lFUdnB0rKMrc9ekaXzYbMMSNWP27XSQ5ygXMnAs8TgrWXGEaQ01i7Zl
         j007wOqd4YYKKTy5md6+INXtW0fqLxYLAoY9QERqRgIJfrjN54tjVkfKGXl9Mfprw8h7
         zzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291425; x=1797896225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=dw4NlxxcdwSpzxrbZ11SeF3MJQEE7P5vCJgdkNnjIRsp5J7AIMwM4jOngckN5puNCT
         QPQXVsLx1vrUaDFnd3ylQ2aPBgFMoSqFcgVNoBs+p6gx1Ee4ZL4rZkHmcfHjYNpp6PLO
         Wfrhx4DXok0ZgwvGRyPIjEQL3fUlcrJnJGnnlkhCnLes3mrOAEtwYNYOTSojUstl9+la
         6CjHiTm70Kn9dE4bDp+3VjuzGWzIM4YODgEfs6w/8jlXd3aoKEF28ZZrrZ32o83KmHia
         wkAQR9yOrx87neCF8E31wDrfMYXdG0EmbSJ6OtwPObm3QjzC9Ru4tlDZGZN7wRf9AzqN
         6fTg==
X-Gm-Message-State: APuU4Z+OXN8BsHC6gyz6D3LeJigl3NPozkDWxSNXwFdqB59/VaEfnlq3
	X4xWty/SAL35Iqw+d/BykSQXlZ8i77h4OkmFGMNZmBwZM3seRxtFLt2ztJ0PTOzwyP2JkQ/KWmp
	MhkxPDv65ZVQ4cykvTA453v9Bv0rJZCepnE/kNhvJUODbWvyEcOYSnnPeWg6OsWpOvqRgPFQiaI
	ollPXFGGfafiIFzgtdjUQ1qk49LURoRM2vBvgCt/JKGlug0hyi2A==
X-Received: from dlbur21-n2.prod.google.com ([2002:a05:7022:ea55:20b0:1b5:9bda:4c97])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4185:20b0:1b5:43af:1bde
 with SMTP id a92af1059eb24-1b6252bb92cmr5819603c88.25.1797291424522; Mon, 14
 Dec 2026 15:37:04 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:22 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-10-irogers@google.com>
Subject: [RFC PATCH v4 09/15] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.56.1.987.g2ec0ab4260-goog

