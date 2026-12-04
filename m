Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350846;
	b=xl5cUPOREQMNz/NLvkIVanwk15W4wW3ikEKGE+9AO44kW8hdRv6bcCR3SNKcpkXCcqED
	 Ta5cE7uKT04g6Gnjzz6JbKk6dHJTRhbP8dnW+rBaapWBWfZpojMjbN9g1uHvQJ66R4TdM
	 pwgF65DlYfcn7SuPuA2IdGTVvvT+BzjQSCOrpswhyJF2BTmWLegwmcPaflafAqac/8fI6
	 6Z06XIZhF+jGo/Ll4KrK+++cAIKxeXCRL3gmiAtx8k8x/96+K2V4tRErp76Ei1Xu1q5y3
	 3TSX2gwB6ZNOw3UrwHmBvZmS4z6pY4tsXW+Tw809HHxBXQFTkpOcLFOrtQuDzuks2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350846;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r5HP5sxU9+k1mB+0+xXMy0CM1AIuiY1XnBhEA4/a/xM=;
	b=AlmKjpETz9at8QGgupW1rJRRmQ6JGp2H4EZh35ag7LvHNaMQ9JksK9o9o3DfKJWxrWJ/
	 BMP6HoTqm1ehVF64ykG3Am+DUnksh4Z2qXk5luGo5EPOjw+q8Tqe2Qu8ssD+kav9DjYf3
	 wmo6JMa9b/NObloo9jGvuX0O9P4bUPNW5f2NnLOYnWCpSumegVkt3u+jL0Vl3ZnlWavEv
	 aAWOXsLZBnH7bASvQxAyiht6sdoxjrO610zhJ0ZeiZpjTMCCkjcjiSsbFz72mBIPPTyVM
	 jsBUdNjaUJ77rjXaGRcNhxQzmVh7ThbcLSUH6/t+bEY5MTTqth6j6KKfuB1cwkSkWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n9ur+e/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33288606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9ur+e/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1221F000C2
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350846;
	bh=r5HP5sxU9+k1mB+0+xXMy0CM1AIuiY1XnBhEA4/a/xM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=n9ur+e/9L3Dw/y2mxZDToY+RVxFTNMmWmjsQtCECauG/84SMMqiTkIRgqS7rh5Gyu
	 Zld4Gbtby/s49Unk7YtTmcRM1AKxq7YWyPSS956VpUIYI2QaufnVQZdc5KqTwilmA3
	 DV0BxNZKFWA/VN6P29hdH03eXp1VH4mcyCffRRC/n+5N7fdWjLTnXJAlNrGvkxNBt3
	 NOrFI558pqxjvrGb8k4eovjJ5pzb6PELZLAPSCNuOAU3z4uVDc1Axbvo+jUloom3RC
	 SNHsRHQYEz+onFfKYEkRtHXeWsjmW5CaaKGDMZvsMnOzjF6QdNss0H03qfAf1mVJAm
	 DBR066CpXdOHg==
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so2784625e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:20:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWRvV6tZ31MA04CuxQBBdIQc43MAq4ZTALsFJ9z66cHXZfe40YBjbndCqYIWCsEp3ChgAwUUWfcy0rYQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TGJYcDGDT/gwHcILYcT264Cx2uBN3VavaosXWRmgXhyWcXNhN
	BX5MfQaqeIf13o6+zwwIYFaaVqdKekUl40zBx6MMw/Jff5k+XzWVFqCOWvV2dfzEMGSAtZYhrKs
	PQSA3bItG0zOV06tevtQ1binAziWbk1M=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bbeb913aadmr8677065e9.34.1796350844382; Thu, 03 Dec 2026
 18:20:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260622134018.817508-1-guoren@kernel.org> <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
In-Reply-To: <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 10:20:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
X-Gm-Features: Aa3M54r91tx5RPRG0LJ78hdTMfSSWm_0jdR9PhEBUK52muHjT8pjgtkwlX5iBOI
Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
Subject: Re: [PATCH] riscv: Report dying CPU to RCU in IPI_CPU_STOP
To: Paul Walmsley <pjw@kernel.org>
Cc: palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	samuel.holland@sifive.com, tglx@kernel.org, bigeasy@linutronix.de, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Huacai Chen <chenhuacai@loongson.cn>, 
	Jonas Jelonek <jelonek.jonas@gmail.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 1, 2026 at 9:42=E2=80=AFAM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Mon, 22 Jun 2026, Guo Ren wrote:
>
> > From: "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>
> >
> > This is a port of MIPS commit 9f3f3bdc6d9dac1 ("MIPS: smp: report
> > dying CPU to RCU in stop_this_cpu()") inspired by the Loongarch
> > mailing thread.
> >
> > The smp_send_stop() parks all secondary CPUs in IPI_CPU_STOP, which
> > marks the CPU offline for the scheduler via set_cpu_online(false),
> > but never informs RCU, so RCU keeps expecting a quiescent state
> > from CPUs that are now spinning forever with interrupts disabled.
> >
> > Please read the MIPS commit mentioned before for details.
>
> The MIPS commit message implies that this is a concern when
> arch_irq_work_has_interrupt() returns false.  This only happens on RISC-V
> when !CONFIG_SMP.  So I'm curious - were you able to observe the
> failure on RISC-V that was observed on MIPS?

Thanks for pointing this out. The patch was motivated by the MIPS and
LoongArch fixes, rather than an observed failure on RISC-V.

My concern was the consistency between the CPU's online state and
RCU's CPU-tracking state when a CPU is permanently stopped.

--
Best Regards
 GUO Ren
