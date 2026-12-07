Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669250;
	b=wJnT14sXNwNxq5uLG4DW1LIB0IEO+RTtLSyg01faJDQKtFkgYl7aZxXrOOna3s7TxjoH
	 hMAUxsCcHg1tI4iceSWyILKvBsNdMkil2kOEhXEdDBVXXKNb/3eBw93bQ4/ESkXmHIehP
	 U1beM/LMpaMlEBoQHA5jbAHz4VOoYHRCoGvtMlh+1xEDeHbu0DaVN13G4pyASQAQXDeV8
	 q98rFKl1e6GfppxqgR2X8heP99J7HbNAjcqQvgXqZbw8WEpuAwcmimdCy2AKEKww5gSa2
	 bDES6NV8crKcr/pNql5L3Oz5ofNg9OluFJ0dxDdgRBA+L6l5IaC5cSy7Kz4VdHEoABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669250;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	b=CJwLZEow3eNUIZQkHeGKK2ghGV+vdTpwMtaW922vomxBQ2RdVZtIM3oDRe7hMSPlGmbk
	 dQE+cP20+oXoaOTVaCoweqfF7iHE6c8SAX2Bk2DzqJN383OW1Ct4FLdAzRsMrcdvizlHN
	 5/osB7Q2ytt+oE5d2iD2eBNnEmGJ8jFJBgr3MFFaT0/ocU8PN6cNWYgH5CrPN2E2Ldh6+
	 QOQjPCHrhyWIfnJ0615H+5pYDN1B+Vc6ZWPaEP+RUsOEIG/rSQ+IRmaiI3QqlqsnxJOUZ
	 12td08ys2VMGVnzPmChadNHrOnF7kwV+S+65zSIX3MLadVHa1kLxtncvGQPtDK4GI/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F17F606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2FA51F00A11
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91c847584b8so1756486d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETPpQv+QUs6IK/au8U/abDO3Rxs3E7OUWbo81QrDe3WNLexGJiRFdxrRRAGWUy/aMu+HmT2hSpTmWcscI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIDwzNXK4vAfX5Xa8L9fXB5NyuhadWk9nlnDVIsV1xj7/hh0xz
	6hRuZJ26NTo7LANNIqKInrgCyxXRWONZniH5qk/f2NlK/2gAPll4Ff84sw/UGrakI+qyxIPWUqI
	eBphBei3Ouls8VE1x8uEYPxds50FO09E=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> > Hi Masami,
> >
> > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > <mhiramat@kernel.org> wrote:
> [...]
> > > On the other hand, if notrace is removed from inline macro without st=
atic
> > > verification, an un-inlined "inline" helper called from notrace or
> > > ftrace pre-recursion paths has no such safeguard. That is why I belie=
ve
> > > we need compile-time validation (similar to noinstr checks) before
> > > changing inline globally.
> >
> > However, it appears that we are using "inline" as "notrace", which
> > seems wrong. IIUC, recursion avoidance is the requirement for the
> > tracing subsystem, but "inline means notrace" applies to the whole
> > kernel.
> >
> > Shall we review all the "inline" uses in the tracing subsystem, and
> > add "notrace" to functions that cannot be traced. Then, we can
> > remove notrace from "inline". Would this work? AFAICT, we may
> > or may not need a static analysis tool for this.
>
> Yes, I think that approach should work. In any case, I believe it would
> be better to introduce a post-build tool that performs static analysis.
> Steve, what do you think?

Thanks Masami!

To ensure we are on the same page, the next step would be:

1. Thoroughly review all instances of "inline" in the tracing subsystem.
   Add necessary "notrace" to functions that should not be traced.
2. Move notrace from "inline" to "__always_inline". This is just like the
   set does now.

Did I missing anything?

Steven,

Does this plan look good to you?

Thanks,
Song
