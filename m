Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123091;
	b=WNtx3KeaRot4P+zxWyk0dsY1+OZBUR042czKEgnRwheXWZTsSRbb2EX0PphKnLzuDLW1
	 3pZpLjZiniUnUhBn85oenWizszFiDZMzEb+9y+J3El6ILhtB488ZsHv7LL/EUbRFkPIOS
	 in7W1WskBnkjRnfZ2Xlr16Iahb+lNOq4t2B1+1dyYEBqJAdmkl8HIeTIPKx13L4pShI9M
	 sETwVSnbO3jEbHQnUfpaxYgOvqdJnMd8ztu9/4FERIBpjFEv4O9j3cDURDLTSa89SVuY3
	 iUQO2veYliUFQsq06CFGMvQMiuW8mjl+IKypiSfJLEcqLT7PySxeqX4NaOVGRfTJRqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	b=Wi7oTnwrBIDNwyn8OMwSchKjUQmZV7puA3bzGG73rWLjJ5Ba6eiBXmlV69hFGDC2c7j5
	 TpRMigimL2j6jN0keWluuiP3jO/nKdkl/7bfs7tsIlc1ps+IphXOBpijsN45C1YKiAhQm
	 rqkcP/ZEBxxOGIWDC/lzfV0P6VfmCFQO3AvCA06x3nBIVX0vHErpVThc2zicEhoBrmDik
	 MVBTlU3F4Rz3Xi5N7QFIce6m+1ID+2uCLmcmJ1rhXXWSp2WoIIrS6Gr2Ox7mhebzeMB3e
	 D9cekQU5jV60IB5fjvBs5T/eCYxE80F2AnailpH0RbePMLRBBCpCSzaTgLPrloApDcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693B5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so689728e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=T1RNaReZqzL5NDrm98Lm5XHUGTHiwL6LOQiLvpJCg3vB1XPuVv957rkLVK1OUb8Nh0
         qQKOhKQrDBd+DyMJjUVyHo7pzquIxFRxR/FiJBkJZRcG/VosSPzZ0CGGV0BUXnIvOUM7
         d5PagkWIxAT78hlTnYvC616PnaXDWAy4KMMpZh3lyD1mhXYaFGLsv6BN9zcpkrCsrdMl
         gn48tQ2BYQG9sTwApUAlSSkr1gjY4gYmO+B+CUo6O1Mo6VthOzDZeScPHADKoYHTW4W6
         Plzm7qyQGh/wv1ZNYbGtOFShuDjVKskneJlLz2zLiunsCierQNP5br7SnYyyyygVXgfA
         ro4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=kXqqRD0Kgj9o+2cs4RZQvIxeLhZlGx/Q6OFTQ+ujvto=;
        b=sxWFa6Jhwxt4lUcRgUPqfpmgRYOyFAo3HN1tJZkwCHLgHkWI7YYj8DParJn+x2/e52
         PGGn/0NisfZAmo4oWMqsEMWncViwIvcj59cqm/6HDEp7GsB7QDafKSdk4nsDyghFJcFY
         Vur0pnNqvEbwQs5BgtXeqloGiSPYAJh+U0H2VFaBOPsel4Nch34QoyZTcsDM3r2sqUq4
         lPKWTrdasl7z3aQ8eh0ngeL0R4KP75wU7zJt/YvRMryYaIWUmtlQ5xpQFDWc5ZljPC+Z
         YzucWw35EspTUivavPaBZqOJD/V4IN4yR8BJpEPYBaYfvr7bx/r4QdfPbZIKtxtZMKCA
         JFAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=OYVgZp4cuJ4ig8Uo6+UxEM+q/kS5nxFKioaaFBIVtLJ+ne6hLYV9AULi6L0hZlQ8Bf
         3nPExeXQ1BXO14rCRPy4eiQuFrrvbjKvtBgw0Xwx5mbw4+9Mtygi/AXtV6s0ERs4upCH
         Gi9vwmM6AmMUk9Q49lGTXhUB/NH6X5eoUDoJLKopKOL0JRD/evA/XswJMk5cjOHvGeWR
         2DoD5TPVbxlBrY9T9KJNfwVTlaUHyp/cn4ewmndU7+++SchWJCe55lv33dh7We5BX8pg
         KT83/lMZV93TZwA3KerSC7s/IgYTyNdj1UJIj7fgxAT2F+POgcX8J3CzP+4zAjC4UkOV
         KTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=CLXwGRM8t452138wunEGfMsf+hrnNghbDBGzLIFyA8s5y8omCnI0IGwOyENwIWJBXn
         DnI/sQOjCXMJ+D3xntbsL3maa0QTRiNy8OVFO3Z1blJqpQjGd1WJMaUXHVKdk/0USujn
         rHrCPuG3hIpqGx1lRYE3gNt7bzXB5X8svwF7i3gNAj0JcfOtQMZzpPJRf5StO3YskNXq
         GMOohka+UNWrvss2HgY0qh4y6bWmcmJ8sHUyqVmfynNN1/Dcm/FU+zejXOWbSLUVduww
         1Wlkrb/C8T4o0GsZXqk7+dvKkxYdIvu+EWI0QHtCbJjTKnTDgjJQ5/Q3JRNTiqIWLt9C
         JSIA==
X-Gm-Message-State: APuU4Z+JCndA+/swyyLVR0tU5Q0kpVPkju4I7mk6+yI/KJjkCols6xpZ
	diIaApgOAj4c8xWR/Jt/om5JzOt4AlVWdGDPeCJ2TJoPpbSh1zxqJiTrw5qGYDIuh9zA0bb3nGT
	S2mENH8riWUuT4Gd7VB1ugH9Tpem2tV1ftI/q
X-Gm-Gg: AZFdTZc2jrub8hGbsmefzv1ABHMm/tAU28zzp5GFbcx+nfNnZL/3NzvoD4nFLKGgOJt
	3VFlv75CilHgZjOGKYk2FWI5LtYtqFDt7duWKgQbuZdOwGwzT7N7qf8MXXCtdOpSUhFaIjg86FJ
	eJtYAgeDljfBTD2wBvhJDgWdEbWQ03DrYW+uxGndtWqJcotzGqyl3Sn0G7Hi4TSkAyD8u568s4y
	FT9JuHu+eJBPPbWPvK8XRWFkrA3bLg/JyreCAyAECUbji8l3Vif/qKPMCRhi24dPIdf7+ySUwdw
	FeDZBpBFnYnvcK1cvNhGbybB6/9CH1HueAzsCMXGaC2L1sbw9DNk4OO5zvVi5IgrMGWota92ECD
	ENjdnaFIrlfO7+GgR0TdIDFYKxLmkwHbMqvsyKZlKu2TNKqU0c4TKmEs9zLvtcqxisEnsb6u4cj
	2/lp/StTRywGK7BEePbpj/ipR21j4YpBHvNkdbv3fQxB996l1IQKYv6CzuUJrZCpJTB37kb23hJ
	F8Ar0oXpPGjCsKhG0te2ObjoqNUNb2ke6EhQBtA157lLO2x3YFMfuQFDP0/Ri1t5+/j4c7q
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel
