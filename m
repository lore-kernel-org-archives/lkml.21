Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399178;
	b=VbjbA4K0Qkkq1hcMBqM+qs6vSn7vpwtaeYoReJet65H7srZPnL8Re8uaMCOl2IoXL/zy
	 IOie0fq1+out6CdIopLSFj23rUbqdfAnf+obBdzwSBwiya0d5I0q2WTs3bdNJP058Pvex
	 rTfP589tbFjml0hpRN/aaZIRwNaPFNMIVGBIEXH1l6q2LbNk8DTToswBhzekdL5+Tb1hs
	 qOc6lNPTmR/bcqbLsrFC3fu9RqsJLWsMIRdtt4l9w5boU1bCmQOUmmrhmLS0bCVECub+h
	 D5zhNnPDq9ytehyIF13n5FcdmRTBXHuLprwEbsltCyWFhSSG9uog4XUKRlRNXKJDgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
	b=AnvPpJSndvNtYIU6xC9oTuxfefTcmpGDAjtOZE92al0XuEJNWC/ZAn4q4/p/dH2Mjf5J
	 OrJa5ETnd/Lp4mL1h9LG9eW/zslQ/6eqd7Tid7YJc3U0CfvzdzyyA2nbpbSdQSr2xSPHG
	 oBgidabVeIQzT0BU/BLuY1zuh/rpVhPTkblwg4GnALkD00evENx1fG/GF06nFZ9j1SPF1
	 pk8y5lVK+4YPG9fd3BhSWinQh0cX5BYpJZroYjXdb3ZIsuK8CRZo0YlBGXcQ4T/CYhYrh
	 XufmHLG01ATMf3PGIV6n9eM5qGGzdQSMJK5mCBw22AZr5SUmUkDeSFOyb4rHSFe0KxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18942606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18942606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso2178472eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399177; x=1798003977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=jszXWvD3Zb+BSsZWrn3L7wZCGF+ULiQx6E/werm5XvLUx4uB/kXQO7AGJ1mlJjm3dh
         s4M/ypSu3Dy2Gji5jCoxzdBEbCAQ8Zc3PC/5hDJ3Gd8puU6ZlNccMPvH2UshtmjQiiIy
         k7SSs7z+JiTPbTM3F22k8p5EsOJGiNRTRVuAwVV9zToEbxhiBjoSs8hK5dSn9IEW6esd
         5DDC1r4iilRVoK0k3P8pugoXPzJDiOKOKOKaQQkylrTouGcSloMbA3ga2eiymyhj0XQq
         XiSAXiFEvvbstENZlRUIWRkuFMtERqJBaFYbpP3MpNvpV8p7zE/mLLoVluY2Tce5hl0W
         Mpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399177; x=1798003977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=tf4B0MvPrrO6ffYnuyE8z/kpi085UYc21ux5p+0Lq4RxgCliRplt36RQmjS9MR056j
         y65NBxCnVYkVN+fxKrSnEMKC/02Bf8qScTdIGBmCloYHiX3udcGJ9yhE1Tjjy0M0lKet
         2cSMkQsoFSwraxH3eW0UBItF9cs0xIgZUA0vx6uE6lcOSSsR8EyRUZ3CyesYFZZ+BRs8
         fsUoDgYF8WIplgcU2xm2SXEaNOw2JMV+TWjOk6++OyFx9aLP0sXx8GnnETw95wTDhtXE
         qCWuRJSWnVbEZcxa1i8e6mclUZ7LkEmKnb49Q9RtylPmDI1fnyzKqE7bIcKSSC8epc1m
         FUew==
X-Gm-Message-State: AB4q+uF26e2+cYnsMZuBGnQZFYhV9FvtlVhjMt2g5rIx6CLQjyC5jTu7
	pdAH/xm0DPFTbEqyxuHuoXRP7Qusy4PBenVI3udSRi9OlijyLlCgAABsodPkpzImgKdKh8Eap80
	4Jnwsz3zj8Unln0oMhDtJGNgnh8cPResCoMOcLW14jS2IavC8Sc0gYroovb9r8oeLajKqqTANGP
	WQYGyh/EmY0fGjDQwrmasirU/RY7zEMM83EkG2QXR7Nwzywggyig==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-38a54377462mr2504471eec.6.1797399176926; Tue, 15
 Dec 2026 21:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:22 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-11-irogers@google.com>
Subject: [RFC PATCH v5 10/16] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

