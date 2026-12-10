Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918150;
	b=UXgeZ4Ykc68C579bpbzwqkGd21UF1sXIVnU6BIsy6TgjKmkGQPaGLNRCee6EYY9xSjfF
	 4SjtzBxNaBYjqyLZV58nI/yU3QnxOPsjOk+owZAL64Fwke7AqlokSDmtK7YXWm/g/HR9P
	 grGDoSnUtbOPs32vWQFpxM78AxQKSNfwLGni43dYFRXQbfskxvNee1KPPBvprUShxNAiq
	 sMW3uxbImOvuFfBt4t6c2Mndj/B8We1obovgMbWXz2E7TKl3/5MVnr4zJnT72/EJLYIQ6
	 qZCI+CiuXN5pVq5Zhe/fSkBRYjyyI7/QAam5tsQBFMJr/NqW0cmdODISpEOwRevG4Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=Z7qDhU4DSVfcA5Hy3hWem7kZaZhno1cEqrHxdYRfMIzmAYtvm8zvzEUiQz6a7hwOxZuv
	 OWI0O+pdL/gRrCRifNzoYX93ghWgjbB2hf6f9da4HqwcLumB3UgF7Y09hfCv4u2z90GuU
	 ldo/QIZapJIdxdMpm67BGeB8Rj9VxeilpTkk8aCBLLaBuYC6yD6T+ybEKBdG+9wqSIHqw
	 C88D5n8fMYR0vBW4depTpQiM6Jza+UTlMgxZC2s+uIlgD7MyL/Xi79qEL8ok80qpxGTSG
	 0OCxVulqGcdrNrvVBz1phinfETtth+Jg2AUqlVurGy/eRJgp4zjDySVimG8LAftkgBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6980E606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6980E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552e47aa3so333298366b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=H5H6MhzC28KMNdQAJp7mCREj41UKZ95psslitqjk0wRAf8oOgEx0ss8zPfdNPq3f98
         qlpghuKD9KWmJGNz4GQiJERKDSg2BXKTPI8AU/EzOUJfkrnF4BNw09rJrF013CugNxse
         7vewOhyL54DS/3mVTq0svZfcf8pJOTWRgZlNhqWqRof6mkNU5z0Q6RXkPOBOs4Ffe73D
         qW1042LOdieVjBoxwamsUSAEZyOd5MFPhcV3zDlia8cd/otu5bnSjnj2U+mzbrz+w6vl
         osmu+wnSX+xjsd++3H1F1JniS1ZFOBG2RWJvyv1b9A+L6+WdBhJfOJJLCNkb62pqEzAp
         g4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=5O31TaqGbgoTNqdspdSLr7pohMzfSMusFEmmoBS0JvA=;
        b=gNpIglPQDfI20Q7e7uYNJUpGzP/+hmAQYkLyxB1uTSJT8Ao65TAS4dZaXJMDfxsORW
         yrZgrFok6hRaZ5o3z6LreVZpxOTniHIs36v3xntGyyYBvNrMIfUQuhQUm2ghDxUMta8b
         JmmON54OA7gpPhQ4zFDn2OIyUh5dHYOtyhpTSVl3FIbXRO1py34M4j011YW3vdBNfi8w
         JfdektRbS4BYXdMRYXOfsjLuTxM0he3LSnCGtwIFoLKRvYUsi+GWK4lPJdBOCbM5Abwa
         PZlkGGkkvU2+BNzo5okks3U/s40oLITiq1VHoKWL/4R3cLwEY6t8l/r3aeZLdOMDTNAy
         cPrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=TDXxY9GSxLSI2KPcA4qFnhiGOKqzrFB9uX6CM5gf0xrLG9fRV1UmuwznzcQiMDvs8K
         eXI3vDhJsJ8wfl2jTjI5Tbt5e4OvIcbyrPdLEqoFalLs+X6t3t8UZKp4g942feAPx6z7
         0l5R0nPjh/HazKTakY/xb/EwPji+f11WoZF9YytzmPVmg5dPjQQV3Q1UOWQVqBlXFCAl
         nluG1qYsMQTZGJJ4gH43en4ZIpTSCWsga/C2QEOebvKX9wSmy4zkxOztYNaJD2dToI8Y
         UEJgnSp/FxdST/l0vf6H656RPDhQ5eBXyJk1Ef0UMIbzpKOiUCOBdJIJ13PIm/WHWsGS
         Y7yA==
X-Forwarded-Encrypted: i=1; AL+hErEDBm7Bdj4E9NC8DrW78dpfXfJDsMgM8NHLlNUBkgh3QhfZkcP/EHGUykBeu+jkwbvifpetOHa3R3uKxNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJMCQuwOzW5uXBavsZz+u8ZcVnj7wvGoIuyT9e7nK/OqLbnSaT
	3qLlW6Xs/oK6ffnL0YXpUHwJFUlJaWtIt9etVHAaTJDqgJKLNsJMj0ZFH4Kur5UdwF5+P4WfJKF
	N4yEM2dNUo/cqEdTotsF6jPO/lHzHa+q18GhOlL19
X-Gm-Gg: AZFdTZcO9kHv80mQcAYeA9pUYH5B8bmApb4Xksh8glyFPu9umXPNwxs2/jiuJpk+HiD
	mbNf8ME9Gk+PAE/FCJ5kg5RjB2RoiSEAN4LrGPekyJbyxQgT3hPRxKpfRjciOv2op5FjHL/g7OI
	yu6aNXRI525UC/WlAhg4CbopZYYEmisiaIPW8mnf3gSt0nQEN43LNqHjzq6cpTMLUrvC8qlJ/jY
	Uz0vYPwdf6yhqP63wimyHpcYSmlCS0Sw/oMgPMBwnR/OT9pLaDcpA8SpfsI2QXQjo3RWXj62igb
	G9qQQSfrSyILp81ptt6vV8wUIumvWkOlh3O8rLDk5+JI3/mG9V0k/eny8PibEYM5NALTbr0svr6
	tw4CTs0DSvTjVsUm/xpAqO/Vk05dKlkpq4hamhSDABJs4TzvOBXFB20lt3/c6gKeQTC1F6RnIEX
	nbmii0x+j6kZR9hTLPRFMs/qmU+YFoBm5D/WCd/KYuwo6fwGhvUcBDZNBYKXpcnTogA5ihbt3P6
	r9SuYPsKBG03firZuDXDToUGMvX8Ei8AiKcmS5aD14TLj8nfrSt2jE=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
