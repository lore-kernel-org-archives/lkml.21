Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=pbvo+jF19vVkOj+4fFNHRoTiMsq7s00dtuQ/5bQA4iqwBfcONwYF8OAj8ckGLkxQcIld
	 DZmeqWHyXXY+jkDbbuzyg1ytF4ek2x2sZ/5/ggZ4pMhV7j+CJuTPokzAToQP3oMfB0MJl
	 L4wI3PxaptbTyWRciYrB+fZwi2f2bl/tlCZUe8z4VZM16fzo4C7ivUqb9SE2+CdvxBaD3
	 hCBIm5V5Yi+dGzUsAv1LHy8ZGP9Mis5PAOb8nXOsE3M8Ntz9e6w8NV7rPpsHodjxz3+LI
	 Gok0YJDWI5lHzaaJ59rGy68LDhO4d82myykLN+i1UyT2PPgPmXka/kwgJL6ip1PkYTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=PkFKqa83feJnOY2BHR4p6JW6PVG8ZD4u+gT9PJ0g+rbMZf6eiHJdMIbKb/jkrN79+GlF
	 bVsrPurU4QgZ+USKRiPz6OwQmb+Sr0l2fzuNnWv4qXwbfTr87X1Qn6oVCkbNRvpfrM3/g
	 P+PzSXqxZk4ZMfe0ZL3qc9SfBA1mQ6uBg1wHZ/LEJ3rREHYz0iQSAlbcJLJeIUSwJXOZ6
	 ELRVgZHZ9vybD9vt26Tr6p5BzE+l9yX1ME8Kw2P4tbUdWuG6J+xriyRPU55CevdHALcNJ
	 EMf8sfo4AHDYW5Nu4KUlUWbzaZi0fzAvuo2EGRRyKqUuweeQefPcBrGXk8+pRQ1IAWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADA9606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADA9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so40591cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=V9qQgfH1EVBu5B1fztIDe9ApszLe3dSTe2WctsUwNdiKIj+tS8E2Hl7YEHR2UAf40F
         u6sL2axpwRhpA7qLv+QVkgJRGHbMktgCwJvSid/AC92wiB3BRJi9yKjwUY01HYNbs7qe
         lJ17zqUn0qBHmYhO/dOQhAuK0g6NdLL/nxPQXU7CwyP+2PhyZsmeXam4nv7Tw/s5F73l
         MdVwRXjDU7nNSLbDBV6NOtXz+qqStXFzfrZTRMsPm44l1QBLeMU5plfzJvzJ/yseGYVA
         RfXtk9GMqeQIem2ePRzjOJGRoTzr3MC4NLahNoDElFOTXYsqVsNOrtprok5XEfbKAXZl
         FQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=aMBqwrF7pqII0VOifgj1bumiPNyB7HRmAkKJZS6m9OY=;
        b=rJUoZxgI+mmZvOzvjbV1kNGbMgJY6M5r1mYCovte6PgZ8jYOgEwCTVZDVsxgqZaeRd
         DT54Lj9jks0LAL4pO7hTr6e0Q8i7ml1dEOn6XZP3YvWRVJMVEBDREq84vcw8uXq433Ps
         jB+E+WbhrWigwsQzNt2kmb5ijbM1jk3HOroYuN9a27Ytdg7IpPAzDihYh7pRSOeWU+fx
         MD+eoF8h4WtzVBRLIYRna+tL/fGSG9AjI0Px5BwDrJr6XtuSEgpKM5Ntje3ENWLEoAiW
         B3vf3/5V0R0Iy6g8kmwUPvUsFEpRC+oLYWcMKFt843Fo5srOwe9U88dc+CL1yeB59yXZ
         AVsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=yVRyYmYBsiclrEqN7qYnw+HmUfWglemTjh1J6TfczJdMHo0bEdODnZNkdusu65Gpku
         gW3jxlihZ3qznpWuyPc5v2e+P9oSc0bqHnbD0+SbQG++X056RvqrzIjk0N2GHPmIr4xk
         iZ/uGDPmXdqvVTWpL5S9L69Fxey09tj1h1CmsFc9XGSGKurcJlPdV7YzOo0eTo9VU7iC
         fxd3twotiDnU0pjwUuHNdY95LlFVlyyRYJE+iEwd1NZZZqTY9MmGxqcHbhLJyx0blR+a
         pMiemOxL8UfPO1xHiwTsmfoMoAOUwa3AGOPrZkkcs7POneVjhth8URt/SxLkdD0Pi4au
         1qOw==
X-Gm-Message-State: APuU4Z+0M2aHYsr1Ftjb/QhcSHz7LAtjwY5gdmt1uVn1rtmqSEOIfomH
	nNc4yDpncnjwT6+0c06vwV/nachG1sPzCmM8zFgi6Trp+CPWDPuZ6UlOB5AUiP4kJXWHP2wv0As
	ntogpTONa7vjf8f2YcZz/uJTmPC713lLbZk0QWoVx
X-Gm-Gg: AZFdTZfcRBsuRUSAavW8FE0nuQ5AZ+IJx0SDTAWA3G8AXlwrhhQ9/emQdbwVmvlsWT+
	ohaM17NMbX6u1jkqMNEJlMkGhJ3hq1YO3KQ339SnlaQq6jKqyTkZqR5NVtEJOt/jwu0uPo35+0V
	iTeqI9JVt6u9HpcYjwOW2Spt7voKByGuQINfRnId+qnZwuFxWzAy+63GuRrsWJ+HrQ3ZOCCqw0o
	hqPA0erbncajpmxpJb4OjYPkZomB2LQr1bmfWqgniJvrQwSh0mInN9EdoGceVbSd6zaOvTt2Tel
	Fjhk/zSAnOLSFxMyOmhE529kVtM4LBAP5oidGTnsx4ru/mzHEfpKolZZB7Lc9YuRexDlMEyveZ5
	OkRH4DKd0GZxqirs8oVig2p/+xOHwzQWWm5mBPyhqU0hL/o3uDWnDVvlil602x/NHAMw=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
