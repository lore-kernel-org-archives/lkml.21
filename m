Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560658;
	b=dgE3W5nEMx9YFCS28awe+0qUH44NI/ccyjQlF2ANXbDqBR8Bc9/F1mK0cHJypwo00Rpl
	 rtlM/azdeoSatmU26aI5hLOk2v6/LH5i7/FzaXQbC5vxaB4ZgMmlxuTQeKqIxSmGNH8LH
	 rn5d7QXmOdAe/Qhd8j4sBhAAodVwaZsrVSmNDCinRhiNKJMQwu/tV6frqP5V5LnYgYPQJ
	 uskmVfyobkl0AN3+aBiki53ou1cdApYaK5ScRC7pNvtQ82DEqVkasztdw03Da6CKvMRsq
	 8bS1guYjU67gLq/lTdlzk/Gk9EgjnTDmGl7EDSqCp9uotqIJmr+WZjDh7PtGox6lSyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
	b=avFEmTSPj3FaE+8o7Ti8b/rB9r7Y1G18nxH765nI0BfcL0POjO1FbZ+wmdlgoPTa6Zeb
	 0Wy1A97WVspHtZDso25+6wvPlc6t9ORBszyeRG9z1DsyYEGNLaUBMv1ObSh57Jg6Il1JZ
	 RHOKdEQKM5Wp1upxgtgGqBfLwjaVaMsIaRo/XhslEYGCgyaXNdb/gkHDKp39H7zS42t+N
	 ZTG8Zp6CE/7F+7xTg2bguHcYpOFudk3cS9fUfiR0ZFPhXbVyeUFuk8Iiblq45uBF8XHhO
	 zSLP7qhUUYDhJ8NIXE4MTmx9vcGFsbBXIMc1bQxzd5gZAwdbsXG7rDuCVc2QeT/l3Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJchxaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7AA60A2614
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7AA60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJchxaR
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso257797666b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:24:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560656; cv=none;
        d=google.com; s=arc-20260327;
        b=llCWCF0RNKEu77cUKgt03VY5c7xOSuysZtpuHSBcoJzdSwKn2O00IBvzbyhWBGJ4BE
         okzDfAAxJ9Y9p3+tji0nlrFeXsOT+o+3NC/qo8YtaY+BGyc77UJMPmIDsfZQy3xE4mzi
         KHQRPzRbraipolhUXLeXoq/ruAxj86k82a1Xz2pPH7EsNDdqh9w32uSUWoS8EubSJDB0
         ocnx8Fcbai4oqpn22bkaWd8q30PlCyObn3bpSo76pWIC4aqwikLqjHVxsq5R88x80/uM
         5BGtScW5Q8wbAUmn6Gg9OENMXehPhHa7+OvX6f/adeNWL7Hd/51iyrrF8zP0ntSPkXE1
         /m3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        fh=a5jt3YXJzaB5wCE/H/gK/Rki0u3Wok/bGx0mBLtZbvc=;
        b=lwCtjZU+T5dVTXeV5qNFEiALXdeFXvzlgTbkMU8AP8878llT956vpIpmrOdHvH7peG
         +Xk2qUBzWHICjVaGBCw16TbJ/JIYVS2rk5t3FxHNesa1gibpV1QVbud5iXBarvUqsuGU
         EnB768usCeUxrmoQTUDpCnxw8P25UzPkIHr5YTj0cLefXYSaKFWmiNlGzrnN6EdYrOWt
         n287iKnNAn9dVGn4tny+Qq6BAY06vKTbE9Oya8VjJzBVjNJtKOH0xjXKiVia6jE1y106
         DijOgcjDDbQM1yLmLRU1Z+ZEusF/cQ5cawoufeJfJhAl32HfiC5Uqe67WFBoMM15oD58
         9RiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560656; x=1798165456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=vXJchxaRo8r0hCO62HL/u23AO7SDVlOQzJ2eiCtu4JLTSWFNOrtcX0fZnjCgjNDYaO
         lmQ2f2xx/tAnrJIvfsaFwXaH4EOPMW7NMHu9fAKs1opAfB5ySJz88tBJ6xRUFLDqEArD
         n1nXlSvMuVTDyz926HjJjxSqERrl3DfPPs2x8GVoxmso1QEmMCPj+uqt4HvSEBjoZaI7
         0IgFXlUMJAu/2IBMQ4rDXpeYmWw3aik2NsPG2FYBRd8DKHyO7+eawEitjyDkIoR5JWVp
         a2s90wMMcWX/XhbSpD+OQwbhf3fXgslSjPPfQrWlH0Ic+HtH9ypsQDB+dmQQ+5HbpmYh
         1YIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560656; x=1798165456;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=JZSrCV8mPKMcz9fS7uttzg+FCNnM37qYMJyhJm5BUTBGjJjQGENMWJGmdJpZpmERIS
         BGV4GusRoMjTOAtUbV+gzDW1hNDsB5ujrbAhTozoI2KDuSIMwY+np2X/e+unAOJQ8GK7
         VPqYx/gqfo6+oNtzbDfKhVMyA1kyfeybCSImrDXE09AgIt4GDsazbbzi+9I0wJoLbHhr
         fflhsoiIegSkSDvHOPJ9bS+1jqpSo7o2CxHpnf5bg6XRuwKnNTtR8hFxjLHas03I9j4+
         7yztGuEZ1ZJ8AhEjQcVxXUZF65j63M+h75UbZ0QlbSjQ6C80pUe+CztlK1WvfoSMLxRr
         SPvw==
X-Forwarded-Encrypted: i=1; AL+hErGLi4Sw8xfQLdCvZ2zmxDBdY/7JD2btQYo3DiyRgZ0WhNxXvqFeoi6YoybLXsZn8sqR68quS4tz7nYe81I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhdh4+PP+NWaXWC3oDths/ou4HezMgPCz0NTM+NIH/0gGau8od
	HortDeFHGgArC/v321ytaOe2sa6aPV6Q9lRwcTJ6iZge/W4WAEcaAZz41ingKHGEGg1OIlUBgl+
	bJodmwD0l+UVqC7qjcSmcMudrZQmu1A0=
X-Gm-Gg: AZFdTZcV/wNVvvfIK0UEOBqESVCS62cFuJaG9ne2hMuHZSxGshwwir0juikP5huK8Uc
	YmN4vLoo6UVvHYnfpA8CYR7x2ore5CzidFYO+UphNU6oNm9p50Ns2Du90ldKLIOUUst+d25wpY4
	QAeybj1DLPYaT/ZP8fZCT5j9YHtUgPFvbhRTOhYbREJ63PeZ/bf5fP4Kc2eTU00hej02WPbfnTa
	G3gPJGchEEkvm40NGhKE1OP4KawmgewVxEU857ZfmYdhDadD4QeuOv1RyrYk4ueJNKt2sOA4fw8
	+S4WhDteeboRfPlUV5nv3fio4Zq2Sx02OmrlTBS4L4bkwxrZbxd72XL4kKOLmmkSMYz0ycoUBWG
	YAHQxLdlT72ZoqvzTJdJulhrq7TOKFjfzOuaLGx/NJyPpoBt3cUsAhgOGxw==
X-Received: by 2002:a05:6938:e052:20b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c56a3dda5a7mr182557766b.29.1797560655499; Thu, 17 Dec 2026
 18:24:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com> <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
In-Reply-To: <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
From: zou cao <zoucaox@gmail.com>
Date: Fri, 18 Dec 2026 10:24:04 +0800
X-Gm-Features: Aa3M54oqKEd98N7XZ12yPHSzqwiwakDIDRR02uN9UEzcqPm2bLtbC6oXyYYHSuU
Message-ID: <CAMhuB339i5QhOybDh6NasBXz0b4MZAjsL_ecqw0dtKp-=Bh1cw@mail.gmail.com>
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	Olice Zou <olicezou@tencent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Apologies for not having done more rigorous environment testing beforehand.
The reason I sent this as an RFC =E2=80=94 rather than a patch for merging =
=E2=80=94
is precisely because the change is large. My intent was to start a
technical discussion. The core idea is that huge memory (THP) might
benefit from a "reserve early, allocate late" path, which I believe
could improve overall huge memory utilization. What I mainly want to
discuss here is the feasibility of this technical direction, not a
finished implementation.
As for my not being a long-time contributor to MM, I don't think that
should affect whether the idea itself gets considered. I don't care
about attribution =E2=80=94 the final commit doesn't need to carry my name.
What I do hope is that huge memory can get one more new direction to
explore.
Thanks.

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E5=91=A8=E5=9B=9B 21:14=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/17/26 13:17, Olice Zou wrote:
> > This patchset implements early allocation of 2M huge pages with deferre=
d
> > promotion. It was motivated by vLLM workloads where large amounts of me=
mory
> > get pinned, leading to severe memory fragmentation and eventually OOM. =
To
> > address this problem, the following approach is taken:
> >
> > 1. Aggregate huge pages early, instead of waiting until the khugepaged
> >    conditions are met and then doing migration. When all 4K pages on th=
e
> >    machine are heavily consumed, khugepaged can no longer allocate 2M h=
uge
> >    pages.
> > 2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
> >    broadcasts, while still guaranteeing TLB coherency across multiple C=
PUs.
> > 3. When the machine is short on huge pages, perform a huge split after
> >    memory shrink to reduce intra-page fragmentation.
> > 4. Compact multiple partial huge pages that are in a half-filled state =
to
> >    free up 2M huge pages (TODO).
> >
> > Real-world test results in production:
> > 1. The supply rate of 2M huge pages increased by 30%.
> > 2. Machine-wide memory fragmentation dropped by 50%.
> >
> > Core implementation:
> >
> >     write(0x200000, 0, 14)
> >            |
> >            V
> >       ------------
> >       | pmd none | ---> partial fault -> 1. allocate pmd with partial f=
lag
> >       ------------                       2. allocate huge folio
> >            |                             3. set pte0 with swap partial =
and
> >            V                                map folio index 0 page
> >       other fault
> >     -------------------------------------
> >     |pte0 swap| null | null | ... | null| <=3D  512 ptes
> >     -------------------------------------
> >                   |   page fault in index 2
> >                   V   folio_page()
> >     ------------------------------------
> >     |pte0 swap| null | pte | ... | null|  <=3D  partial folio fault map
> >     ------------------------------------
> >                   |   page fault in index 2
> >                   V   map the offset page by folio_page(folio, index);
> >     ------------------------------------
> >     |pte0|pte1|pte2||pte3| ... | pte511| <=3D  512 pages of huge folio =
mapped
> >     ------------------------------------
> >                   |
> >                   V  later it will be lazy transferred into a huge pmd
> >                 ----------
> >                 |huge pmd|
> >                 ----------
> >
> > Olice Zou (5):
> >   mm: thp: add PARTIAL_THP base operation and configuration
> >   mm:thp:partial: add partial large folio fault and partial huge pmd
> >     transfer
> >   mm:thp:partial: support transfer huge pmd
> >   mm: thp: partial: support deferr split partial huge
> >   mm: thp: partial: fixed some pte leaks of partial folio
> >
> > arch/x86/include/asm/pgalloc.h       |  18 +
> >  arch/x86/include/asm/pgtable.h       |  21 +
> >  arch/x86/include/asm/pgtable_types.h |   5 +
> >  include/linux/huge_mm.h              |  31 ++
> >  include/linux/page-flags.h           |  16 +
> >  include/linux/rmap.h                 |   8 +
> >  include/linux/swap.h                 |  10 +-
> >  include/linux/swapops.h              |  20 +
> >  include/trace/events/mmflags.h       |   9 +-
> >  mm/Kconfig                           |  17 +
> >  mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
> >  mm/madvise.c                         |  14 +
> >  mm/memory.c                          | 113 ++++
> >  mm/mremap.c                          |  11 +
> >  mm/rmap.c                            |  74 ++-
> >  15 files changed, 1127 insertions(+), 4 deletions(-)
>
> Hi,
>
> please explain to me why THP maintainers and reviewers should dedicate ev=
en a
> second in these busy times in looking a hacked up, way to big RFC impleme=
ntation
> from some random person that never contributed to MM before?
>
> Especially just before a well earned break?
>
> You are correct, it doesn't make any sense.
>
> So happy holidays and /me marks thread as read.
>
> --
> Cheers,
>
> David
