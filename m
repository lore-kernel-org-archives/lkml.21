Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274109;
	b=Rb74L+Vb2caJ7ec3tAJ8/ccQ0imsHtOuVhJ2JcR0CRx01iheP4Ek83JtzHEgmynSWys+
	 4zRE4W1sLT9slfTC+4xzPsWZCEUbA/sH+itdcuolvXiw+Dp31o35Y5Qk9YllC6FLioI55
	 qxjmUGz2QCskltcwmxh6YeQHfR/WUre62vx95t+/ZTQbVJEMrRpqf6I9G1Zix1sfvqT3+
	 ke3l66hxA4BLLH58Cp14L0+pwlxV4df4wqHu1mPLc0C3e+ksYDkt6sxuvLDtcussf1Re6
	 I+/iullpCvU5eVVvMrGNP7nHguTbDGlt22a0CBel6lGr027b1l1pVoHqMeccjeW2S2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274109;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=viKdBHHZaXeDeDjyRhEdWccu8KfqUp18bWVhpnekSnjo0JXIT+rJPq5Je8YnO0GjkEq6
	 74/F4a5rE1oP9GwlA8Leu5PFBkx4rAtVbGo2UWpnvheQI9YmZBHMZt6ggr8nk2qfbX/6h
	 rQgto6u9StNzTDSmpFGeK1BQw9a8iSa1mAuKGQUhUGKbKSR7D8yZSTUqBQENPDYhYC6iB
	 7ESsdjCOHO3n7McZuC9m/ZqKPc029ZpNZoPNh/X2PD1DN7ZyL7S+000r5QI7B0mPyyn9O
	 VDrnuiz3LTwW551CfK0Yyn7peiFWwIBCCXD9G2QLS6MJWiMEdT8ZTW/Km4/VKnJvWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F071606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245781F0156D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274109;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CCjU9r9HWUlgoAcWQWBQkY6dc2qsaCODsDOngI57kllvo/dZ7Rcbd6uaNo45Ootjx
	 oEqnmKOeQ0k4uq8sWGBjlRX5RgQzxTgMxcnnj/+6fLzIhIGOjsadKHoIusfD9qk5LD
	 6vlNfCZBcESWxV5YDqwrnVQ99KyYBTp/bO7W4a/1q2h17ZcyH/0be3W+dPSyHfK1UP
	 bIyVocxdAJW+COskXB6DlEGFbdSnb+S+1tk6Y1DP9DwQZ1+KxWsmw3vzSTNjyw9Dh0
	 5etPWKsA9yi3oNkU/N0RpZf8X4b+4fOjfCye47Nm/H2aqjn5UZdT0ArRw0Q2j6YVyZ
	 rogpsybvGhq3Q==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f22a8515eso305216085a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:48:29 -0800 (PST)
X-Gm-Message-State: APuU4Z+/JveS0mNAouldVp3wWSWlfz8Z20muomLs+v/EywXpkQ+CDWe4
	EmWIG/S4DOhb4S6AfRoyTZkE/MP/lPQtepQVuB4ZVdgbU9U4nP41ncSnf2gdLZKtADjlVXNPy2w
	TzwzT2jx+KyhydmHtMaKuQzKcwobSLEY=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song
