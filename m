Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229304;
	b=C+g+iQ8m/VR5s7ZDN1KofQrh6tVotgiiz4tnBwlBDkDSUVj2oL2u+OCeOyQV70Tx/OzU
	 WDY1F5aMtuq8qXzJ2pX+2rOqplMU9B1PLVNX6vmB4fe9yEw3G8CaFH9w9QrrmTaYovFgs
	 R7eX6qUtbjiRVE5SpinGJ3pUf2l+iv2F/3aGRzhJ2VFl/y+V9Bd7ZhFH7Q1H5MpBaIRlv
	 uJeGvvmghxuccmHE1miDaMXI4/D8p4EUbkl7HrMoWQTG0yA4q+s9ApZ3tDDI5ovFV4lLc
	 WkpYomLlwoNiBjZ4OIXs0eQxK3wV4j6/XcFVjLKpGzmmrsisGQoS88sTSLKn751vmsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
	b=RQO6jXI1xsvxEVSs9N1XvDJkntOd0YhZaAuZGRGkhq6YaBXf0eFuiJBNAzBjz9WLsOJL
	 7BIUAvey6C+H55FIwAjJWgwALy5JwdWwHURfBY8+ocPFKgBeMkR4KlmiVvRSgc3hEywJT
	 GmBqHpObK6h1PDZ6xYtbnoZWvSmZQMlypRKYr6l/T+wA7yFo8N/OLmT4kkz6d4RkHhRnC
	 kK/O+MZ3u8eH7jxtHs7labZfof0OLBNS//o9YyRhLDiHNwIJmigKjyHAD+UJTt0eJghfI
	 aa6cT5u2VCSXly0fmka7C5N+Y1S0Of3uWwD4FK1Awm3f1/m0b+XmrYu+ufB7J1H91wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LqVOftTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D1A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LqVOftTC
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c7445cf85so275151cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229303; cv=none;
        d=google.com; s=arc-20260327;
        b=puzjGfduq0pNhyapqMSH0lWRvHGsTN/o9NyFk+9GxvB3hnVghXqo/59jIYYac8LSlV
         bkHp5jIATVhxOfBnhbm5VwOje87SrVc1USsAOKEMrlJkOoIklGXt7HS2B2jXGzqHNJlQ
         DxCfBHW4CdYBEkd34hoR+iosDQvTu8taHBQF4d+g8FwK4OAM6yPSURu8n2hlQ+fqAhLV
         E7zfMupP7FmuRmRmLs4NAJxYrHK8LMSeFxLRKMsCN2Z7fqI+MOJvzK2O2wXIUZqZy16O
         +08oM+IQm4zB/7oyPyXo5UZH0EpxtwCnHX8S+3yx5nRkuzxNHmr7q7RE6tw9yp/QaJEN
         LIEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        fh=gh9LdkXOl6L+20koP6pmLlscl2f2mZPpOkoUghgaFeI=;
        b=d1qH3w21N6h4wGyrlOjTwc6BFFEEZcmyD4wfzepyZlMif+zbnl3USTwDe62OjROuDW
         ZSK+qkye5gDw/shkoh7XLDKQpKQNAp7IsNGNDY+qYk8IB1BM/1+/E2Xn3YZsCZT1FxrA
         n1YCfZkrYgV5HY0101Tw8ocJd4wpbtm7Hrwz2t5q/ZMU4t1A3iarhlBQvMHXhQenZc8L
         T5AY2tlK/42I0R4+xsxMK9gMW81Wgv1UIf9osfD0gpCcZDJYqDB4sMoZKthV39z2o7WP
         n8otyWB7sP42Z/lpb0genj7XAiaS64wtqS3UD4fKBStREvNU971J2nymx9hLfY0uVgfQ
         2lPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229303; x=1796834103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=LqVOftTC5o216dRm3m3hc4wKDDePUqC2WcvdDAW+lq2sWV5iFhn1Kb4epjUqO+uCso
         lX7psU57vPDEL1qCkJM7KMzsvprF7dBtImjAxwOxxI3FqAcVa7+Q27gcnohHgDttBrLU
         AOl0Pl/rZ5z/IDlLYB2gtJr0oB73mCKA+ZTsvHuyv/z9W30W3B2I/3qJmnL57pb0Wb1z
         BzHLP7ahWt+Jh6Uu03o9Fb+3ZH/TWbojfJi4YvMfxqk+BiDgPcVZ04xe+/QLpCM370CL
         AZOh0StxTToRc2M+rkxYgo4U6AP8kV+bozX+0h3k/vSvr5FTkLLLLWhRfZQh/ybVuYLc
         w6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229303; x=1796834103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=NbWZRnnvP5NqAM6bsq8ncSU2YLTMwRMXRLuzSrJ0QUuEQveO+wJdBKixxIiKsyOWHt
         mau5+yl6K4rDhsIcRLk4QzjK5dDGgvizYlnHd17RarMdapYU3LLYscQihJAeHFSJoNzM
         7+5yUT6eMMk1Gxd9esZyiTnyhF6eQJfOryicnI23c0T2FpbsSVwmWSDqb65E1f781sn8
         L6+DOVQVb0qD12cPmLZ9KfK3ZK5qRP3XNRWgINBMb3NNPkHu0Uth9v+J/L6vQIPjmIaU
         kRzOsKixJ6GZQUCdL6yZQDLUUcSsBIR+Gr9JalDwnwCRHxI/q8JEM6r9ckXAU6ZyX2zl
         5/Ig==
X-Forwarded-Encrypted: i=1; AL+hErFoH6bcJdB76JFZA0UHwlRP8b1Zv0lcUhQ7tErFq1GgXlFTeaMbpEMqgIDvO9WlTHSV9AFD7+y/+/yfLzI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E1EqdffhKcEPDpNORU/ioSkUrsUODgsOHmsxxdpF1opy8u9zr
	yRzcBXbzmXt8dPF2Sg7zwfIVRz0Iod3H52UfhBHqSjVfxv7DqKL1mM87gE3rtZouJkHZLKWVhAU
	SU1WuFmdCDnp3m5eAwoU5RBENVr65DcGD83yHVMh421UmunjlYhDxUll4
X-Gm-Gg: AZFdTZcve/glPLp0el+z4u6dknI5Cea8PH/Z2ykGj+HlexYaipVYJWnMz297gHzVpTl
	ErfgBNK+YTqdpy6scVRP+9idAFqtctrMaVJm06me/klWbO/P4DvGfcVdliKVOP3tAwwRI8TciVC
	LVJaD7uvVMATzNQXHI7B9ujfoPVsJ6gX1F1hB19MAEJKLxp//TGxBxa4bdGWia7luR38Zb4I5Xo
	S/PK0018Ix0azCFZQEAlkUU+t95QKoo5coIoK7go2JSiwgrXdy67vPOi94WbESiPFbehP72bC9q
	fRsbm9B9oV5/wZEFgw4JEpZfW6iFAN8IgV+KmMyFNfp5zcixRXbOVCDyfQx9Zz1dyM6suLHAukU
	vMO9XRhT0dRq4R2W1pD39e5Wfp642EE2Nq1OuuZ5bVymlDHqRd5udjAzQ90QmbXzS2I81qyWb/j
	ddP9hwsGX0to0P+lAI36QH4B50CIHli1wYfkW5OEbTtM7H1Bmk
X-Received: by 2002:a05:622a:4111:b0:530:e335:4ef with SMTP id
 d75a77b69052e-55e16b02d8bmr20244811cf.2.1796229301873; Wed, 02 Dec 2026
 08:35:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-7-hao.ge@linux.dev>
 <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com> <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
In-Reply-To: <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 08:34:50 -0800
X-Gm-Features: Aa3M54p9vEDzI4XeeQofI5khjgDi7oVEs1Q2patjfgCd7M_l7q7XyT7f3mQaJx0
Message-ID: <CAJuCfpHt2SKhvRB--eT8-b4o+_dnqvGjgbrkDv6n+rscB0iacA@mail.gmail.com>
Subject: Re: [PATCH v5 06/11] mm/vmalloc: undo what vmap_page_range() mapped
 on failure
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:36=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/21 06:29, Suren Baghdasaryan wrote:
> > On Mon, Nov 16, 2026 at 7:14=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote=
:
> >>
> >> ioremap and arch setup code map their ranges with vmap_page_range().
> >> When the walk fails half way, or the KMSAN metadata fails after the
> >> walk, the ptes installed so far stay behind. The caller frees the
> >> vm_area on the error path, so the next mapping that lands on the same
> >> range trips the BUG() in vmap_pte_range().
> >>
> >> vmap_range_noflush() now takes a mapped_end argument that the walk
> >> levels advance as they install, and vmap_pte_range() BUG()s before
> >> it installs over a pte that is already set. The ptes below mapped_end
> >> are therefore all ours, while a pte above it can only have been put
> >> there by somebody else, for example when the caller's range overlaps
> >> an existing mapping. On a walk failure the undo is limited to
> >> [addr, mapped_end), going further would clear ptes that are not
> >> ours. If the walk completed and only the KMSAN metadata failed, the
> >> whole range was installed by this call and all of it is undone.
> >>
> >> All callers are sleepable, the teardown passes can_resched =3D true.
> >>
> >> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >> ---
> >>  mm/vmalloc.c | 52 +++++++++++++++++++++++++++++++++++++++------------=
-
> >>  1 file changed, 39 insertions(+), 13 deletions(-)
> >>
> >> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> >> index d99d7710e1ba..5c1eacc2a0ac 100644
> >> --- a/mm/vmalloc.c
> >> +++ b/mm/vmalloc.c
> >> @@ -117,7 +117,8 @@ static __always_inline unsigned long vmap_set_ptes=
(pte_t *ptep,
> >>
> >>  static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pte_t *pte;
> >>         u64 pfn;
> >> @@ -143,6 +144,7 @@ static int vmap_pte_range(pmd_t *pmd, unsigned lon=
g addr, unsigned long end,
> >>
> >>                 size =3D vmap_set_ptes(pte, addr, end, pfn, prot, max_=
page_shift);
> >>                 nr_pages =3D PFN_DOWN(size);
> >> +               *mapped_end =3D addr + size;
> >>         } while (pte +=3D nr_pages, pfn +=3D nr_pages, addr +=3D size,=
 addr !=3D end);
> >>
> >>         lazy_mmu_mode_disable();
> >> @@ -188,7 +190,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pmd_t *pmd;
> >>         unsigned long next;
> >> @@ -203,10 +206,12 @@ static int vmap_pmd_range(pud_t *pud, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PMD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pmd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -245,7 +250,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pud_t *pud;
> >>         unsigned long next;
> >> @@ -260,10 +266,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PUD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pud++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -302,7 +310,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         p4d_t *p4d;
> >>         unsigned long next;
> >> @@ -317,10 +326,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_P4D_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (p4d++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -329,7 +340,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned lon=
g addr, unsigned long end,
> >>
> >>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift)
> >> +                       unsigned int max_page_shift, unsigned long *ma=
pped_end)
> >>  {
> >>         pgd_t *pgd;
> >>         unsigned long start;
> >> @@ -346,11 +357,12 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>         BUG_ON(addr >=3D end);
> >>
> >>         start =3D addr;
> >> +       *mapped_end =3D addr;
> >>         pgd =3D pgd_offset_k(addr);
> >>         do {
> >>                 next =3D pgd_addr_end(addr, end);
> >>                 err =3D vmap_p4d_range(pgd, addr, next, phys_addr, pro=
t,
> >> -                                       max_page_shift, &mask);
> >> +                                       max_page_shift, &mask, mapped_=
end);
> >>                 if (err)
> >>                         break;
> >>         } while (pgd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -364,18 +376,32 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>                     phys_addr_t phys_addr, pgprot_t prot)
> >>  {
> >> +       unsigned long mapped_end =3D addr;
> >>         int err;
> >>
> >>         if (WARN_ON_ONCE(!PAGE_ALIGNED(addr) || !PAGE_ALIGNED(end)))
> >>                 return -EINVAL;
> >>
> >>         err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_nx(pro=
t),
> >> -                                ioremap_max_page_shift);
> >> -       if (!err)
> >> +                                ioremap_max_page_shift, &mapped_end);
> >> +       if (err) {
> >> +               /* Undo the part the walk installed before it failed. =
*/
> >> +               if (mapped_end > addr)
> >> +                       __vunmap_range_noflush(addr, mapped_end, true)=
;
> >> +       } else {
> >>                 err =3D kmsan_ioremap_page_range(addr, end, phys_addr,=
 prot,
> >>                                                ioremap_max_page_shift)=
;
> >> -       if (!err)
> >> -               flush_cache_vmap(addr, end);
> >> +               if (err) {
> >> +                       /*
> >> +                        * Only the KMSAN metadata failed, the walk ma=
pped
> >> +                        * the whole range. Undo it all. The callers a=
re
> >> +                        * ioremap and arch setup code, always sleepab=
le.
> >> +                        */
> >> +                       __vunmap_range_noflush(addr, end, true);
> >> +               } else {
> >> +                       flush_cache_vmap(addr, end);
> >
> > This again skips TLB flushing after __vunmap_range_noflush(). I'm not
> > sure that's ok even if there was no explicit access.
>
> I haven't forgotten this issue; I've been reviewing relevant materials re=
cently.
> I think I can answer this now.
>
> You're right, calling __vunmap_range_noflush() unconditionally like this =
is unsafe.
> A translation table entry may be cached in the TLB as the result of a spe=
culative
> access, so we cannot tell that the range is not in the TLB,
>
> I'm still polishing v6. Thanks for spotting this one, you saved me from p=
lanting another
> landmine!

My pleasure. Looking forward to v6.

>
> Thanks
> Best Regards
> Hao
>
> >
> >> +               }
> >> +       }
> >>
> >>         return err;
> >>  }
> >> --
> >> 2.25.1
> >>
