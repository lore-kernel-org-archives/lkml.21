Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638106;
	b=r+yAUJEY7sIEHjMKe+1xa3jk1hDcvfJZaBN+Acb09v4Vi6XMY5b4/GqS8j7rMWAv1IIG
	 QcADS30yQcd63S7KwF/y+tzUhr2/b7CZtESmOySGdjefdw3IcUVpbYEYbes8j6D+pNQJV
	 hh+rP0ltjhO5bJFMHgeofrER41oSi/sdN+O46vq54DCZJtNgD2f3ROvAcDXdeJAN3ZGmK
	 7OrHRA4RIpZgyuGm15CoXBjSqOem8/Uw6fLZQin/iT3nh3Bcrrmxl9hpG6mwUUew5OyQd
	 Ai7u1HsB/bZAlDWQ5ad9oal+bbHVVp57s4inzAnQGfvvjortu2LTXyG0ecPZRDGdOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638106;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wrg1gtIjDOHboa7ngArd3YcgSKL1flgL1gVZZ9Cx/go=;
	b=ftxe4NGrfunhO2b1CRdLwrbcelWHr90WInrXs1fIO10OVi/nY8eRfMZhwc996PlT9+GN
	 4yRm1udsMVnvSHm6V2jR9Z7ujMGtVHvff5/XG1mKgKep8WTNYIhSxFW2x5KAkx7z1KzyM
	 aEhezcuM4JOC8UEpcvo+yqSv10aqXoSrVrl7POAHvsPx0CPLHH1FdPiwOzNha49nRcPhk
	 k52qH8UN+0guKhtrofeunNgJ9/sdOaP9J87caI4JV2qrLGu8/GXzhvRo71PNyIManvpGa
	 NrH5EZHxaHG+v9YkIdbsO+Nv/L1QSu4WqP4qrLd6+VtdQHJQc+L3fWHkcYHXG/wBbYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktwnmSEQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D903606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktwnmSEQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458C71F000DD
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638106;
	bh=wrg1gtIjDOHboa7ngArd3YcgSKL1flgL1gVZZ9Cx/go=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ktwnmSEQomzzD2zo8s9hhB2t1BLRZU+pzxFZZNPLh9qVzOd1dcWJD/ol7ZrjIHKLT
	 d6Zh3jaw/n64nCctA4SqLL5MNwNx16p72/uUOXoiUzdiNrtPg/kWLJpZwmfB0pgMPV
	 fGgHMBCrhWSxGCGjsFNQTp/D1HDkzSRet/pn4J3eDb2kq0Lf7HxceU04NqQY7VM1gG
	 yPFzj5L36tbGxDmUwfeBsACx8Kj+Wvi4oGgIE7TE1J1BEIvEuWhFLp9VVN/4rrA6df
	 hC98zJgQVNDDGPLfQhXpQtFGapCQjcXh9hxinaLtXeRonvJhIDGEqlXbZyJfZ6Anxm
	 hxcx4IafhsYEQ==
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3425900f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:41:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMnjOsSMkMddEAM8Jm4oMjGpMgXQr7CwhvQQ4hMuxPCegywIGtsNvnAcAPuAKppXuTz9RAzCsvj5IkgfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvekJANolB30lshaIYwwCv9eBU9AWQFRW1TIQk4Y8Zj2z9R2Mh
	tZVo2fipJ25XUzjP+Ud5clgj0L3/sv9A4v88f1AvA3E6ZKO7OjVApMtcwuTVgmUKGJO3Gstra3H
	SnruREVekChdlHqA2jkF8p3aS6xYFVlI=
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id
 ffacd0b85a97d-4f13f54033emr35439368f8f.42.1798638104728; Wed, 30 Dec 2026
 05:41:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev> <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 30 Dec 2026 21:41:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
X-Gm-Features: Aa3M54qZTSpM1PS5qbK4ydas9y8VkZEfWta2T4gM9f6mWm4gvgaRXQcSSgBxOCM
Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
Cc: muchun.song@linux.dev, akpm@linux-foundation.org, alex@ghiti.fr, 
	anup@brainfault.org, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	david@kernel.org, jszhang@kernel.org, kvm-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org, 
	rppt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 9:34=E2=80=AFPM Fangyu Yu (XuanTie)
<fangyu.yu@linux.alibaba.com> wrote:
>
> Thanks for your feedback.
>
> >Do you have any performance data to support this? As a distribution
> >vendor, it's hard to decide whether to enable a build-time config
> >tied to specific hardware behavior, since it breaks the generic nature
> >of a distro kernel.
> >
>
> I don't have performance data from real hardware yet. I hope to get
> access to suitable hardware in the future to evaluate the potential
> performance gains from this optimization.
>
> >If the worst case on unsupported hardware is simply no benefit (no
> >regression or functional issues), why not just enable it by default?
> >Otherwise, if it can hurt certain implementations, handling it dynamical=
ly
> >at runtime (e.g., via an extension or errata) would be much better
> >than adding a default-off Kconfig.
> >
>
> Regarding the Kconfig option, the RISC-V Privileged Architecture,
> Section 11.1.3.1, Addressing and Memory Protection [1], states that:
>
>   "For non-leaf PTEs, the global setting implies that all mappings
>   in the subsequent levels of the page table are global. Note that
>   failing to mark a global mapping as global merely reduces performance"
>
> Setting the G bit in a non-leaf PTE is already defined by the
> architecture and does not require an additional ISA extension.
Agreed. I don't see a need for a separate Kconfig option here. We
should set the G bit in non-leaf PTEs unconditionally for shared
kernel mappings. If any hardware issues arise, we can handle them
through the existing errata framework.

>
> For implementations that do not take advantage of the G bit in
> non-leaf PTEs to reuse cached page table entries across ASIDs, I
> would expect this change to have no functional impact or performance
> penalty.
>
> Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
> this optimization unconditionally for the selected shared kernel
> mappings on RV64 with an MMU.
>
> I'd also like to hear what others think about this approach.
>
> [1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#t=
ranslation
>
> Thanks,
> Fangyu
>
> >Thanks,
> >Muchun

--=20
Best Regards
 GUO Ren
