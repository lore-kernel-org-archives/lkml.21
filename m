Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161567;
	b=q2ZxXctK13eTMgtNKhaemdN7rZHvN8T3MEmqX2SDRzfZ8V08O5qrGhH395lVoNbXTsZo
	 2HDwUkOz7kwsqQfZ0dFnd7z15ecjNDMeMLiQjCQekYDb9YQe388CmJTcXmOkxVhfEvDB5
	 p4LIpuWMTfUK/anapKaTSYM2ihc3SWsscpQABadxFp8f6UtxCcVQYdF7m9DZjvbSIEXGi
	 TUBz/FZJNB7vkNraoPs2ye0Fo9PbYRq9EX2TaVNwxSxC/+AERcRGP1dKWRTvurVsFNBS3
	 k2bzQk6ttjJ/lARUZFXyFx07GS4TYruemZRemsffy3ReWCDhjq10BK1HrgtBcOHR3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161567;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	b=1U3/LQzm6AEEY/QXa3m1dZcKORLfR+dtLzN1Lmn1w1y0NoJs0dXLYlXqA6pShgs3symH
	 m+C03+Z0TVKIk6hYlxbaJs/Uj3xivpGIvKAfyM/lhJFRAQwMoD51HXzd+Tbz+Kugn6xsU
	 V2vH/KE8apwKRFdeg9ACouhkfD/Bp7/VCQQOgrhZhFbVSHcWGseHSdKqdb1yKcsMmmIY5
	 o61LkvxrfEe1ovRQM7SihdkbDw27d/Wnj99jTtR7LH/kFdW5Da+c+lpFAg5435FNaIp9M
	 O86Q3aQIy3kptNTmaZv4z/3DwnH55Y7zk4sUjKVDpFjGMX4b6N40xl0MMFwb2cWq72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF81606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A481F00924
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161567;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3fTBgFEeoiUqz4c5A5Iyko6PMvXI88r0IjL063lm7fued40mbXWdvLqWGi24XEwG
	 4/BcNKCei3ms8Wjc/Ny+zpVsM7lYP9QzZnC6FDN1Oxtqhjpqf5UP2Apy9TaM6UWDND
	 tw7yn40vV9Fgm2blws7hSyKPVl6k/u4+lzVQktCC7OHJN4qEQr0BILHivG8uov/MaF
	 nxIi65ybJpkceVwdMnwN5R4FhfAHzpgp6WEf3u2BpJ9y4CtMSKmCWmm6bZzDoFiAXZ
	 /4x8BD8E0L7XuHN0GttAKtyd53zGGm/nXSUT8EQuN0O2gs4SYbJduAI3ohSOqF0jrE
	 4rorD9VQpg78A==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949589c1495so1106505285a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:46:07 -0800 (PST)
X-Gm-Message-State: APuU4Z/r5FAk6kC4iPyFOkkyKb+MTpRRYIBSTifC92i3myqtnuYaUU2v
	/uvLowt2CODFzuGNHC9egcaw0rwW+fhpUeYA/zr0/cijE33QlF5A8F2DiJxoecHKr8QUsV63+3B
	oX/dzGMQAOQolCBzUHDeWrQT/tc763Hg=
X-Received: by 2002:a05:620a:448e:b0:949:673f:72b8 with SMTP id
 af79cd13be357-949bab7c484mr6588776885a.82.1796161566275; Tue, 01 Dec 2026
 13:46:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
From: Song Liu <song@kernel.org>
Date: Tue, 1 Dec 2026 13:45:54 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
X-Gm-Features: Aa3M54r49r9vyLEjdDfWC1tX6EcCpBukCGA9PCKoevK80h8X1fUKb0drYHdd5N4
Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > The native implementations of several pv_ops are static inline function=
s
> > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL th=
e
> > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > that copy. Today these copies are not traced only because the inline
> > macro implies notrace.
> >
> > Some callers of these helpers must not be traced:
> > restore_processor_state() is notrace and runs during resume,
> > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > and arch/x86/kernel/tsc.c, which call several of them, are built
> > without -pg.
> >
> > Mark these helpers notrace explicitly, like native_write_msr() and
> > native_write_msr_safe() already are, so they stay untraced if inline no
> > longer implies notrace. No functional change.
>
> I must say.. I hate this with a passion. This is unmaintainable garbage.

For these header files, shall we just s/inline/__always_inline/g?

Thanks,
Song
