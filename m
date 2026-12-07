Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682602;
	b=N7gOesDvRz6Xj9wTIaJFFcKCc5NlSKS/kacuhv4wLK8x+6BBm7bdva/Kg2iRTePdTxL/
	 N8/JZhVuNYIzD3jpRXY9uLRNeI9Qz6SBrht5VumOJOV0IYlrd8LdxgiWslhkMbILIwysn
	 LH+hbUtZUD8VkhdFxMGqL7kT4TDTdQgjmptBFdGVyvJj1bisfTdiSPBplqQlASoaLXesH
	 ThTX8X96WNs1gpHG8i1fQryDa66e2oiFwe7Y0muG7tqaDBGU8fsGthehqgBZnDwXCQc+G
	 kFObnk9zKr843+/H7fxIr476m3Xp4/qAZ2BrvH7zbXnzJIt3SNVTR3H+t554CpXs4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
	b=LPgxJeeilLArIrGBG4nPEUb0xpF+P5VTREjs8yEhUm2j2AEbzuC1g2EwXyJKAnl7PxbC
	 m0UuxEJq/XUU18dqTq3xlhtr77/liBR/dZX/++BSbdOSkNBZnxIKBPiQTf/44RrFLpqjN
	 Z/XIvmRxbOPFJC61XIu30ZhQJJsSPIIyWHhOH89XRjcjPz+k6RIoj1PgqR4vduRFYDJ2m
	 mgLp3u2Cikvj8F2PvWfJU7+RTGW3tHfKckun6zGcpezwRHGFydFZDb3qQJgcmhf1NuF14
	 YRflJuVdaGpOoH3wGc1wJZHGKTYTmlaEVu09qqewq+qK5V0WDQSwAHMyYSS25k5ohyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLzQiMGs;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA35606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA35606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLzQiMGs
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso2315073b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682601; x=1797287401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
        b=nLzQiMGsf29lF0HkXzWpJGAnjPE/aJozBdqYG0lQwG97YtjhASr1MAOi1JpNs3Li/r
         eLm9CdZq6ttPC/9CmxpS/GTuf32ktHJw0Z7Pp13QqNwieCRRQvYBgzLykuxHTxNJdx2n
         /avMiFLhua/F9GMofUyJRlJX99fB9Lhp/YTOonnJXyoQI9rPCVN5waKdBCbPSPipAahN
         RMgEG2ubewGHr4Mwlk4fb0dcFXXdsgbIqNmAzJdKiFU1OWLKB3f9dRb5qVnppUPtoR67
         c06i6Gcj1nre45rDgNwMRMupQFaVMV1HWzdD57nFNHaeVNUQ4EBGVpDXoTSRdMsDnK6a
         iXGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682601; x=1797287401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
        b=OgNIhtxA2iGRu66BukMN8Cjkg/m/fR1/mJ4TKls1o+WC+ZrDIQ2iKWp69NOmKQ22g1
         roYuMEGwysIlfIAAOA0+usAPriMjRix6cI2FVJGd8MISsEGjOmOLNo02YdlQlkQ2im+0
         Hb8ug06lKBkp0kw+scouPbXa7CWwfRmveTbD8H5ERmQGuZFNPveoMuWSHaAwmP+QNhBA
         zZD8v/+ywJ7RaBkHU7bRPN9FfoByfmtTxPqNJDXqeQ6zQXwuFXIzI2IVlBunR1ztgRqs
         l8Enlu8nuL0or/zmSuw/TOJrMNpZotkDrv9pMF/4SfGlJ+Npgns0ek5guKV9tpy+CWB2
         RWEw==
X-Forwarded-Encrypted: i=1; AL+hErFGDI19FjsSzfyMFUmISYZJGcJSL2tHT/4E0enrH1oq31kvgX8pLV7xHTu5ktiuoyzhsKXEOxtSdD7WTMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBXSNC/5PDysPXfDE6qOyG0Lmff2M/GkZTMMLCpFG/5nwMw3VC
	NR3Y7VUH/9RCsRXpOmtT7aUyLPvvqOqvT07aRfPSpRVvgnncSPHttIGxv3jB9+/UuSKWopRg23h
	nUl0FVg==
X-Received: from pja15.prod.google.com ([2002:a17:90b:548f:b0:3b4:13d2:a56b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2790:b0:3b5:aa21:c5e2
 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr11546234a91.49.1796682601153; Mon, 07
 Dec 2026 14:30:01 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:49 -0800
In-Reply-To: <20261114000730.2190544-1-jmattson@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261114000730.2190544-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668146531.61101.11369649709708293765.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state()
 on guest SHSTK
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 16:07:30 -0800, Jim Mattson wrote:
> svm_copy_vmrun_state() should gate copying s_cet, isst_addr, and ssp on
> guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) (i.e. the feature is advertised
> to the guest), without which the shadow stack MSRs cannot be set. Instead,
> copying is gated on kvm_cpu_cap_has(X86_FEATURE_SHSTK) (i.e. the host
> supports shadow stacks).
> 
> Check guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) instead of
> kvm_cpu_cap_has(X86_FEATURE_SHSTK) in svm_copy_vmrun_state().
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest SHSTK
      https://github.com/kvm-x86/linux/commit/a7d83ea3ec0c

--
https://github.com/kvm-x86/linux/tree/next
